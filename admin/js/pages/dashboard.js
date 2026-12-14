import { sb, html, raw, render, mountShell, requireStaff, hasRole, STATUS_LABEL, fmtDateTime, explainError, $ } from "../core.js";

async function main() {
  const { profile } = await requireStaff("viewer");
  const app = mountShell(profile, "index.html");
  render(app, html`<div class="page-head"><div><h1>Tổng quan</h1><p>Xin chào ${profile.full_name || profile.email}.</p></div>
    <div class="actions">${hasRole(profile, "editor") ? html`<a class="btn btn-gold" href="post-edit.html">+ Viết bài mới</a>` : ""}
    <a class="btn btn-ghost" href="posts.html">Quản lý bài viết</a></div></div>
    <div id="stats" class="grid-stats"><div class="card stat"><span class="spinner"></span></div></div>
    <div class="two-col"><div class="card"><h2>Bài viết mới cập nhật</h2><div id="latest"><span class="spinner"></span></div></div>
    <div><div class="card"><h2>Sắp xuất bản</h2><div id="upcoming"><span class="spinner"></span></div></div>
    <div class="card"><h2>Lưu ý</h2><p class="small muted">Sau khi bấm <b>Xuất bản</b>, bài sẽ lên website sau khoảng 1–3 phút (website được dựng lại tự động). Bài nháp và bài đã ẩn không bao giờ hiện công khai.</p></div></div></div>`);

  const count = async (f) => { let q = sb.from("posts").select("id", { count: "exact", head: true }); q = f(q); const { count, error } = await q; if (error) throw error; return count; };
  try {
    const [total, pub, draft, sched, hidden] = await Promise.all([
      count((q) => q), count((q) => q.eq("status", "published")), count((q) => q.eq("status", "draft")),
      count((q) => q.eq("status", "scheduled")), count((q) => q.eq("status", "hidden"))]);
    const card = (n, l) => html`<div class="card stat"><strong>${n}</strong><span>${l}</span></div>`;
    render($("#stats"), html`${card(total, "Tổng số bài")}${card(pub, "Đã xuất bản")}${card(draft, "Bản nháp")}${card(sched, "Hẹn giờ")}${card(hidden, "Đã ẩn")}`);
  } catch (e) { render($("#stats"), html`<div class="notice notice-error" role="alert">${explainError(e)}</div>`); }

  const { data: latest, error } = await sb.from("posts").select("id,title,status,updated_at,slug").order("updated_at", { ascending: false }).limit(6);
  render($("#latest"), error ? html`<div class="notice notice-error">${explainError(error)}</div>` : !latest.length ? html`<div class="empty">Chưa có bài viết nào.</div>` :
    html`<table class="data"><tbody>${latest.map((p) => html`<tr><td class="title-cell"><a href="post-edit.html?id=${p.id}">${p.title}</a><small>${fmtDateTime(p.updated_at)}</small></td>
      <td><span class="badge badge-${p.status}">${STATUS_LABEL[p.status]}</span></td></tr>`)}</tbody></table>`);

  const { data: up } = await sb.from("posts").select("id,title,published_at").eq("status", "scheduled").gt("published_at", new Date().toISOString()).order("published_at").limit(5);
  render($("#upcoming"), !up?.length ? html`<div class="empty small">Không có bài hẹn giờ.</div>` :
    html`<ul style="padding-left:1.1rem;margin:0">${up.map((p) => html`<li><a href="post-edit.html?id=${p.id}">${p.title}</a><br><span class="small muted">${fmtDateTime(p.published_at)}</span></li>`)}</ul>`);
}
main().catch((e) => console.error(e));
