import { sb, configured, html, render, $, explainError } from "../core.js";

const safeNext = (n) => (/^[a-z-]+\.html(\?[\w=&%.-]*)?$/.test(n || "") ? n : "index.html");

async function main() {
  if (configured) {
    const { data } = await sb.auth.getSession();
    if (data.session) { location.replace(safeNext(new URLSearchParams(location.search).get("next"))); return; }
  }
  document.body.innerHTML = html`<div class="login-wrap"><form class="login-card" id="f" novalidate>
      <img class="logo" src="../img/logo.png" alt="Logo Giáo Xứ Hòa Giang" />
      <h1>Giáo Xứ Hòa Giang</h1><p class="sub">Đăng nhập trang quản trị nội dung</p>
      ${configured ? "" : html`<div class="notice notice-warn" role="alert">Chưa cấu hình Supabase (admin/js/config.js).</div>`}
      <div id="msg" role="alert"></div>
      <div class="field"><label for="email">Email</label><input id="email" type="email" autocomplete="username" required /></div>
      <div class="field"><label for="pw">Mật khẩu</label><input id="pw" type="password" autocomplete="current-password" required /></div>
      <button class="btn btn-gold" id="go" type="submit" ${configured ? "" : html`disabled`}>Đăng nhập</button>
      <p class="small muted" style="text-align:center;margin-top:1rem">Tài khoản do Quản trị viên cấp. Quên mật khẩu? Liên hệ Quản trị viên.</p>
    </form></div>`.s;
  $("#f").addEventListener("submit", async (e) => {
    e.preventDefault();
    const email = $("#email").value.trim(), password = $("#pw").value;
    const msg = $("#msg"), btn = $("#go");
    if (!email || !password) { render(msg, html`<div class="notice notice-error">Vui lòng nhập email và mật khẩu.</div>`); return; }
    btn.disabled = true; btn.textContent = "Đang đăng nhập…"; msg.innerHTML = "";
    const { error } = await sb.auth.signInWithPassword({ email, password });
    if (error) {
      // Thông báo chung, không tiết lộ email có tồn tại hay không
      const net = /fetch|network/i.test(error.message);
      render(msg, html`<div class="notice notice-error">${net ? explainError(error) : "Email hoặc mật khẩu không đúng."}</div>`);
      btn.disabled = false; btn.textContent = "Đăng nhập"; $("#pw").value = ""; $("#pw").focus(); return;
    }
    location.replace(safeNext(new URLSearchParams(location.search).get("next")));
  });
  $("#email").focus();
}
main();
