// Lõi dùng chung cho các trang quản trị.
import { SUPABASE_URL, SUPABASE_ANON_KEY, TRIGGER_BUILD } from "./config.js";

export const configured = Boolean(SUPABASE_URL && SUPABASE_ANON_KEY);
export const sb = configured
  ? window.supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY, {
      auth: { persistSession: true, autoRefreshToken: true, detectSessionInUrl: false, storageKey: "gx-admin-auth" },
    })
  : null;

/* ---------- Dựng HTML an toàn: mọi giá trị chèn vào đều bị thoát ký tự trừ khi bọc bằng raw() ---------- */
const ESC = { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" };
export const esc = (v) => String(v ?? "").replace(/[&<>"']/g, (c) => ESC[c]);
class Raw { constructor(s) { this.s = s; } toString() { return this.s; } }
export const raw = (s) => new Raw(String(s ?? ""));
const part = (v) => (v instanceof Raw ? v.s : Array.isArray(v) ? v.map(part).join("") : esc(v));
export function html(strings, ...vals) {
  return new Raw(strings.reduce((out, s, i) => out + s + (i < vals.length ? part(vals[i]) : ""), ""));
}
export function render(el, content) { el.innerHTML = content instanceof Raw ? content.s : esc(content); }
export const $ = (sel, root = document) => root.querySelector(sel);
export const $$ = (sel, root = document) => [...root.querySelectorAll(sel)];

/* ---------- Vai trò ---------- */
export const ROLE_RANK = { viewer: 1, editor: 2, admin: 3, super_admin: 4 };
export const ROLE_LABEL = { viewer: "Người xem", editor: "Biên tập viên", admin: "Quản trị viên", super_admin: "Quản trị tối cao" };
export const STATUS_LABEL = { draft: "Bản nháp", published: "Đã xuất bản", scheduled: "Hẹn giờ", hidden: "Đã ẩn" };
export const hasRole = (profile, min) => (ROLE_RANK[profile?.role] || 0) >= ROLE_RANK[min];

/* ---------- Tiện ích ---------- */
export function slugify(text) {
  return String(text || "")
    .normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace(/đ/g, "d").replace(/Đ/g, "d")
    .toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-+|-+$/g, "").slice(0, 100);
}
export function fold(text) {   // cùng quy tắc với cột search_text ở CSDL
  return String(text || "").normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace(/đ/g, "d").replace(/Đ/g, "d").toLowerCase().trim();
}
export const debounce = (fn, ms = 300) => { let t; return (...a) => { clearTimeout(t); t = setTimeout(() => fn(...a), ms); }; };
export function fmtDateTime(iso) {
  if (!iso) return "—";
  return new Intl.DateTimeFormat("vi-VN", { timeZone: "Asia/Ho_Chi_Minh", day: "2-digit", month: "2-digit", year: "numeric", hour: "2-digit", minute: "2-digit" }).format(new Date(iso));
}
export const fmtDate = (iso) => (iso ? fmtDateTime(iso).split(",")[0].split(" ").pop() : "—");
export function toLocalInput(iso) {   // ISO -> giá trị cho <input type=datetime-local> theo giờ Việt Nam
  const d = new Date(new Date(iso).getTime() + 7 * 3600 * 1000);
  return d.toISOString().slice(0, 16);
}
export function fromLocalInput(v) { return new Date(v + ":00+07:00").toISOString(); }
export const fmtSize = (n) => (n > 1048576 ? (n / 1048576).toFixed(1) + " MB" : Math.max(1, Math.round(n / 1024)) + " KB");

/** Chuyển lỗi PostgREST/Storage thành thông báo tiếng Việt dễ hiểu. */
export function explainError(err) {
  const code = err?.code || "";
  const msg = err?.message || String(err || "");
  if (code === "42501" || /row-level security|permission denied|not authorized/i.test(msg)) return "Bạn không có quyền thực hiện thao tác này.";
  if (code === "23505") return /slug/.test(msg) ? "Đường dẫn (slug) này đã được dùng cho bài khác, hãy đổi slug." : "Dữ liệu bị trùng với một bản ghi đã có.";
  if (code === "23514") {
    if (/reserved|hệ thống/i.test(msg) || /slug/i.test(msg)) return msg.includes("trùng với trang hệ thống") ? msg : "Slug không hợp lệ: chỉ dùng chữ thường không dấu, số, dấu gạch ngang, dài 3–120 ký tự.";
    return "Dữ liệu chưa hợp lệ: " + msg;
  }
  if (/Failed to fetch|NetworkError|network/i.test(msg)) return "Không kết nối được máy chủ. Hãy kiểm tra mạng rồi thử lại.";
  if (/JWT expired|invalid JWT/i.test(msg)) return "Phiên đăng nhập đã hết hạn, vui lòng đăng nhập lại.";
  return msg || "Đã xảy ra lỗi không xác định.";
}

/* ---------- Thông báo nổi & hộp thoại ---------- */
export function toast(message, type = "info", ms = 4500) {
  let box = $(".toasts");
  if (!box) { box = document.createElement("div"); box.className = "toasts"; box.setAttribute("role", "status"); box.setAttribute("aria-live", "polite"); document.body.appendChild(box); }
  const t = document.createElement("div"); t.className = "toast " + type; t.textContent = message; box.appendChild(t);
  setTimeout(() => t.remove(), ms);
}

export function openDialog(contentHtml, { wide = false, label = "Hộp thoại" } = {}) {
  const back = document.createElement("div"); back.className = "dialog-backdrop";
  back.innerHTML = `<div class="dialog${wide ? " wide" : ""}" role="dialog" aria-modal="true" aria-label="${esc(label)}">${contentHtml instanceof Raw ? contentHtml.s : esc(contentHtml)}</div>`;
  const prev = document.activeElement;
  const close = () => { document.removeEventListener("keydown", onKey); back.remove(); prev && prev.focus && prev.focus(); };
  const onKey = (e) => { if (e.key === "Escape") close(); };
  document.addEventListener("keydown", onKey);
  back.addEventListener("mousedown", (e) => { if (e.target === back) close(); });
  document.body.appendChild(back);
  const first = $("input, select, textarea, button", back); first && first.focus();
  return { el: $(".dialog", back), close };
}

export function confirmDialog({ title = "Xác nhận", message = "", confirmText = "Đồng ý", danger = false } = {}) {
  return new Promise((resolve) => {
    const d = openDialog(html`<h2>${title}</h2><p>${message}</p>
      <div class="actions"><button class="btn btn-ghost" data-act="no">Hủy</button>
      <button class="btn ${danger ? "btn-danger" : ""}" data-act="yes">${confirmText}</button></div>`, { label: title });
    let done = false;
    const finish = (v) => { if (!done) { done = true; resolve(v); d.close(); } };
    $('[data-act="no"]', d.el).addEventListener("click", () => finish(false));
    $('[data-act="yes"]', d.el).addEventListener("click", () => finish(true));
    $('[data-act="no"]', d.el).focus();
    const obs = new MutationObserver(() => { if (!document.body.contains(d.el)) { obs.disconnect(); finish(false); } });
    obs.observe(document.body, { childList: true });
  });
}

/* ---------- Phiên đăng nhập & khung trang ---------- */
export function showFatal(message, { logout = false } = {}) {
  document.body.innerHTML = `<div class="login-wrap"><div class="login-card"><h1>Không thể tiếp tục</h1>
    <div class="notice notice-error" role="alert">${esc(message)}</div>
    ${logout ? '<button class="btn btn-ghost" id="fatal-logout">Đăng xuất</button>' : '<a class="btn btn-ghost" href="login.html">Về trang đăng nhập</a>'}</div></div>`;
  const b = document.getElementById("fatal-logout");
  b && b.addEventListener("click", async () => { await sb.auth.signOut(); location.href = "login.html"; });
}

/** Bắt buộc đã đăng nhập + hồ sơ đang hoạt động + đủ vai trò tối thiểu. Trả về {user, profile}. */
export async function requireStaff(minRole = "viewer") {
  if (!configured) { showFatal("Chưa cấu hình kết nối Supabase. Hãy điền SUPABASE_URL và SUPABASE_ANON_KEY trong admin/js/config.js (xem hướng dẫn)."); throw new Error("not-configured"); }
  const { data } = await sb.auth.getSession();
  if (!data.session) { location.replace("login.html?next=" + encodeURIComponent(location.pathname.split("/").pop() + location.search)); throw new Error("no-session"); }
  const { data: profile, error } = await sb.from("profiles").select("id,email,full_name,role,is_active").eq("id", data.session.user.id).maybeSingle();
  if (error) { showFatal("Không đọc được hồ sơ tài khoản: " + explainError(error), { logout: true }); throw error; }
  if (!profile || !profile.is_active) { showFatal("Tài khoản của bạn chưa được kích hoạt. Hãy liên hệ Quản trị viên.", { logout: true }); throw new Error("inactive"); }
  if (!hasRole(profile, minRole)) { showFatal("Bạn không có quyền truy cập trang này.", { logout: true }); throw new Error("forbidden"); }
  return { user: data.session.user, profile };
}

const NAV = [
  ["index.html", "Tổng quan", "viewer"],
  ["posts.html", "Bài viết", "viewer"],
  ["post-edit.html", "Viết bài mới", "editor"],
  ["media.html", "Thư viện ảnh", "viewer"],
  ["categories.html", "Danh mục", "admin"],
  ["users.html", "Tài khoản", "admin"],
];

export function mountShell(profile, active, bodyHtml) {
  const items = NAV.filter(([, , min]) => hasRole(profile, min))
    .map(([href, label]) => html`<a href="${href}" ${raw(href === active ? 'aria-current="page"' : "")}>${label}</a>`);
  document.body.innerHTML = html`<div class="shell">
    <aside class="sidebar">
      <a class="brand" href="index.html"><img src="../img/logo.png" alt="" width="42" height="42" /><div><strong>Giáo Xứ Hòa Giang</strong><span>Trang quản trị</span></div></a>
      <nav class="nav" aria-label="Menu quản trị">${items}<a href="../" target="_blank" rel="noopener">Xem website ↗</a></nav>
      <div class="sidebar-foot"><span class="who">${profile.full_name || profile.email}</span><span class="role">${ROLE_LABEL[profile.role]}</span>
        <button class="btn btn-ghost btn-sm" id="logout" style="margin-top:.6rem;color:#fff;border-color:rgba(255,255,255,.35)">Đăng xuất</button></div>
    </aside>
    <main class="main" id="app">${raw(bodyHtml || "")}</main></div>`.s;
  $("#logout").addEventListener("click", async () => { await sb.auth.signOut(); location.href = "login.html"; });
  return $("#app");
}

export async function triggerBuild() {
  if (!TRIGGER_BUILD || !configured) return "skipped";
  try {
    const { data } = await sb.auth.getSession();
    const r = await fetch(`${SUPABASE_URL}/functions/v1/trigger-build`, { method: "POST", headers: { Authorization: "Bearer " + data.session.access_token, apikey: SUPABASE_ANON_KEY } });
    return r.ok ? "ok" : "failed";
  } catch { return "failed"; }
}

/* ---------- Ảnh: kiểm tra, nén, tải lên ---------- */
export const IMAGE_TYPES = ["image/jpeg", "image/png", "image/webp", "image/gif"];
export const MAX_UPLOAD = 5 * 1024 * 1024;

export async function prepareImage(file, { maxSide = 1600, quality = 0.82 } = {}) {
  if (!IMAGE_TYPES.includes(file.type)) throw new Error(`"${file.name}": chỉ nhận ảnh JPG, PNG, WebP hoặc GIF.`);
  if (file.size > 25 * 1024 * 1024) throw new Error(`"${file.name}": ảnh quá lớn (tối đa 25 MB trước khi nén).`);
  let out = file, width = 0, height = 0;
  if (file.type !== "image/gif") {
    const bmp = await createImageBitmap(file);
    const k = Math.min(1, maxSide / Math.max(bmp.width, bmp.height));
    width = Math.round(bmp.width * k); height = Math.round(bmp.height * k);
    const canvas = document.createElement("canvas"); canvas.width = width; canvas.height = height;
    canvas.getContext("2d").drawImage(bmp, 0, 0, width, height);
    const blob = await new Promise((res) => canvas.toBlob(res, "image/webp", quality));
    if (blob && blob.type === "image/webp") out = blob;
    else out = await new Promise((res) => canvas.toBlob(res, "image/jpeg", quality));
  }
  if (out.size > MAX_UPLOAD) throw new Error(`"${file.name}": sau khi nén vẫn lớn hơn 5 MB.`);
  const ext = out.type === "image/webp" ? "webp" : out.type === "image/jpeg" ? "jpg" : out.type === "image/png" ? "png" : "gif";
  return { blob: out, width, height, ext, type: out.type };
}

export async function uploadImage(file, profile, { folder = "chung", alt = "" } = {}) {
  const prep = await prepareImage(file);
  const now = new Date();
  const name = `${crypto.randomUUID()}.${prep.ext}`;
  const path = `${now.getUTCFullYear()}/${String(now.getUTCMonth() + 1).padStart(2, "0")}/${name}`;
  const up = await sb.storage.from("media").upload(path, prep.blob, { contentType: prep.type, upsert: false, cacheControl: "31536000" });
  if (up.error) throw up.error;
  const { data: pub } = sb.storage.from("media").getPublicUrl(path);
  const base = file.name.replace(/\.[^.]+$/, "").slice(0, 120) || "anh";
  const row = { bucket: "media", path, public_url: pub.publicUrl, filename: `${base}.${prep.ext}`, mime_type: prep.type, size_bytes: prep.blob.size,
                width: prep.width || null, height: prep.height || null, alt, folder, uploaded_by: profile.id };
  const { data, error } = await sb.from("media").insert(row).select().single();
  if (error) { await sb.storage.from("media").remove([path]); throw error; }   // không để lại tệp mồ côi
  return data;
}
