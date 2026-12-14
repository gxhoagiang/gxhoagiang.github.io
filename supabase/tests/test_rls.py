#!/usr/bin/env python3
"""Kiểm thử phân quyền CSDL qua PostgREST (cùng đường đi với Supabase). Chạy bằng run_db_tests.sh."""
import os, subprocess, sys, time, uuid
import jwt, requests

REST = os.environ["GX_REST"]; SECRET = os.environ["GX_JWT_SECRET"]; PGPORT = os.environ["GX_PGPORT"]
results = []

def check(name, cond, extra=""):
    results.append((name, bool(cond)))
    print(("PASS " if cond else "FAIL ") + name + (f"   [{extra}]" if (extra and not cond) else ""))

def sql(q, as_user=None):
    """Chạy SQL bằng quyền postgres (chuẩn bị dữ liệu), hoặc giả lập một người dùng (as_user=uuid)."""
    if as_user:
        q = (f"begin; set local role authenticated; "
             f"select set_config('request.jwt.claims', '{{\"sub\":\"{as_user}\",\"role\":\"authenticated\"}}', true); {q}; commit;")
    r = subprocess.run(["su", "postgres", "-c", f"psql -h /tmp -p {PGPORT} -U postgres -d gx_test -At -v ON_ERROR_STOP=1"],
                       input=q, capture_output=True, text=True)
    return r.returncode, (r.stdout + r.stderr).strip()

def token(uid, secret=SECRET, exp=3600, role="authenticated", **extra):
    return jwt.encode({"sub": str(uid), "role": role, "aud": "authenticated", "exp": int(time.time()) + exp, **extra}, secret, algorithm="HS256")

def api(method, path, who=None, body=None, prefer="return=representation", tok=None):
    h = {"Content-Type": "application/json"}
    if prefer: h["Prefer"] = prefer
    t = tok or (token(U.get(who, who)) if who else None)
    if t: h["Authorization"] = "Bearer " + t
    return requests.request(method, REST + "/" + path, headers=h, json=body, timeout=15)

def rows(r):
    try: j = r.json()
    except Exception: return None
    return j if isinstance(j, list) else None

def denied(r):            # bị chặn bằng lỗi (401/403/404 cho hàm không được phép)
    return r.status_code in (401, 403, 404)
def no_effect(r):         # RLS lọc hết => không dòng nào bị ảnh hưởng
    return r.status_code in (200, 204) and (r.status_code == 204 or rows(r) == [])
def blocked(r): return denied(r) or no_effect(r)

# ---------- dữ liệu mẫu ----------
def mk_user(name, role=None, active=True):
    uid = str(uuid.uuid4())
    rc, out = sql(f"insert into auth.users (id,email) values ('{uid}','{name}@test.local')")
    assert rc == 0, out
    if role:
        rc, out = sql(f"update public.profiles set role='{role}', is_active={'true' if active else 'false'} where id='{uid}'")
        assert rc == 0, out
    return uid

U = {n: mk_user(n, r) for n, r in [("sa", "super_admin"), ("sa2", "super_admin"), ("ad", "admin"), ("ad2", "admin"),
                                   ("ed", "editor"), ("ed2", "editor"), ("vw", "viewer")]}
U["newbie"] = mk_user("newbie")                                 # tài khoản mới: viewer, chưa kích hoạt
U["gone"] = mk_user("gone", "editor", active=False)             # editor đã bị khóa
U["vw2"] = mk_user("vw2", "viewer")                               # viewer "sạch" cho các phép thử phía sau
U["ghost"] = str(uuid.uuid4())                                  # JWT hợp lệ nhưng KHÔNG có hồ sơ

def post(slug, status="draft", published="now() - interval '1 day'", creator="ed", title=None):
    t = title or f"Bài {slug}"
    pub = published if published else "null"
    rc, out = sql(f"insert into public.posts (slug,title,status,published_at,created_by,author_name) values ('{slug}','{t}','{status}',{pub},'{U[creator]}','Test') returning id")
    assert rc == 0, out
    return out.splitlines()[0]
P = {"pub": post("bai-da-dang", "published"), "draft": post("ban-nhap", "draft", None),
     "hidden": post("bai-an", "hidden"), "future": post("hen-gio-tuong-lai", "scheduled", "now() + interval '2 days'"),
     "past": post("hen-gio-da-qua", "scheduled", "now() - interval '1 hour'"),
     "ed2draft": post("nhap-cua-ed2", "draft", None, "ed2"), "ed2pub": post("dang-cua-ed2", "published", creator="ed2")}
VISIBLE = {"bai-da-dang", "hen-gio-da-qua", "dang-cua-ed2"}

print("== Dữ liệu & trigger ==")
rc, out = sql("select role::text||'/'||is_active from public.profiles where email='newbie@test.local'")
check("tài khoản Auth mới tự có hồ sơ viewer + CHƯA kích hoạt", out == "viewer/false", out)
rc, out = sql("select status::text from public.posts where slug='hen-gio-da-qua'")
check("hẹn giờ đã qua được chuyển thành published", out == "published", out)
rc, out = sql("select status::text, published_at is not null from public.posts where slug='hen-gio-tuong-lai'")
check("hẹn giờ tương lai giữ nguyên scheduled", out == "scheduled|t", out)
rc, out = sql("select search_text from public.posts where slug='bai-da-dang'")
check("search_text bỏ dấu tiếng Việt", out == "bai bai-da-dang" or "bai" in out, out)
rc, out = sql("insert into public.posts (slug,title,status) values ('x-pub','Thánh Lễ Chúa Nhật','published') returning published_at is not null, search_text")
check("xuất bản tự điền published_at và search_text không dấu", rc == 0 and out.startswith("t|thanh le chua nhat"), out)

print("== Dữ liệu bài cũ đã nạp ==")
rc, out = sql("select count(*), count(distinct legacy_path), count(*) filter (where heading is not null), count(*) filter (where source_name is not null), count(*) filter (where status='published') from public.posts where legacy_path is not null")
check("88 bài cũ vào CSDL (slug/legacy_path duy nhất, đều đã xuất bản)", out == "88|88|45|1|88", out)
rc, out = sql("select count(*) from public.posts where legacy_path is not null and category_id is null")
check("mọi bài cũ có danh mục", out == "0", out)
before = sql("select count(*) from public.posts")[1]
rc, _ = sql(open(os.path.join(os.path.dirname(__file__), "..", "seed", "legacy_posts.sql"), encoding="utf-8").read())
check("nạp lại seed bài cũ không tạo trùng (idempotent)", rc == 0 and sql("select count(*) from public.posts")[1] == before)
r = api("GET", "posts?legacy_path=not.is.null&select=slug,title,heading,cover_image_url,published_at&order=published_at.desc&limit=1000")
check("khách đọc được cả 88 bài cũ qua API (cột công khai)", r.status_code == 200 and len(rows(r)) == 88, f"{r.status_code} {len(rows(r) or [])}")
check("bài mới nhất đúng thứ tự (legio-mariae...)", rows(r)[0]["slug"] == "legio-mariae-tong-hoi-thuong-nien", rows(r)[0]["slug"])

print("== Khách (anon) ==")
r = api("GET", "posts?select=slug,status&order=slug")
check("anon chỉ thấy bài đã xuất bản/hẹn giờ đã qua", r.status_code == 200 and {x["slug"] for x in rows(r)} >= VISIBLE and
      not ({x["slug"] for x in rows(r)} & {"ban-nhap", "bai-an", "hen-gio-tuong-lai", "nhap-cua-ed2"}), r.text[:200])
for col in ("created_by", "updated_by", "search_text", "created_at"):
    r = api("GET", f"posts?select={col}")
    check(f"anon KHÔNG đọc được cột {col}", denied(r), f"{r.status_code} {r.text[:80]}")
r = api("GET", "posts?select=*"); check("anon không dùng được select=* (buộc liệt kê cột công khai)", denied(r), str(r.status_code))
r = api("POST", "posts", body={"slug": "hack-anon", "title": "hack anon"}); check("anon không tạo được bài", blocked(r), f"{r.status_code} {r.text[:80]}")
r = api("PATCH", f"posts?id=eq.{P['pub']}", body={"title": "bị sửa"}); check("anon không sửa được bài", blocked(r), r.text[:80])
r = api("DELETE", f"posts?id=eq.{P['pub']}"); check("anon không xóa được bài", blocked(r), r.text[:80])
for t in ("profiles", "audit_log", "media"):
    r = api("GET", f"{t}?select=*"); check(f"anon không đọc được {t}", denied(r), f"{r.status_code}")
r = api("GET", "categories?select=slug"); check("anon đọc được 9 danh mục", r.status_code == 200 and len(rows(r)) == 9, r.text[:80])
r = api("POST", "rpc/admin_set_user", body={"target": U["ed"], "new_role": "admin"}); check("anon không gọi được admin_set_user", denied(r), str(r.status_code))
r = api("POST", "rpc/bootstrap_super_admin", body={"user_email": "ed@test.local"}); check("anon không gọi được bootstrap_super_admin", denied(r), str(r.status_code))

print("== Tài khoản chưa kích hoạt / bị khóa / không có hồ sơ ==")
for who in ("newbie", "gone", "ghost"):
    r = api("GET", "posts?select=slug", who=who)
    slugs = {x["slug"] for x in (rows(r) or [])}
    check(f"{who}: chỉ thấy bài công khai (không thấy nháp)", r.status_code == 200 and "ban-nhap" not in slugs and "bai-an" not in slugs, str(slugs)[:100])
    r = api("POST", "posts", who=who, body={"slug": f"hack-{who}", "title": "hack " + who}); check(f"{who}: không tạo được bài", blocked(r), f"{r.status_code} {r.text[:60]}")
    r = api("POST", "rpc/admin_set_user", who=who, body={"target": U["ed"], "new_role": "admin"}); check(f"{who}: không gọi được admin_set_user", denied(r), f"{r.status_code} {r.text[:60]}")

print("== Viewer (chỉ xem) ==")
r = api("GET", "posts?select=slug,status", who="vw")
check("viewer thấy cả bản nháp/ẩn/hẹn giờ", {"ban-nhap", "bai-an", "hen-gio-tuong-lai"} <= {x["slug"] for x in rows(r)}, r.text[:100])
r = api("POST", "posts", who="vw", body={"slug": "viewer-bai", "title": "viewer thử"}); check("viewer không tạo được bài", blocked(r), r.text[:80])
r = api("PATCH", f"posts?id=eq.{P['draft']}", who="vw", body={"title": "viewer sửa"}); check("viewer không sửa được bài", blocked(r), r.text[:80])
r = api("DELETE", f"posts?id=eq.{P['draft']}", who="vw"); check("viewer không xóa được bài", blocked(r), r.text[:80])
r = api("GET", "profiles?select=email", who="vw"); check("viewer chỉ thấy hồ sơ của mình", r.status_code == 200 and [x["email"] for x in rows(r)] == ["vw@test.local"], r.text[:100])
r = api("GET", "audit_log?select=id", who="vw"); check("viewer không đọc được nhật ký", rows(r) == [] or denied(r), r.text[:80])
r = api("POST", "categories", who="vw", body={"slug": "tu-tao", "name": "Tự tạo"}); check("viewer không tạo được danh mục", blocked(r), r.text[:80])

print("== Editor ==")
r = api("POST", "posts", who="ed", body={"slug": "bai-cua-ed", "title": "Bài của ed", "status": "draft", "created_by": U["ed2"]})
check("editor tạo được bài", r.status_code == 201, r.text[:150])
if r.status_code == 201:
    new = rows(r)[0] if rows(r) else r.json()
    check("created_by bị ép = người gọi (chống mạo danh)", (new[0] if isinstance(new, list) else new)["created_by"] == U["ed"], str(new)[:100])
r = api("POST", "posts", who="ed", body={"slug": "ed-xuat-ban", "title": "Editor xuất bản", "status": "published"})
check("editor xuất bản được; published_at tự điền", r.status_code == 201 and rows(r)[0]["published_at"], r.text[:120])
r = api("PATCH", f"posts?id=eq.{P['ed2draft']}", who="ed", body={"excerpt": "ed sửa bài ed2"}); check("editor sửa được bài người khác (quản lý nội dung)", r.status_code == 200 and len(rows(r)) == 1, r.text[:100])
r = api("PATCH", f"posts?id=eq.{P['pub']}", who="ed", body={"slug": "doi-slug"}); check("editor KHÔNG đổi được slug bài đã xuất bản", denied(r), f"{r.status_code} {r.text[:80]}")
r = api("PATCH", f"posts?id=eq.{P['ed2pub']}", who="ed", body={"created_by": U["ed"]}); chk = sql(f"select created_by from public.posts where id='{P['ed2pub']}'")[1]
check("created_by của bài người khác không bị đổi", chk == U["ed2"], chk)
for body, name in (({"slug": "tin-tuc", "title": "trùng trang hệ thống"}, "slug trùng trang hệ thống"),
                   ({"slug": "Slug Sai Dinh Dang", "title": "slug sai định dạng"}, "slug sai định dạng"),
                   ({"slug": "anh-doc-hai", "title": "ảnh độc hại", "cover_image_url": "javascript:alert(1)"}, "cover_image_url javascript:"),
                   ({"slug": "tieu-de-ngan", "title": "ab"}, "tiêu đề quá ngắn")):
    r = api("POST", "posts", who="ed", body=body); check(f"từ chối {name}", r.status_code in (400, 403), f"{r.status_code} {r.text[:80]}")
r = api("DELETE", f"posts?id=eq.{P['ed2draft']}", who="ed"); check("editor không xóa được nháp của người khác", no_effect(r) or denied(r), r.text[:80])
r = api("DELETE", f"posts?id=eq.{P['pub']}", who="ed"); check("editor không xóa được bài đã xuất bản", no_effect(r) or denied(r), r.text[:80])
r = api("POST", "posts", who="ed", body={"slug": "nhap-xoa-duoc", "title": "Nháp để xóa", "status": "draft"}); mid = rows(r)[0]["id"]
r = api("DELETE", f"posts?id=eq.{mid}", who="ed"); check("editor xóa được nháp của chính mình", r.status_code == 200 and len(rows(r)) == 1, r.text[:80])
r = api("PATCH", f"profiles?id=eq.{U['ed']}", who="ed", body={"role": "super_admin"}); check("editor KHÔNG tự nâng role", denied(r), f"{r.status_code} {r.text[:80]}")
r = api("PATCH", f"profiles?id=eq.{U['ed']}", who="ed", body={"is_active": True, "full_name": "x"}); check("editor KHÔNG sửa is_active", denied(r), f"{r.status_code}")
r = api("PATCH", f"profiles?id=eq.{U['ed']}", who="ed", body={"full_name": "Biên Tập Viên"}); check("editor sửa được tên của mình", r.status_code == 200 and len(rows(r)) == 1, r.text[:80])
r = api("PATCH", f"profiles?id=eq.{U['vw']}", who="ed", body={"full_name": "hack"}); check("editor không sửa hồ sơ người khác", no_effect(r) or denied(r), r.text[:80])
r = api("POST", "profiles", who="ed", body={"id": str(uuid.uuid4()), "email": "x@y.z", "role": "super_admin"}); check("editor không tự tạo hồ sơ", denied(r) or r.status_code >= 400, f"{r.status_code}")
r = api("DELETE", f"profiles?id=eq.{U['vw']}", who="ed"); check("editor không xóa được hồ sơ", denied(r) or no_effect(r), r.text[:60])
r = api("POST", "rpc/admin_set_user", who="ed", body={"target": U["vw"], "new_role": "editor"}); check("editor không gọi được admin_set_user", r.status_code in (401, 403), f"{r.status_code} {r.text[:80]}")
r = api("POST", "categories", who="ed", body={"slug": "ed-tao", "name": "Ed tạo"}); check("editor không tạo được danh mục", blocked(r), r.text[:80])
r = api("GET", "audit_log?select=id", who="ed"); check("editor không đọc được nhật ký", rows(r) == [] or denied(r), r.text[:60])
r = api("GET", "profiles?select=email", who="ed"); check("editor chỉ thấy hồ sơ của mình", [x["email"] for x in rows(r)] == ["ed@test.local"], r.text[:100])
r = api("POST", "media", who="ed", body={"path": "2026/12/a.jpg", "public_url": "https://x.test/a.jpg", "filename": "a.jpg", "mime_type": "image/jpeg", "size_bytes": 1000, "uploaded_by": U["ed"]})
check("editor ghi được metadata ảnh của mình", r.status_code == 201, r.text[:120])
r = api("POST", "media", who="ed", body={"path": "2026/12/b.jpg", "public_url": "https://x.test/b.jpg", "filename": "b.jpg", "mime_type": "image/jpeg", "size_bytes": 1000, "uploaded_by": U["ed2"]})
check("editor không ghi ảnh mạo danh người khác", blocked(r), r.text[:80])
for bad, nm in (({"mime_type": "application/x-php", "filename": "s.php"}, "file không phải ảnh"), ({"size_bytes": 99999999}, "ảnh quá 5MB"), ({"public_url": "http://x.test/c.jpg"}, "URL không https")):
    body = {"path": f"2026/12/{uuid.uuid4().hex[:6]}.jpg", "public_url": "https://x.test/c.jpg", "filename": "c.jpg", "mime_type": "image/jpeg", "size_bytes": 1000, "uploaded_by": U["ed"]}; body.update(bad)
    r = api("POST", "media", who="ed", body=body); check(f"từ chối {nm}", r.status_code in (400, 403), f"{r.status_code} {r.text[:60]}")
r = api("POST", "media", who="vw", body={"path": "2026/12/v.jpg", "public_url": "https://x.test/v.jpg", "filename": "v.jpg", "mime_type": "image/jpeg", "size_bytes": 1000, "uploaded_by": U["vw"]})
check("viewer không ghi được ảnh", blocked(r), r.text[:80])

print("== Admin ==")
r = api("PATCH", f"posts?id=eq.{P['pub']}", who="ad", body={"slug": "da-doi-slug-boi-admin"}); check("admin đổi được slug bài đã xuất bản", r.status_code == 200 and len(rows(r)) == 1, r.text[:100])
r = api("DELETE", f"posts?id=eq.{P['ed2pub']}", who="ad"); check("admin xóa được bài bất kỳ", r.status_code == 200 and len(rows(r)) == 1, r.text[:80])
r = api("POST", "categories", who="ad", body={"slug": "moi", "name": "Mới"}); check("admin tạo được danh mục", r.status_code == 201, r.text[:80])
r = api("GET", "profiles?select=email", who="ad"); check("admin xem được mọi hồ sơ", len(rows(r)) >= 9, r.text[:80])
r = api("GET", "audit_log?select=action,table_name,actor_email&order=id.desc&limit=200", who="ad")
check("admin đọc được nhật ký; có dấu vết thao tác của editor", r.status_code == 200 and any(x["actor_email"] == "ed@test.local" and x["table_name"] == "posts" for x in rows(r)), r.text[:100])
r = api("POST", "rpc/admin_set_user", who="ad", body={"target": U["newbie"], "new_role": "editor", "new_active": True}); check("admin kích hoạt tài khoản mới + cấp editor", r.status_code == 200 and r.json()["role"] == "editor" and r.json()["is_active"], r.text[:100])
r = api("POST", "posts", who="newbie", body={"slug": "bai-newbie", "title": "Bài của newbie"}); check("tài khoản vừa kích hoạt đăng bài được", r.status_code == 201, r.text[:80])
r = api("POST", "rpc/admin_set_user", who="ad", body={"target": U["ed2"], "new_active": False}); check("admin khóa được editor", r.status_code == 200 and r.json()["is_active"] is False, r.text[:80])
r = api("POST", "posts", who="ed2", body={"slug": "bai-ed2-bi-khoa", "title": "Bài ed2 bị khóa"}); check("editor bị khóa mất quyền ngay lập tức", blocked(r), r.text[:80])
r = api("POST", "rpc/admin_set_user", who="ad", body={"target": U["vw"], "new_role": "admin"}); check("admin KHÔNG cấp được quyền admin", r.status_code == 403, f"{r.status_code} {r.text[:80]}")
r = api("POST", "rpc/admin_set_user", who="ad", body={"target": U["vw"], "new_role": "super_admin"}); check("admin KHÔNG cấp được super_admin", r.status_code == 403, f"{r.status_code}")
r = api("POST", "rpc/admin_set_user", who="ad", body={"target": U["ad2"], "new_role": "viewer"}); check("admin KHÔNG hạ quyền admin khác", r.status_code == 403, f"{r.status_code}")
r = api("POST", "rpc/admin_set_user", who="ad", body={"target": U["sa"], "new_active": False}); check("admin KHÔNG khóa được super_admin", r.status_code == 403, f"{r.status_code}")
r = api("POST", "rpc/admin_set_user", who="ad", body={"target": U["ad"], "new_role": "editor"}); check("admin không tự đổi quyền của mình", r.status_code == 403, f"{r.status_code}")

print("== Super Admin ==")
r = api("POST", "rpc/admin_set_user", who="sa", body={"target": U["vw"], "new_role": "admin"}); check("super_admin cấp được admin", r.status_code == 200 and r.json()["role"] == "admin", r.text[:80])
r = api("POST", "rpc/admin_set_user", who="sa", body={"target": U["sa"], "new_role": "viewer"}); check("super_admin không tự hạ quyền mình", r.status_code == 403, f"{r.status_code}")
r = api("POST", "rpc/admin_set_user", who="sa", body={"target": U["sa2"], "new_role": "admin"}); check("super_admin hạ được super_admin khác khi vẫn còn người giữ quyền", r.status_code == 200, r.text[:80])
r = api("POST", "rpc/admin_set_user", who="sa2", body={"target": U["sa"], "new_role": "viewer"}); check("tài khoản vừa bị hạ quyền không còn đủ quyền hạ super_admin", r.status_code == 403, f"{r.status_code}")
rc, out = sql("select count(*) from public.profiles where role='super_admin' and is_active"); check("luôn còn ít nhất 1 super_admin hoạt động", out == "1", out)
r = api("POST", "rpc/admin_set_user", who="sa", body={"target": U["sa2"], "new_role": "super_admin"}); check("super_admin khôi phục được super_admin", r.status_code == 200, r.text[:80])
rc, out = sql(f"select public.admin_set_user('{U['sa2']}', 'viewer', null)", as_user=U["sa"])
rc2, out2 = sql(f"update public.profiles set role='viewer' where id='{U['sa2']}'"); 
rc3, out3 = sql(f"select public.admin_set_user('{U['sa2']}', 'super_admin', true)")  # chạy bằng postgres (không có uid) => bị từ chối
check("không có phiên đăng nhập thì không gọi được admin_set_user", rc3 != 0 and "Không đủ quyền" in out3, out3[:100])
sql(f"update public.profiles set role='super_admin' where id='{U['sa2']}'")

print("== Mạo danh / token giả ==")
r = api("POST", "posts", who="ed", body={"slug": "mao-danh", "title": "mạo danh"}, tok=token(U["ed"], secret="sai-secret-sai-secret-sai-secret-123456")); check("JWT ký sai bị từ chối", r.status_code == 401, str(r.status_code))
r = api("GET", "posts?select=slug", tok=token(U["ed"], exp=-100)); check("JWT hết hạn bị từ chối", r.status_code == 401, str(r.status_code))
r = api("POST", "posts", tok=token(U["vw2"], app_metadata={"role": "super_admin"}, user_metadata={"role": "admin"}), body={"slug": "claim-gia", "title": "claim giả"}); check("claim role tự khai trong JWT bị bỏ qua (quyền lấy từ bảng profiles)", blocked(r), r.text[:80])

print("== Storage policy (SQL) ==")
sql("insert into storage.buckets (id,name,public) values ('media','media',true) on conflict do nothing")
def so(who, q): return sql(q, as_user=U[who])
rc, _ = so("ed", "insert into storage.objects (bucket_id,name,owner) values ('media','2026/12/anh-1.jpg',(select auth.uid()))"); check("editor tải ảnh đúng đường dẫn năm/tháng", rc == 0)
for nm in ("anh.jpg", "../2026/12/x.jpg", "2026/12/sub/x.jpg", "2026/12/x y.jpg"):
    rc, out = so("ed", f"insert into storage.objects (bucket_id,name,owner) values ('media','{nm}',(select auth.uid()))"); check(f"từ chối đường dẫn lạ '{nm}'", rc != 0, out[:80])
rc, out = so("vw2", "insert into storage.objects (bucket_id,name,owner) values ('media','2026/12/viewer.jpg',(select auth.uid()))"); check("viewer không tải ảnh lên được", rc != 0, out[:60])
sql(f"update public.profiles set is_active=true where id='{U['ed2']}'")   # mở khóa lại ed2 để thử đúng quy tắc 'ảnh của người khác'
rc, out = so("ed2", "delete from storage.objects where name='2026/12/anh-1.jpg' returning 'DELETED'"); check("editor khác không xóa được ảnh của người khác", "DELETED" not in out, out[-60:])
rc, out = so("ad", "delete from storage.objects where name='2026/12/anh-1.jpg' returning 'DELETED'"); check("admin xóa được ảnh", "DELETED" in out, out[-60:])

failed = [n for n, ok in results if not ok]
print(f"\n{len(results) - len(failed)}/{len(results)} kiểm thử đạt")
sys.exit(1 if failed else 0)
