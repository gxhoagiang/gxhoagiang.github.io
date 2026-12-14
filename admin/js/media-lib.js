// Thư viện ảnh: duyệt/tìm/tải lên/sửa/xóa. Dùng ở media.html (quản lý) và trong hộp chọn ảnh của trình soạn thảo.
import { sb, html, raw, esc, $, $$, render, debounce, explainError, toast, openDialog, confirmDialog,
         uploadImage, fmtSize, fmtDateTime, fold, hasRole } from "./core.js";

export const FOLDERS = [["chung", "Chung"], ["bai-viet", "Bài viết"], ["phung-vu", "Phụng vụ"], ["thieu-nhi", "Thiếu nhi"], ["xu-doan", "Xứ đoàn"], ["su-kien", "Sự kiện"]];
const PAGE = 24;
const folderOptions = (sel) => FOLDERS.map(([v, l]) => html`<option value="${v}" ${raw(v === sel ? "selected" : "")}>${l}</option>`);

/** Dựng trình duyệt ảnh vào phần tử `el`. opts.onPick(media) nếu ở chế độ chọn ảnh. */
export function createMediaBrowser(el, profile, { onPick = null } = {}) {
  const canUpload = hasRole(profile, "editor");
  const st = { q: "", folder: "", page: 1, selected: null, rows: [], count: 0 };
  render(el, html`
    <div class="toolbar">
      <input type="search" id="mb-q" placeholder="Tìm theo tên hoặc mô tả ảnh…" aria-label="Tìm ảnh" />
      <select id="mb-folder" aria-label="Thư mục"><option value="">Tất cả thư mục</option>${folderOptions("")}</select>
    </div>
    ${canUpload ? html`<div class="dropzone" id="mb-drop">
      <strong>Kéo ảnh vào đây</strong> hoặc <label class="btn btn-gold btn-sm" style="display:inline-flex;margin:0">Chọn ảnh<input type="file" id="mb-file" accept="image/jpeg,image/png,image/webp,image/gif" multiple hidden /></label>
      <div class="small muted" style="margin-top:.35rem">JPG, PNG, WebP, GIF · ảnh được tự thu nhỏ (tối đa 1600 px) và nén, tối đa 5 MB mỗi ảnh.</div>
      <div id="mb-up"></div></div>` : raw('<div class="notice notice-info">Bạn chỉ có quyền xem thư viện ảnh.</div>')}
    <div id="mb-grid" aria-live="polite"></div><div class="pagination" id="mb-pager"></div>`);

  const grid = $("#mb-grid", el), pager = $("#mb-pager", el);

  async function load() {
    render(grid, html`<div class="empty"><span class="spinner"></span> Đang tải…</div>`);
    let q = sb.from("media").select("*", { count: "exact" }).order("created_at", { ascending: false });
    if (st.folder) q = q.eq("folder", st.folder);
    if (st.q) { const t = fold(st.q).replace(/[%,()]/g, " "); q = q.or(`filename.ilike.%${t}%,alt.ilike.%${t}%`); }
    const from = (st.page - 1) * PAGE;
    const { data, error, count } = await q.range(from, from + PAGE - 1);
    if (error) { render(grid, html`<div class="notice notice-error" role="alert">Không tải được thư viện: ${explainError(error)}</div>`); pager.innerHTML = ""; return; }
    st.rows = data; st.count = count || 0;
    if (!data.length) { render(grid, html`<div class="empty">${st.q || st.folder ? "Không có ảnh phù hợp." : "Chưa có ảnh nào. Hãy tải ảnh đầu tiên lên."}</div>`); }
    else render(grid, html`<div class="media-grid">${data.map((m) => html`
      <button type="button" class="media-item ${raw(st.selected?.id === m.id ? "selected" : "")}" data-id="${m.id}" aria-label="${m.filename}">
        <img src="${m.public_url}" alt="${m.alt || m.filename}" loading="lazy" />
        <div class="meta"><strong>${m.filename}</strong><span class="muted">${fmtSize(m.size_bytes)}</span></div></button>`)}</div>`);
    const pages = Math.max(1, Math.ceil(st.count / PAGE));
    render(pager, html`<span class="muted small">${st.count} ảnh</span><span class="actions">
      <button class="btn btn-ghost btn-sm" id="mb-prev" ${raw(st.page <= 1 ? "disabled" : "")}>‹ Trước</button>
      <span class="small" style="align-self:center">Trang ${st.page}/${pages}</span>
      <button class="btn btn-ghost btn-sm" id="mb-next" ${raw(st.page >= pages ? "disabled" : "")}>Sau ›</button></span>`);
    $("#mb-prev", el)?.addEventListener("click", () => { st.page--; load(); });
    $("#mb-next", el)?.addEventListener("click", () => { st.page++; load(); });
  }

  grid.addEventListener("click", (e) => {
    const b = e.target.closest(".media-item"); if (!b) return;
    const m = st.rows.find((r) => r.id === b.dataset.id);
    if (onPick) { st.selected = m; $$(".media-item", grid).forEach((x) => x.classList.toggle("selected", x === b)); onPick(m); }
    else openDetail(m);
  });

  $("#mb-q", el).addEventListener("input", debounce((e) => { st.q = e.target.value.trim(); st.page = 1; load(); }));
  $("#mb-folder", el).addEventListener("change", (e) => { st.folder = e.target.value; st.page = 1; load(); });

  async function handleFiles(files) {
    const box = $("#mb-up", el); const list = [...files]; let ok = 0;
    const folder = st.folder || "chung";
    for (const [i, f] of list.entries()) {
      render(box, html`<div class="small" style="margin-top:.5rem">Đang tải ${i + 1}/${list.length}: ${f.name}</div><div class="progress"><i style="width:${Math.round((i / list.length) * 100)}%"></i></div>`);
      try { await uploadImage(f, profile, { folder }); ok++; } catch (err) { toast(explainError(err), "error", 7000); }
    }
    box.innerHTML = "";
    if (ok) { toast(`Đã tải lên ${ok} ảnh.`, "ok"); st.page = 1; load(); }
  }
  const fileIn = $("#mb-file", el), drop = $("#mb-drop", el);
  fileIn?.addEventListener("change", () => { handleFiles(fileIn.files); fileIn.value = ""; });
  if (drop) {
    ["dragenter", "dragover"].forEach((ev) => drop.addEventListener(ev, (e) => { e.preventDefault(); drop.classList.add("drag"); }));
    ["dragleave", "drop"].forEach((ev) => drop.addEventListener(ev, (e) => { e.preventDefault(); drop.classList.remove("drag"); }));
    drop.addEventListener("drop", (e) => handleFiles(e.dataTransfer.files));
  }

  function openDetail(m) {
    const d = openDialog(html`<h2>Chi tiết ảnh</h2><div class="media-detail">
      <div><img src="${m.public_url}" alt="${m.alt || m.filename}" /></div>
      <div>
        <p class="small muted">${m.filename} · ${fmtSize(m.size_bytes)}${m.width ? ` · ${m.width}×${m.height}` : ""}<br>Tải lên ${fmtDateTime(m.created_at)}</p>
        <div class="field"><label for="d-alt">Mô tả ảnh (alt) — giúp người khiếm thị và SEO</label><input id="d-alt" type="text" maxlength="250" value="${m.alt}" /></div>
        <div class="field"><label for="d-cap">Chú thích mặc định</label><input id="d-cap" type="text" maxlength="400" value="${m.caption}" /></div>
        <div class="field"><label for="d-folder">Thư mục</label><select id="d-folder">${folderOptions(m.folder)}</select></div>
        <div class="field"><label for="d-url">Địa chỉ ảnh</label><input id="d-url" type="text" readonly value="${m.public_url}" /></div>
      </div></div>
      <div class="actions"><button class="btn btn-ghost" id="d-copy">Sao chép địa chỉ</button>
      ${canUpload ? html`<button class="btn btn-danger" id="d-del">Xóa ảnh</button><button class="btn" id="d-save">Lưu</button>` : ""}
      <button class="btn btn-ghost" id="d-close">Đóng</button></div>`, { wide: true, label: "Chi tiết ảnh" });
    $("#d-close", d.el).addEventListener("click", d.close);
    $("#d-copy", d.el).addEventListener("click", async () => { try { await navigator.clipboard.writeText(m.public_url); toast("Đã sao chép địa chỉ ảnh.", "ok"); } catch { $("#d-url", d.el).select(); toast("Hãy nhấn Ctrl+C để sao chép.", "info"); } });
    $("#d-save", d.el)?.addEventListener("click", async () => {
      const patch = { alt: $("#d-alt", d.el).value.trim(), caption: $("#d-cap", d.el).value.trim(), folder: $("#d-folder", d.el).value };
      const { data, error } = await sb.from("media").update(patch).eq("id", m.id).select();
      if (error || !data?.length) return toast(error ? explainError(error) : "Không lưu được (không có quyền).", "error");
      toast("Đã lưu.", "ok"); d.close(); load();
    });
    $("#d-del", d.el)?.addEventListener("click", async () => {
      const url = m.public_url;
      const { count } = await sb.from("posts").select("id", { count: "exact", head: true }).or(`cover_image_url.eq.${url},content_html.ilike.%${m.path}%`);
      d.close();
      const ok = await confirmDialog({ title: "Xóa ảnh?", danger: true, confirmText: "Xóa ảnh",
        message: count ? `Ảnh này đang được dùng trong ${count} bài viết; nếu xóa, ảnh sẽ không hiển thị trong các bài đó nữa. Bạn vẫn muốn xóa?` : "Ảnh sẽ bị xóa vĩnh viễn." });
      if (!ok) return;
      const del = await sb.from("media").delete().eq("id", m.id).select();
      if (del.error || !del.data?.length) return toast(del.error ? explainError(del.error) : "Bạn không có quyền xóa ảnh này.", "error");
      const rm = await sb.storage.from("media").remove([m.path]);
      if (rm.error) toast("Đã xóa mục ảnh nhưng chưa xóa được tệp: " + explainError(rm.error), "error", 8000);
      else toast("Đã xóa ảnh.", "ok");
      load();
    });
  }

  load();
  return { reload: load, getSelected: () => st.selected };
}

/** Hộp chọn ảnh; trả về hàng media đã chọn hoặc null. */
export function openMediaPicker(profile, title = "Chọn ảnh") {
  return new Promise((resolve) => {
    const d = openDialog(html`<h2>${title}</h2><div id="picker-body"></div>
      <div class="actions"><button class="btn btn-ghost" id="p-cancel">Hủy</button><button class="btn" id="p-ok" disabled>Dùng ảnh này</button></div>`, { wide: true, label: title });
    let chosen = null;
    createMediaBrowser($("#picker-body", d.el), profile, { onPick: (m) => { chosen = m; $("#p-ok", d.el).disabled = false; } });
    const fin = (v) => { resolve(v); d.close(); };
    $("#p-cancel", d.el).addEventListener("click", () => fin(null));
    $("#p-ok", d.el).addEventListener("click", () => fin(chosen));
    const obs = new MutationObserver(() => { if (!document.body.contains(d.el)) { obs.disconnect(); resolve(null); } });
    obs.observe(document.body, { childList: true });
  });
}
