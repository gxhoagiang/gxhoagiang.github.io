"""Gateway thử nghiệm cho E2E trang quản trị (CHỈ DÙNG TRONG KIỂM THỬ).

Phục vụ chung một nguồn gốc (origin):
  /                → file tĩnh của repository (admin/config.js được thay bằng cấu hình thử nghiệm)
  /rest/v1/*       → chuyển tiếp tới PostgREST THẬT (CSDL, RLS, trigger thật)
  /auth/v1/*       → GIẢ LẬP tối thiểu GoTrue: đăng nhập mật khẩu, làm mới, đăng xuất (ký JWT HS256 bằng cùng secret)
  /storage/v1/*    → GIẢ LẬP Storage: kiểm tra quyền bằng policy THẬT trong PostgreSQL (storage.objects), lưu tệp ra đĩa
  /functions/v1/trigger-build → ghi nhận lần gọi
"""
import email, email.policy, http.server, json, os, shutil, subprocess, threading, time, urllib.parse
import jwt, requests

class Gateway:
    def __init__(self, root, rest_url, secret, pgport, port, users, anon_key):
        self.root, self.rest, self.secret, self.pgport, self.port = root, rest_url, secret, pgport, port
        self.users = users              # email -> {"id":..., "password":...}
        self.anon_key = anon_key
        self.storage_dir = f"/tmp/gx_storage_{port}"; shutil.rmtree(self.storage_dir, ignore_errors=True); os.makedirs(self.storage_dir)
        self.build_calls = 0; self.refresh = {}
        gw = self

        class H(http.server.SimpleHTTPRequestHandler):
            def __init__(self, *a, **k): super().__init__(*a, directory=gw.root, **k)
            def log_message(self, *a): pass
            def _body(self):
                n = int(self.headers.get("Content-Length") or 0); return self.rfile.read(n) if n else b""
            def _send(self, status, body=b"", headers=None):
                if isinstance(body, (dict, list)): body = json.dumps(body).encode(); headers = {**(headers or {}), "Content-Type": "application/json"}
                self.send_response(status)
                for k, v in (headers or {}).items(): self.send_header(k, v)
                self.send_header("Content-Length", str(len(body))); self.end_headers()
                if self.command != "HEAD": self.wfile.write(body)
            def _route(self):
                p = urllib.parse.urlparse(self.path)
                if p.path.startswith("/rest/v1/"): return gw.proxy(self, p)
                if p.path.startswith("/auth/v1/"): return gw.auth(self, p)
                if p.path.startswith("/storage/v1/"): return gw.storage(self, p)
                if p.path == "/functions/v1/trigger-build": gw.build_calls += 1; return self._send(200, {"ok": True})
                if self.command == "GET" and p.path == "/admin/js/config.js":
                    cfg = (f'export const SUPABASE_URL = "http://localhost:{gw.port}";\nexport const SUPABASE_ANON_KEY = "{gw.anon_key}";\nexport const TRIGGER_BUILD = true;\n').encode()
                    return self._send(200, cfg, {"Content-Type": "text/javascript"})
                if self.command in ("GET", "HEAD"): return super().do_GET() if self.command == "GET" else super().do_HEAD()
                self._send(405, {"error": "method not allowed"})
            do_GET = do_POST = do_PUT = do_PATCH = do_DELETE = do_HEAD = _route
            def do_OPTIONS(self): self._send(204)

        self.server = http.server.ThreadingHTTPServer(("127.0.0.1", port), H)
        threading.Thread(target=self.server.serve_forever, daemon=True).start()

    def stop(self): self.server.shutdown()

    # ---------- helpers ----------
    def mint(self, uid, email_, exp=3600):
        return jwt.encode({"sub": uid, "role": "authenticated", "aud": "authenticated", "email": email_, "exp": int(time.time()) + exp}, self.secret, algorithm="HS256")

    def user_from(self, h):
        auth = h.headers.get("Authorization", "")
        if not auth.startswith("Bearer "): return None
        try: c = jwt.decode(auth[7:], self.secret, algorithms=["HS256"], audience="authenticated"); return c.get("sub")
        except Exception: return None

    def sql_as(self, uid, query):
        q = f"begin; set local role authenticated; select set_config('request.jwt.claims', '{{\"sub\":\"{uid}\",\"role\":\"authenticated\"}}', true); {query}; commit;"
        r = subprocess.run(["su", "postgres", "-c", f"psql -h /tmp -p {self.pgport} -U postgres -d gx_test -At -v ON_ERROR_STOP=1"], input=q, capture_output=True, text=True)
        return r.returncode, r.stdout + r.stderr

    # ---------- /rest/v1 ----------
    def proxy(self, h, p):
        body = h._body()
        headers = {k: v for k, v in h.headers.items() if k.lower() in ("authorization", "prefer", "range", "range-unit", "content-type", "accept", "accept-profile", "content-profile")}
        r = requests.request(h.command, self.rest + p.path[len("/rest/v1"):] + ("?" + p.query if p.query else ""), headers=headers, data=body, timeout=30)
        out = {k: v for k, v in r.headers.items() if k.lower() in ("content-type", "content-range", "preference-applied")}
        h._send(r.status_code, r.content, out)

    # ---------- /auth/v1 (giả lập) ----------
    def auth(self, h, p):
        q = urllib.parse.parse_qs(p.query)
        if p.path == "/auth/v1/token" and h.command == "POST":
            data = json.loads(h._body() or b"{}")
            if q.get("grant_type") == ["password"]:
                u = self.users.get((data.get("email") or "").lower())
                if not u or u["password"] != data.get("password"):
                    return h._send(400, {"code": 400, "error_code": "invalid_credentials", "msg": "Invalid login credentials"})
                uid, em = u["id"], data["email"].lower()
            else:
                rt = self.refresh.get(data.get("refresh_token"))
                if not rt: return h._send(400, {"code": 400, "msg": "Invalid Refresh Token"})
                uid, em = rt
            tok = self.mint(uid, em); rt = f"rt-{uid}-{time.time_ns()}"; self.refresh[rt] = (uid, em)
            return h._send(200, {"access_token": tok, "token_type": "bearer", "expires_in": 3600, "expires_at": int(time.time()) + 3600, "refresh_token": rt,
                                 "user": {"id": uid, "aud": "authenticated", "role": "authenticated", "email": em, "app_metadata": {}, "user_metadata": {}, "created_at": "2026-01-01T00:00:00Z"}})
        if p.path == "/auth/v1/logout": return h._send(204)
        if p.path == "/auth/v1/user":
            uid = self.user_from(h)
            return h._send(200, {"id": uid, "aud": "authenticated", "role": "authenticated"}) if uid else h._send(401, {"msg": "invalid"})
        h._send(404, {"msg": "not implemented in test gateway"})

    # ---------- /storage/v1 (giả lập, quyền do PostgreSQL quyết định) ----------
    def storage(self, h, p):
        path = urllib.parse.unquote(p.path)
        if h.command == "GET" and path.startswith("/storage/v1/object/public/media/"):
            f = os.path.join(self.storage_dir, path[len("/storage/v1/object/public/media/"):])
            if not os.path.isfile(f): return h._send(404, {"error": "not found"})
            return h._send(200, open(f, "rb").read(), {"Content-Type": "image/webp" if f.endswith("webp") else "image/png"})
        uid = self.user_from(h)
        if not uid: return h._send(401, {"statusCode": "401", "error": "Unauthorized", "message": "Invalid JWT"})
        if h.command == "POST" and path.startswith("/storage/v1/object/media/"):
            name = path[len("/storage/v1/object/media/"):]; raw = h._body()
            msg = email.message_from_bytes(f"Content-Type: {h.headers['Content-Type']}\r\n\r\n".encode() + raw, policy=email.policy.HTTP)
            file_bytes = next((part.get_payload(decode=True) for part in msg.iter_parts() if part.get_content_type().startswith("image/")), None)
            if file_bytes is None: return h._send(400, {"statusCode": "400", "error": "Bad Request", "message": "no file"})
            rc, out = self.sql_as(uid, f"insert into storage.objects (bucket_id, name, owner) values ('media', '{name.replace(chr(39), '')}', '{uid}')")
            if rc != 0: return h._send(403, {"statusCode": "403", "error": "Unauthorized", "message": "new row violates row-level security policy"})
            f = os.path.join(self.storage_dir, name); os.makedirs(os.path.dirname(f), exist_ok=True); open(f, "wb").write(file_bytes)
            return h._send(200, {"Key": "media/" + name, "Id": "x"})
        if h.command == "DELETE" and path == "/storage/v1/object/media":
            names = json.loads(h._body() or b"{}").get("prefixes", []); done = []
            for n in names:
                rc, out = self.sql_as(uid, f"delete from storage.objects where bucket_id='media' and name='{n.replace(chr(39), '')}' returning 'DEL'")
                if rc == 0 and "DEL" in out:
                    try: os.remove(os.path.join(self.storage_dir, n))
                    except FileNotFoundError: pass
                    done.append({"name": n})
            return h._send(200, done)
        h._send(404, {"error": "not implemented in test gateway"})
