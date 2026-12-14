import { sb, html, raw, render, mountShell, requireStaff, hasRole, STATUS_LABEL, fmtDateTime, explainError, confirmDialog, toast,
         fold, debounce, triggerBuild, $, $$ } from "../core.js";

const SIZE = 15;

async function main() {
  const { profile } = await requireStaff("viewer");
  const app = mountShell(profile, "posts.html");
  const params = new URLSearchParams(location.search);
  const st = { q: params.get("q") || "", status: params.get("status") || "", cat: params.get("cat") || "", page: Math.max(1, +params.get("page") || 1) };

  const { data: cats } = await sb.from("categories").select("id,name").order("sort_order");
  render(app, html`<div class="page-head"><div><h1>Bài viết</h1><p>Tìm, lọc và quản lý tất cả bài viết.</p></div>
    ${hasRole(profile, "editor") ? html`<a class="btn btn-gold" href="post-edit.html">+ Viết bài mới</a>` : ""}</div>
    <div class="card"><div class="toolbar">
      <input type="search" id="q" placeholder="Tìm theo tiêu đề…" aria-label="Tìm bài viết" value="${st.q}" />
      <select id="status" aria-label="Trạng thái"><option value="">Mọi trạng thái</option>${Object.entries(STATUS_LABEL).map(([v, l]) => html`<option value="${v}" ${raw(st.status === v ? "selected" : "")}>${l}</option>`)}</select>
      <select id="cat" aria-label="Danh mục"><option value="">Mọi danh mục</option>${(cats || []).map((c) => html`<option value="${c.id}" ${raw(st.cat === String(c.id) ? "selected" : "")}>${c.name}</option>`)}</select>
    </div><div id="list" aria-live="polite"></div><div class="pagination" id="pager"></div></div>`);

  function sync() {
    const p = new URLSearchParams(); if (st.q) p.set("q", st.q); if (st.status) p.set("status", st.status); if (st.cat) p.set("cat", st.cat); if (st.page > 1) p.set("page", st.page);
    history.replaceState(null, "", "posts.html" + (p.toString() ? "?" + p : ""));
  }

  async function load() {
    sync();
    render($("#list"), html`<div class="empty"><span class="spinner"></span> Đang tải…</div>`);
    let q = sb.from("posts").select("id,title,slug,status,published_at,updated_at,author_name,created_by,category:categories(name)", { count: "exact" })
      .order("updated_at", { ascending: false });
    if (st.status) q = q.eq("status", st.status);
    if (st.cat) q = q.eq("category_id", st.cat);
    if (st.q) q = q.ilike("search_text", `%${fold(st.q).replace(/[%,()*]/g, " ")}%`);
    const from = (st.page - 1) * SIZE;
    const { data, error, count } = await q.range(from, from + SIZE - 1);
    if (error) { render($("#list"), html`<div class="notice notice-error" role="alert">Không tải được danh sách: ${explainError(error)} <button class="btn btn-ghost btn-sm" id="retry">Thử lại</button></div>`); $("#retry")?.addEventListener("click", load); $("#pager").innerHTML = ""; return; }
    if (!data.length) { render($("#list"), html`<div class="empty">${st.q || st.status || st.cat ? "Không có bài viết phù hợp với bộ lọc." : "Chưa có bài viết nào."}</div>`); }
    else render($("#list"), html`<div class="table-wrap"><table class="data"><thead><tr><th>Tiêu đề</th><th>Danh mục</th><th>Trạng thái</th><th>Ngày đăng</th><th>Cập nhật</th><th></th></tr></thead><tbody>
      ${data.map((p) => html`<tr data-id="${p.id}"><td class="title-cell"><a href="post-edit.html?id=${p.id}">${p.title}</a><small>/${p.slug}.html</small></td>
        <td>${p.category?.name || "—"}</td><td><span class="badge badge-${p.status}">${STATUS_LABEL[p.status]}</span></td>
        <td>${p.status === "draft" ? "—" : fmtDateTime(p.published_at)}</td><td>${fmtDateTime(p.updated_at)}</td>
        <td class="actions" style="flex-wrap:nowrap"><a class="btn btn-ghost btn-sm" href="post-edit.html?id=${p.id}">${hasRole(profile, "editor") ? "Sửa" : "Xem"}</a>
          ${p.status === "published" ? html`<a class="btn btn-ghost btn-sm" href="../${p.slug}.html" target="_blank" rel="noopener">Mở ↗</a>` : ""}
          ${hasRole(profile, "admin") || (hasRole(profile, "editor") && p.created_by === profile.id && p.status === "draft") ? html`<button class="btn btn-ghost btn-sm" data-del="${p.id}" data-title="${p.title}" aria-label="Xóa ${p.title}">Xóa</button>` : ""}</td></tr>`)}</tbody></table></div>`);
    const pages = Math.max(1, Math.ceil((count || 0) / SIZE));
    if (st.page > pages) { st.page = pages; return load(); }
    render($("#pager"), html`<span class="muted small">${count || 0} bài viết</span><span class="actions">
      <button class="btn btn-ghost btn-sm" id="prev" ${raw(st.page <= 1 ? "disabled" : "")}>‹ Trước</button><span class="small" style="align-self:center">Trang ${st.page}/${pages}</span>
      <button class="btn btn-ghost btn-sm" id="next" ${raw(st.page >= pages ? "disabled" : "")}>Sau ›</button></span>`);
    $("#prev")?.addEventListener("click", () => { st.page--; load(); });
    $("#next")?.addEventListener("click", () => { st.page++; load(); });
  }

  $("#q").addEventListener("input", debounce((e) => { st.q = e.target.value.trim(); st.page = 1; load(); }));
  $("#status").addEventListener("change", (e) => { st.status = e.target.value; st.page = 1; load(); });
  $("#cat").addEventListener("change", (e) => { st.cat = e.target.value; st.page = 1; load(); });
  $("#list").addEventListener("click", async (e) => {
    const b = e.target.closest("[data-del]"); if (!b) return;
    const ok = await confirmDialog({ title: "Xóa bài viết?", danger: true, confirmText: "Xóa bài", message: `Bài "${b.dataset.title}" sẽ bị xóa vĩnh viễn và không thể khôi phục.` });
    if (!ok) return;
    const { data, error } = await sb.from("posts").delete().eq("id", b.dataset.del).select("id,status");
    if (error || !data?.length) return toast(error ? explainError(error) : "Bạn không có quyền xóa bài này.", "error");
    toast("Đã xóa bài viết.", "ok"); if (data[0].status !== "draft") triggerBuild(); load();
  });
  load();
}
main().catch((e) => console.error(e));
