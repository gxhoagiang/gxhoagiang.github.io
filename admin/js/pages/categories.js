import { sb, html, raw, render, mountShell, requireStaff, slugify, explainError, confirmDialog, toast, $ } from "../core.js";

async function main() {
  const { profile } = await requireStaff("admin");
  const app = mountShell(profile, "categories.html");
  render(app, html`<div class="page-head"><div><h1>Danh mục</h1><p>Các nhóm tin hiển thị ở nút lọc trang Tin Tức.</p></div></div>
    <div class="card"><h2>Thêm danh mục</h2><form id="add" class="toolbar" novalidate><input id="n-name" type="text" placeholder="Tên danh mục, ví dụ: Hành Hương" maxlength="60" aria-label="Tên danh mục" required />
    <input id="n-order" type="number" value="100" style="width:100px" aria-label="Thứ tự" /><button class="btn" type="submit">Thêm</button></form></div>
    <div class="card"><div id="list"><span class="spinner"></span></div></div>`);

  async function load() {
    const [{ data, error }, { data: posts }] = await Promise.all([
      sb.from("categories").select("id,slug,name,sort_order").order("sort_order"), sb.from("posts").select("category_id")]);
    if (error) return render($("#list"), html`<div class="notice notice-error" role="alert">${explainError(error)}</div>`);
    const n = {}; (posts || []).forEach((p) => { n[p.category_id] = (n[p.category_id] || 0) + 1; });
    render($("#list"), html`<div class="table-wrap"><table class="data"><thead><tr><th>Tên</th><th>Slug</th><th>Thứ tự</th><th>Số bài</th><th></th></tr></thead><tbody>
      ${data.map((c) => html`<tr><td><input type="text" data-f="name" data-id="${c.id}" value="${c.name}" maxlength="60" aria-label="Tên ${c.name}" /></td>
        <td class="small">${c.slug}</td><td><input type="number" data-f="sort_order" data-id="${c.id}" value="${c.sort_order}" style="width:90px" aria-label="Thứ tự ${c.name}" /></td>
        <td>${n[c.id] || 0}</td><td class="actions"><button class="btn btn-sm" data-save="${c.id}">Lưu</button><button class="btn btn-ghost btn-sm" data-del="${c.id}" data-name="${c.name}" data-n="${n[c.id] || 0}">Xóa</button></td></tr>`)}</tbody></table></div>`);
  }
  $("#add").addEventListener("submit", async (e) => {
    e.preventDefault(); const name = $("#n-name").value.trim(); if (!name) return toast("Hãy nhập tên danh mục.", "error");
    const slug = slugify(name); if (!slug) return toast("Tên danh mục không hợp lệ.", "error");
    const { error } = await sb.from("categories").insert({ name, slug, sort_order: +$("#n-order").value || 100 });
    if (error) return toast(error.code === "23505" ? "Danh mục này đã tồn tại." : explainError(error), "error");
    toast("Đã thêm danh mục.", "ok"); $("#n-name").value = ""; load();
  });
  $("#list").addEventListener("click", async (e) => {
    const s = e.target.closest("[data-save]"), d = e.target.closest("[data-del]");
    if (s) {
      const id = s.dataset.save, name = $(`[data-f=name][data-id="${id}"]`).value.trim(), sort_order = +$(`[data-f=sort_order][data-id="${id}"]`).value || 0;
      if (!name) return toast("Tên không được để trống.", "error");
      const { data, error } = await sb.from("categories").update({ name, sort_order }).eq("id", id).select();
      if (error || !data?.length) return toast(error ? explainError(error) : "Không lưu được.", "error");
      toast("Đã lưu.", "ok"); load();
    }
    if (d) {
      const ok = await confirmDialog({ title: "Xóa danh mục?", danger: true, confirmText: "Xóa",
        message: d.dataset.n > 0 ? `Danh mục "${d.dataset.name}" đang có ${d.dataset.n} bài. Các bài này sẽ trở thành "chưa phân loại".` : `Xóa danh mục "${d.dataset.name}"?` });
      if (!ok) return;
      const { data, error } = await sb.from("categories").delete().eq("id", d.dataset.del).select();
      if (error || !data?.length) return toast(error ? explainError(error) : "Không xóa được.", "error");
      toast("Đã xóa danh mục.", "ok"); load();
    }
  });
  load();
}
main().catch((e) => console.error(e));
