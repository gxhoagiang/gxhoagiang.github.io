import { html, render, mountShell, requireStaff, $ } from "../core.js";
import { createMediaBrowser } from "../media-lib.js";

async function main() {
  const { profile } = await requireStaff("viewer");
  const app = mountShell(profile, "media.html");
  render(app, html`<div class="page-head"><div><h1>Thư viện ảnh</h1><p>Tải ảnh lên một lần, dùng lại cho nhiều bài viết.</p></div></div><div class="card" id="mb"></div>`);
  createMediaBrowser($("#mb"), profile);
}
main().catch((e) => console.error(e));
