import { sb, html, raw, render, mountShell, requireStaff, ROLE_LABEL, ROLE_RANK, fmtDateTime, explainError, toast, $ } from "../core.js";

async function main() {
  const { profile } = await requireStaff("admin");
  const app = mountShell(profile, "users.html");
  const isSuper = profile.role === "super_admin";
  render(app, html`<div class="page-head"><div><h1>Tài khoản quản trị</h1><p>Phân quyền cho người tham gia soạn tin.</p></div></div>
    <div class="notice notice-info"><b>Thêm người mới:</b> vào Supabase → Authentication → Users → <i>Invite user</i> (hoặc Add user). Người đó sẽ xuất hiện ở đây ở trạng thái <b>chưa kích hoạt</b>; bạn chọn vai trò và bấm kích hoạt. ${isSuper ? "" : "Admin chỉ được quản lý Biên tập viên và Người xem."}</div>
    <div class="card"><div id="list"><span class="spinner"></span></div></div>`);

  async function load() {
    const { data, error } = await sb.from("profiles").select("id,email,full_name,role,is_active,created_at").order("created_at");
    if (error) return render($("#list"), html`<div class="notice notice-error" role="alert">${explainError(error)}</div>`);
    const assignable = isSuper ? ["viewer", "editor", "admin", "super_admin"] : ["viewer", "editor"];
    render($("#list"), html`<div class="table-wrap"><table class="data"><thead><tr><th>Tài khoản</th><th>Vai trò</th><th>Trạng thái</th><th>Tạo lúc</th></tr></thead><tbody>
      ${data.map((u) => {
        const self = u.id === profile.id;
        const locked = self || (!isSuper && ROLE_RANK[u.role] >= ROLE_RANK.admin);
        return html`<tr><td class="title-cell"><b>${u.full_name || u.email}</b><small>${u.email}${self ? " (bạn)" : ""}</small></td>
          <td><select data-role="${u.id}" aria-label="Vai trò của ${u.email}" ${raw(locked ? "disabled" : "")}>${(locked ? Object.keys(ROLE_LABEL) : assignable).map((r) => html`<option value="${r}" ${raw(u.role === r ? "selected" : "")}>${ROLE_LABEL[r]}</option>`)}</select></td>
          <td><label style="font-weight:400;margin:0"><input type="checkbox" data-active="${u.id}" ${raw(u.is_active ? "checked" : "")} ${raw(locked ? "disabled" : "")} /> ${u.is_active ? "Đang hoạt động" : "Chưa kích hoạt / bị khóa"}</label></td>
          <td class="small">${fmtDateTime(u.created_at)}</td></tr>`;
      })}</tbody></table></div>`);
  }

  async function apply(id, patch) {
    const { error } = await sb.rpc("admin_set_user", { target: id, ...patch });
    if (error) toast(explainError(error), "error", 7000); else toast("Đã cập nhật tài khoản.", "ok");
    load();
  }
  $("#list").addEventListener("change", (e) => {
    if (e.target.dataset.role) apply(e.target.dataset.role, { new_role: e.target.value });
    if (e.target.dataset.active) apply(e.target.dataset.active, { new_active: e.target.checked });
  });
  load();
}
main().catch((e) => console.error(e));
