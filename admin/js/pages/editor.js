import { sb, html, raw, esc, render, mountShell, requireStaff, hasRole, STATUS_LABEL, slugify, explainError, confirmDialog, toast, openDialog,
         fmtDateTime, toLocalInput, fromLocalInput, triggerBuild, $, $$ } from "../core.js";
import { createVisualEditor, isVisualSafe, sanitize, previewDoc } from "../richtext.js";
import { openMediaPicker } from "../media-lib.js";

const RESERVED = ["index", "404", "tin-tuc", "thu-vien", "lich-cong-giao", "to-chuc", "to-chuc1", "dong-gop", "doan-sinh", "truong-xu-doan", "thu-quy", "ban-sinh-hoat", "ban-truyen-thong", "admin", "css", "js", "img", "data", "components", "favicon", "thu_vien", "supabase", "tools", "tests", "sitemap", "robots"];
const SLUG_RE = /^[a-z0-9]+([_-][a-z0-9]+)*$/;

async function main() {
  const { profile } = await requireStaff("viewer");
  const canEdit = hasRole(profile, "editor");
  const id = new URLSearchParams(location.search).get("id");
  const app = mountShell(profile, id ? "posts.html" : "post-edit.html", '<div class="empty"><span class="spinner"></span> Đang tải…</div>');
  const { data: cats } = await sb.from("categories").select("id,name,slug").order("sort_order");

  let post = null;
  if (id) {
    const { data, error } = await sb.from("posts").select("*").eq("id", id).maybeSingle();
    if (error || !data) { render(app, html`<div class="notice notice-error" role="alert">${error ? explainError(error) : "Không tìm thấy bài viết (có thể đã bị xóa)."}</div><a class="btn btn-ghost" href="posts.html">← Về danh sách</a>`); return; }
    post = data;
  }
  if (!id && !canEdit) { render(app, html`<div class="notice notice-error">Bạn không có quyền tạo bài viết.</div>`); return; }

  const S = { // trạng thái đang soạn
    id: post?.id || null, loadedAt: post?.updated_at || null, whenInitial: post?.published_at ? toLocalInput(post.published_at) : "", slugTouched: !!post, cover: post?.cover_image_url || "", mode: "visual", dirty: false,
  };
  const val = (k, d = "") => post?.[k] ?? d;
  const canSlug = !post || !post.published_at || hasRole(profile, "admin");
  const ro = !canEdit ? "disabled" : "";

  render(app, html`
    <div class="page-head"><div><h1>${post ? "Sửa bài viết" : "Viết bài mới"}</h1>
      <p>${post ? html`Tạo ${fmtDateTime(post.created_at)} · cập nhật ${fmtDateTime(post.updated_at)} · <span class="badge badge-${post.status}">${STATUS_LABEL[post.status]}</span>` : "Bài mới sẽ được lưu ở dạng bản nháp cho đến khi bạn xuất bản."}</p></div>
      <a class="btn btn-ghost" href="posts.html">← Danh sách</a></div>
    ${!canEdit ? raw('<div class="notice notice-info">Bạn chỉ có quyền xem bài này.</div>') : ""}
    <div id="alert" role="alert"></div>
    <div class="two-col"><div>
      <div class="card">
        <div class="field"><label for="title">Tiêu đề <span class="counter" id="c-title"></span></label><input id="title" type="text" maxlength="250" value="${val("title")}" ${raw(ro)} autocomplete="off" /></div>
        <div class="field"><label for="slug">Đường dẫn (slug)</label><input id="slug" type="text" maxlength="120" value="${val("slug")}" ${raw(ro)} ${raw(canSlug ? "" : "readonly")} autocomplete="off" />
          <div class="hint" id="slug-hint">Địa chỉ bài: <code id="slug-url"></code>${canSlug ? "" : " — bài đã xuất bản, chỉ Admin mới được đổi để giữ liên kết ổn định."}</div></div>
        <div class="field"><label for="excerpt">Mô tả ngắn <span class="counter" id="c-excerpt"></span></label><textarea id="excerpt" maxlength="400" ${raw(ro)}>${val("excerpt")}</textarea>
          <div class="hint">Hiện ở danh sách tin và khi chia sẻ lên Facebook/Zalo.</div></div>
      </div>
      <div class="card"><div class="toolbar" style="justify-content:space-between"><h2 style="margin:0">Nội dung</h2>
        <span class="actions"><button type="button" class="btn btn-sm" id="m-visual" aria-pressed="true">Soạn thảo trực quan</button><button type="button" class="btn btn-ghost btn-sm" id="m-html" aria-pressed="false">Mã HTML</button></span></div>
        <div id="mode-note"></div><div id="visual"></div>
        <div id="htmlbox" class="hidden"><textarea id="html" style="min-height:420px;font-family:ui-monospace,Menlo,Consolas,monospace;font-size:.88rem" spellcheck="false" ${raw(ro)} aria-label="Mã HTML nội dung"></textarea>
          <div class="hint">HTML được lọc an toàn khi lưu (loại script, iframe, thuộc tính on…, URL javascript:).</div></div></div>
    </div>
    <div>
      <div class="card side-card"><h3>Xuất bản</h3>
        <div class="field"><label for="status">Trạng thái</label><select id="status" ${raw(ro)}>${Object.entries(STATUS_LABEL).map(([v, l]) => html`<option value="${v}" ${raw(val("status", "draft") === v ? "selected" : "")}>${l}</option>`)}</select></div>
        <div class="field" id="when-box"><label for="when">Ngày giờ đăng (giờ Việt Nam)</label><input id="when" type="datetime-local" ${raw(ro)} value="${post?.published_at ? toLocalInput(post.published_at) : ""}" />
          <div class="hint" id="when-hint"></div></div>
        ${canEdit ? html`<div class="actions"><button class="btn btn-gold" id="publish" type="button">Xuất bản</button><button class="btn" id="save" type="button">Lưu</button><button class="btn btn-ghost" id="preview" type="button">Xem trước</button></div>
          <p class="small muted" style="margin-top:.7rem">Phím tắt: Ctrl+S để lưu.</p>` : html`<button class="btn btn-ghost" id="preview" type="button">Xem trước</button>`}
        ${post && (hasRole(profile, "admin") || (canEdit && post.created_by === profile.id && post.status === "draft")) ? html`<hr style="border:0;border-top:1px solid var(--line);margin:1rem 0"><button class="btn btn-danger btn-sm" id="delete" type="button">Xóa bài viết</button>` : ""}</div>
      <div class="card side-card"><h3>Danh mục</h3><select id="cat" ${raw(ro)}><option value="">— Chưa phân loại —</option>${(cats || []).map((c) => html`<option value="${c.id}" ${raw(String(val("category_id")) === String(c.id) ? "selected" : "")}>${c.name}</option>`)}</select></div>
      <div class="card side-card"><h3>Ảnh đại diện</h3><div class="cover-box" id="cover-box"></div>
        <div class="field" style="margin-top:.6rem"><label for="cover-alt">Mô tả ảnh (alt)</label><input id="cover-alt" type="text" maxlength="250" value="${val("cover_image_alt")}" ${raw(ro)} /></div></div>
      <div class="card side-card"><h3>SEO &amp; chia sẻ</h3>
        <div class="field"><label for="seo-title">Tiêu đề SEO <span class="counter" id="c-seot"></span></label><input id="seo-title" type="text" maxlength="120" value="${val("seo_title")}" ${raw(ro)} placeholder="Để trống = dùng tiêu đề bài" /></div>
        <div class="field"><label for="seo-desc">Mô tả SEO <span class="counter" id="c-seod"></span></label><textarea id="seo-desc" maxlength="200" style="min-height:70px" ${raw(ro)} placeholder="Để trống = dùng mô tả ngắn">${val("seo_description")}</textarea></div></div>
      <div class="card side-card"><details ${raw(post?.heading || post?.source_name || post?.gallery_start ? "open" : "")}><summary><b>Tùy chọn nâng cao</b></summary><div style="margin-top:.7rem">
        <div class="field"><label for="heading">Tiêu đề hiển thị trong bài (nếu khác)</label><input id="heading" type="text" maxlength="250" value="${val("heading")}" ${raw(ro)} /></div>
        <div class="field"><label for="author">Tác giả</label><input id="author" type="text" maxlength="100" value="${val("author_name", "Ban Truyền Thông")}" ${raw(ro)} /></div>
        <div class="field"><label for="source">Nguồn (nếu đăng lại)</label><input id="source" type="text" maxlength="150" value="${val("source_name")}" ${raw(ro)} /></div>
        <div class="field"><label>Dải ảnh thư viện sự kiện (bài cũ)</label><div class="toolbar" style="margin:0"><input id="g-start" type="number" min="1" placeholder="từ số" value="${val("gallery_start")}" ${raw(ro)} /><input id="g-end" type="number" min="1" placeholder="đến số" value="${val("gallery_end")}" ${raw(ro)} /></div></div>
      </div></details></div>
    </div></div>`);

  /* ----- Trình soạn thảo ----- */
  const markDirty = () => { S.dirty = true; };
  const pickImage = async (current) => {
    // current === undefined: chèn mới; current là object: sửa chú thích ảnh đã chèn
    let media = null;
    if (!current) { media = await openMediaPicker(profile, "Chèn ảnh vào bài"); if (!media) return null; }
    const base = current || { src: media.public_url, alt: media.alt, caption: media.caption };
    return new Promise((resolve) => {
      const d = openDialog(html`<h2>${current ? "Sửa ảnh trong bài" : "Thông tin ảnh"}</h2><img src="${base.src}" alt="" style="max-width:100%;max-height:200px;border-radius:8px;display:block;margin-bottom:.8rem" />
        <div class="field"><label for="f-alt">Mô tả ảnh (alt)</label><input id="f-alt" type="text" maxlength="250" value="${base.alt}" /></div>
        <div class="field"><label for="f-cap">Chú thích hiển thị dưới ảnh</label><input id="f-cap" type="text" maxlength="400" value="${base.caption}" /></div>
        <div class="actions">${current ? html`<button class="btn btn-danger" id="f-del">Xóa ảnh khỏi bài</button>` : ""}<button class="btn btn-ghost" id="f-cancel">Hủy</button><button class="btn" id="f-ok">${current ? "Cập nhật" : "Chèn"}</button></div>`, { label: "Thông tin ảnh" });
      let done = false; const fin = (v) => { if (!done) { done = true; resolve(v); d.close(); } };
      $("#f-ok", d.el).addEventListener("click", () => fin({ src: base.src, alt: $("#f-alt", d.el).value.trim(), caption: $("#f-cap", d.el).value.trim() }));
      $("#f-cancel", d.el).addEventListener("click", () => fin(current ? undefined : null));
      $("#f-del", d.el)?.addEventListener("click", () => fin(null));
      new MutationObserver((_m, o) => { if (!document.body.contains(d.el)) { o.disconnect(); fin(current ? undefined : null); } }).observe(document.body, { childList: true });
    });
  };
  const visual = createVisualEditor($("#visual"), { onChange: markDirty, onInsertImage: pickImage });
  const htmlArea = $("#html");
  const initial = post?.content_html || "";
  const safe = isVisualSafe(initial);
  if (safe) { visual.setHTML(sanitize(initial)); }
  else { S.mode = "html"; }
  function setMode(m) {
    S.mode = m;
    $("#visual").classList.toggle("hidden", m !== "visual"); $("#htmlbox").classList.toggle("hidden", m !== "html");
    $("#m-visual").className = "btn btn-sm" + (m === "visual" ? "" : " btn-ghost"); $("#m-html").className = "btn btn-sm" + (m === "html" ? "" : " btn-ghost");
    $("#m-visual").setAttribute("aria-pressed", m === "visual"); $("#m-html").setAttribute("aria-pressed", m === "html");
  }
  if (S.mode === "html") {
    htmlArea.value = initial;
    render($("#mode-note"), html`<div class="notice notice-info">Bài này dùng định dạng đặc biệt (khung nổi bật, bảng giờ lễ, cột…), nên được mở ở <b>chế độ Mã HTML</b> để không làm mất định dạng. Bạn vẫn sửa chữ bình thường trong ô bên dưới.</div>`);
  }
  setMode(S.mode);
  const currentContent = () => sanitize(S.mode === "visual" ? visual.getHTML() : htmlArea.value);
  $("#m-visual").addEventListener("click", async () => {
    if (S.mode === "visual") return;
    if (!isVisualSafe(htmlArea.value)) {
      const ok = await confirmDialog({ title: "Chuyển sang soạn thảo trực quan?", danger: true, confirmText: "Vẫn chuyển",
        message: "Bài có định dạng đặc biệt (khung, cột, màu…). Trình soạn thảo trực quan KHÔNG giữ được các định dạng này — chúng sẽ bị mất khi bạn lưu." });
      if (!ok) return;
    }
    visual.setHTML(sanitize(htmlArea.value)); setMode("visual"); $("#mode-note").innerHTML = "";
  });
  $("#m-html").addEventListener("click", () => { if (S.mode === "html") return; htmlArea.value = currentContent(); setMode("html"); });
  htmlArea.addEventListener("input", markDirty);

  if (!canEdit) { visual.setReadOnly(true); }

  /* ----- Trường & gợi ý ----- */
  const counter = (inputSel, outSel, max) => { const i = $(inputSel), o = $(outSel); const f = () => { o.textContent = `${i.value.length}/${max}`; o.classList.toggle("over", i.value.length > max); }; i.addEventListener("input", f); f(); };
  counter("#title", "#c-title", 250); counter("#excerpt", "#c-excerpt", 400); counter("#seo-title", "#c-seot", 70); counter("#seo-desc", "#c-seod", 160);
  const slugUrl = () => { $("#slug-url").textContent = `/${$("#slug").value || "…"}.html`; };
  $("#title").addEventListener("input", () => { if (!S.slugTouched && canSlug) { $("#slug").value = slugify($("#title").value); } slugUrl(); markDirty(); });
  $("#slug").addEventListener("input", () => { S.slugTouched = true; slugUrl(); markDirty(); });
  slugUrl();
  $$("input,textarea,select").forEach((e) => e.addEventListener("input", markDirty));

  function coverBox() {
    render($("#cover-box"), S.cover ? html`<img src="${S.cover}" alt="" />${canEdit ? html`<div class="actions" style="justify-content:center"><button class="btn btn-ghost btn-sm" id="cv-change" type="button">Đổi ảnh</button><button class="btn btn-ghost btn-sm" id="cv-rm" type="button">Gỡ ảnh</button></div>` : ""}`
      : html`<p class="muted small">Chưa có ảnh đại diện</p>${canEdit ? html`<button class="btn btn-ghost btn-sm" id="cv-change" type="button">Chọn / tải ảnh</button>` : ""}`);
    $("#cv-change")?.addEventListener("click", async () => { const m = await openMediaPicker(profile, "Chọn ảnh đại diện"); if (m) { S.cover = m.public_url; if (!$("#cover-alt").value) $("#cover-alt").value = m.alt; markDirty(); coverBox(); } });
    $("#cv-rm")?.addEventListener("click", () => { S.cover = ""; markDirty(); coverBox(); });
  }
  coverBox();

  const whenHint = () => {
    const s = $("#status").value, w = $("#when"); $("#when-box").classList.toggle("hidden", s === "draft" && !w.value);
    $("#when-hint").textContent = s === "scheduled" ? "Bài sẽ tự lên website vào giờ này (website cập nhật định kỳ)." : s === "published" ? "Để trống = đăng ngay bây giờ." : "";
  };
  $("#status").addEventListener("change", whenHint); whenHint();

  /* ----- Lưu ----- */
  function setAlert(msg, type = "error") { render($("#alert"), msg ? html`<div class="notice notice-${type}">${msg}</div>` : ""); if (msg) window.scrollTo({ top: 0, behavior: "smooth" }); }
  const cat = () => cats.find((c) => String(c.id) === $("#cat").value);

  async function save(forceStatus) {
    setAlert("");
    const title = $("#title").value.trim(), slug = $("#slug").value.trim();
    const status = forceStatus || $("#status").value;
    if (title.length < 3) return setAlert("Tiêu đề cần ít nhất 3 ký tự."), $("#title").focus();
    if (!SLUG_RE.test(slug) || slug.length < 3) return setAlert("Slug chỉ gồm chữ thường không dấu, số, dấu gạch ngang (-) hoặc gạch dưới (_); dài 3–120 ký tự."), $("#slug").focus();
    if (RESERVED.includes(slug)) return setAlert(`Slug "${slug}" trùng với trang hệ thống, hãy chọn slug khác.`), $("#slug").focus();
    const content = currentContent();
    if (status !== "draft" && !content.replace(/<[^>]*>/g, "").trim() && !/<img/.test(content)) return setAlert("Bài chưa có nội dung. Hãy viết nội dung trước khi xuất bản.");
    let gs = $("#g-start").value ? +$("#g-start").value : null, ge = $("#g-end").value ? +$("#g-end").value : null;
    if ((gs === null) !== (ge === null) || (gs && ge < gs)) return setAlert("Dải ảnh thư viện cần có cả hai số, và 'đến số' không nhỏ hơn 'từ số'.");
    const payload = {
      slug, title, excerpt: $("#excerpt").value.trim(), content_html: content, heading: $("#heading").value.trim() || null,
      cover_image_url: S.cover || null, cover_image_alt: $("#cover-alt").value.trim(), category_id: $("#cat").value || null,
      author_name: $("#author").value.trim() || "Ban Truyền Thông", source_name: $("#source").value.trim() || null,
      status, seo_title: $("#seo-title").value.trim() || null, seo_description: $("#seo-desc").value.trim() || null, gallery_start: gs, gallery_end: ge,
    };
    const when = $("#when").value;
    if (status === "scheduled") {
      if (!when) return setAlert("Hãy chọn ngày giờ đăng cho bài hẹn giờ."), $("#when").focus();
      payload.published_at = fromLocalInput(when);
      if (new Date(payload.published_at) <= new Date()) { const ok = await confirmDialog({ title: "Thời gian đã qua", message: "Giờ hẹn đã qua nên bài sẽ được xuất bản ngay. Tiếp tục?", confirmText: "Xuất bản ngay" }); if (!ok) return; }
    } else if (status === "published" && when && when !== S.whenInitial) payload.published_at = fromLocalInput(when);   // chỉ gửi khi người dùng đổi (giữ phần giây xếp thứ tự)
    else if (status === "draft" && S.id === null) payload.published_at = null;

    $$("#save,#publish").forEach((b) => (b.disabled = true));
    let res;
    if (S.id) res = await sb.from("posts").update(payload).eq("id", S.id).eq("updated_at", S.loadedAt).select().maybeSingle();
    else res = await sb.from("posts").insert(payload).select().single();
    $$("#save,#publish").forEach((b) => (b.disabled = false));
    if (res.error) return setAlert(explainError(res.error));
    if (!res.data) return setAlert(html`Không lưu được: bài viết đã được người khác sửa sau khi bạn mở, hoặc bạn không còn quyền sửa. <a href="post-edit.html?id=${S.id}">Tải lại bài</a> để xem bản mới nhất (nội dung bạn vừa soạn vẫn còn trong ô này — hãy sao chép trước khi tải lại).`);
    const wasPublic = post && (post.status === "published" || post.status === "scheduled");
    post = res.data; S.id = post.id; S.loadedAt = post.updated_at; S.dirty = false;
    if (location.search.indexOf("id=") < 0) history.replaceState(null, "", "post-edit.html?id=" + post.id);
    $("#status").value = post.status; if (post.published_at) { $("#when").value = toLocalInput(post.published_at); S.whenInitial = $("#when").value; } whenHint();
    if (post.published_at && !hasRole(profile, "admin")) { $("#slug").readOnly = true; $("#slug-hint").innerHTML = "Bài đã xuất bản: chỉ Admin mới được đổi slug để giữ liên kết ổn định."; }
    const pub = post.status === "published" || post.status === "scheduled" || wasPublic;
    toast(post.status === "published" ? "Đã xuất bản. Website sẽ cập nhật sau khoảng 1–3 phút." : post.status === "scheduled" ? "Đã hẹn giờ đăng." : "Đã lưu.", "ok");
    if (pub) { const t = await triggerBuild(); if (t === "failed") toast("Đã lưu, nhưng chưa gửi được yêu cầu cập nhật website; website sẽ tự cập nhật theo lịch định kỳ.", "info", 8000); }
    document.title = title + " – Quản trị Giáo Xứ Hòa Giang";
  }
  $("#save")?.addEventListener("click", () => save());
  $("#publish")?.addEventListener("click", () => { if ($("#status").value === "scheduled") return save("scheduled"); return save("published"); });
  document.addEventListener("keydown", (e) => { if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === "s") { e.preventDefault(); canEdit && save(); } });
  window.addEventListener("beforeunload", (e) => { if (S.dirty) { e.preventDefault(); e.returnValue = ""; } });

  $("#preview").addEventListener("click", () => {
    let content = currentContent(); if (!content.includes("article-content")) content = `<div class="article-content cms-body">${content}</div>`;
    const d = openDialog(html`<h2>Xem trước (giao diện như trên website)</h2><iframe class="preview-frame" title="Xem trước bài viết" sandbox></iframe><div class="actions"><button class="btn" id="pv-close">Đóng</button></div>`, { wide: true, label: "Xem trước" });
    $(".preview-frame", d.el).srcdoc = previewDoc({ heading: $("#heading").value.trim(), title: $("#title").value.trim(), categoryName: cat()?.name, cover: S.cover, coverAlt: $("#cover-alt").value,
      content, dateText: new Date().toLocaleDateString("vi-VN"), source: $("#source").value.trim() });
    $("#pv-close", d.el).addEventListener("click", d.close);
  });
  $("#delete")?.addEventListener("click", async () => {
    const ok = await confirmDialog({ title: "Xóa bài viết?", danger: true, confirmText: "Xóa bài", message: `Bài "${post.title}" sẽ bị xóa vĩnh viễn.` });
    if (!ok) return;
    const { data, error } = await sb.from("posts").delete().eq("id", post.id).select("id,status");
    if (error || !data?.length) return setAlert(error ? explainError(error) : "Bạn không có quyền xóa bài này.");
    S.dirty = false; if (data[0].status !== "draft") await triggerBuild(); location.href = "posts.html";
  });
  document.title = (post ? post.title : "Bài mới") + " – Quản trị Giáo Xứ Hòa Giang";
}
main().catch((e) => console.error(e));
