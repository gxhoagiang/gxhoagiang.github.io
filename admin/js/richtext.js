// Trình soạn thảo trực quan (Quill 2) + làm sạch HTML ở trình duyệt (DOMPurify).
// Quy tắc làm sạch ở đây PHẢI cùng tinh thần với tools/cms/sanitize.py (nơi làm sạch cuối cùng trước khi công khai).
import { esc } from "./core.js";

const TAGS = ["p", "br", "hr", "strong", "b", "em", "i", "u", "s", "a", "ul", "ol", "li", "h2", "h3", "h4", "blockquote", "figure", "figcaption", "img", "div", "span"];
const ATTRS = ["href", "title", "target", "rel", "src", "alt", "width", "height", "loading", "class", "style"];
const CLASS_OK = /^(u-[a-z0-9-]+|article-[a-z-]+|prize-box|notice-box|callout-[a-z]+|schedule-list|grid-2|ql-align-(center|right|justify)|ql-indent-[1-8]|img-caption|figure-[a-z]+)$/;
const STYLE_PROPS = new Set(["color", "background", "background-color", "font-weight", "font-style", "font-size", "text-align", "line-height", "margin", "margin-top", "margin-bottom", "margin-left", "margin-right", "padding", "padding-top", "padding-bottom", "padding-left", "padding-right", "border-left", "border", "border-radius", "list-style", "text-decoration", "display", "gap", "grid-template-columns", "align-items", "justify-content"]);
const DISPLAY_OK = new Set(["block", "flex", "grid", "inline", "inline-block"]);

function cleanStyle(v) {
  const out = [];
  for (const d of v.split(";")) {
    const i = d.indexOf(":"); if (i < 0) continue;
    const p = d.slice(0, i).trim().toLowerCase(), val = d.slice(i + 1).trim();
    if (!STYLE_PROPS.has(p) || !/^[#a-zA-Z0-9 .,%()\-!]+$/.test(val) || /url\(|expression|javascript/i.test(val)) continue;
    if (p === "display" && !DISPLAY_OK.has(val.toLowerCase())) continue;
    if (val.includes("(") && !/^[^()]*(var|rgb|rgba|calc|repeat|minmax)\([^()]*\)[^()]*$/i.test(val)) continue;
    out.push(`${p}: ${val}`);
  }
  return out.join("; ");
}

let hooked = false;
export function sanitize(dirty) {
  if (!hooked) {
    hooked = true;
    window.DOMPurify.addHook("afterSanitizeAttributes", (node) => {
      if (node.hasAttribute?.("class")) {
        const kept = node.getAttribute("class").split(/\s+/).filter((c) => CLASS_OK.test(c)).join(" ");
        kept ? node.setAttribute("class", kept) : node.removeAttribute("class");
      }
      if (node.hasAttribute?.("style")) { const s = cleanStyle(node.getAttribute("style")); s ? node.setAttribute("style", s) : node.removeAttribute("style"); }
      if (node.tagName === "A" && node.getAttribute("target") === "_blank") node.setAttribute("rel", "noopener noreferrer");
      if (node.tagName === "IMG") { const s = node.getAttribute("src") || ""; if (!(s.startsWith("https://") || (s.startsWith("/") && !s.startsWith("//")) || /^http:\/\/(localhost|127\.0\.0\.1)[:/]/.test(s))) node.removeAttribute("src"); }
    });
  }
  return window.DOMPurify.sanitize(dirty || "", { ALLOWED_TAGS: TAGS, ALLOWED_ATTR: ATTRS, ALLOW_DATA_ATTR: false, ALLOWED_URI_REGEXP: /^(?:https?:|mailto:|tel:|\/(?!\/))/i });
}

/** Nội dung có "an toàn" để mở bằng trình soạn thảo trực quan không (không mất định dạng)? */
export function isVisualSafe(htmlText) {
  const doc = new DOMParser().parseFromString(`<body>${htmlText || ""}</body>`, "text/html");
  const okTags = new Set(["P", "BR", "STRONG", "B", "EM", "I", "U", "A", "UL", "OL", "LI", "H2", "H3", "BLOCKQUOTE", "FIGURE", "FIGCAPTION", "IMG"]);
  for (const el of doc.body.querySelectorAll("*")) {
    if (!okTags.has(el.tagName)) return false;
    if (el.hasAttribute("style")) return false;
    const cls = el.getAttribute("class");
    if (cls && !cls.split(/\s+/).every((c) => /^ql-(align-(center|right|justify)|indent-\d)$/.test(c))) return false;
  }
  return true;
}

export function createVisualEditor(host, { onChange, onInsertImage }) {
  const Quill = window.Quill;
  const BlockEmbed = Quill.import("blots/block/embed");
  const Delta = Quill.import("delta");

  class FigureBlot extends BlockEmbed {
    static blotName = "figure";
    static tagName = "figure";
    static create(value) {
      const node = super.create();
      node.setAttribute("contenteditable", "false");
      const img = document.createElement("img");
      img.setAttribute("src", value.src || ""); img.setAttribute("alt", value.alt || "");
      node.appendChild(img);
      if (value.caption) { const c = document.createElement("figcaption"); c.textContent = value.caption; node.appendChild(c); }
      return node;
    }
    static value(node) {
      return { src: node.querySelector("img")?.getAttribute("src") || "", alt: node.querySelector("img")?.getAttribute("alt") || "", caption: node.querySelector("figcaption")?.textContent || "" };
    }
  }
  if (!Quill.__gxFigure) { Quill.register(FigureBlot); Quill.__gxFigure = true; }

  host.innerHTML = `<div id="ql-toolbar" role="toolbar" aria-label="Công cụ định dạng">
    <span class="ql-formats"><select class="ql-header" aria-label="Kiểu đoạn"><option selected></option><option value="2"></option><option value="3"></option></select></span>
    <span class="ql-formats"><button class="ql-bold" aria-label="In đậm" title="In đậm (Ctrl+B)"></button><button class="ql-italic" aria-label="In nghiêng" title="In nghiêng (Ctrl+I)"></button><button class="ql-underline" aria-label="Gạch chân"></button></span>
    <span class="ql-formats"><button class="ql-list" value="ordered" aria-label="Danh sách số"></button><button class="ql-list" value="bullet" aria-label="Danh sách chấm"></button><button class="ql-blockquote" aria-label="Trích dẫn"></button></span>
    <span class="ql-formats"><button class="ql-align" value="" aria-label="Canh trái"></button><button class="ql-align" value="center" aria-label="Canh giữa"></button></span>
    <span class="ql-formats"><button class="ql-link" aria-label="Chèn liên kết"></button><button type="button" id="ql-fig" class="btn btn-ghost btn-sm" style="width:auto;height:auto;margin-left:4px">🖼 Chèn ảnh</button></span>
    <span class="ql-formats"><button class="ql-clean" aria-label="Xóa định dạng"></button></span></div><div id="ql-body"></div>`;

  const quill = new Quill("#ql-body", {
    theme: "snow", placeholder: "Bắt đầu viết nội dung bài tại đây…",
    modules: { toolbar: "#ql-toolbar", clipboard: { matchVisual: false } },
    formats: ["header", "bold", "italic", "underline", "list", "blockquote", "link", "align", "figure"],
  });
  quill.clipboard.addMatcher("FIGURE", (node) => new Delta().insert({ figure: FigureBlot.value(node) }));
  quill.on("text-change", (_d, _o, source) => { if (source === "user") onChange && onChange(); });
  host.querySelector("#ql-fig").addEventListener("click", async () => {
    const v = await onInsertImage(); if (!v) return;
    const idx = (quill.getSelection(true) || { index: quill.getLength() }).index;
    quill.insertEmbed(idx, "figure", v, "user"); quill.setSelection(idx + 1, 0);
  });
  // Bấm vào ảnh đã chèn để sửa chú thích / xóa
  quill.root.addEventListener("click", async (e) => {
    const fig = e.target.closest("figure"); if (!fig) return;
    const blot = Quill.find(fig); const cur = FigureBlot.value(fig);
    const v = await onInsertImage(cur); if (v === undefined) return;
    const index = quill.getIndex(blot);
    quill.deleteText(index, 1, "user"); if (v) quill.insertEmbed(index, "figure", v, "user");
  });

  return {
    getHTML() {
      // Quill 2 đổi MỌI dấu cách thành &nbsp; (làm đoạn văn không xuống dòng được) => trả về dấu cách thường
      const h = quill.getSemanticHTML().replace(/&nbsp;/g, " "); return h.replace(/<p><\/p>/g, "").replace(/(<p>(<br>|&nbsp;|\s)*<\/p>)+$/g, ""); },
    setHTML(h) { quill.setContents(quill.clipboard.convert({ html: h || "" }), "silent"); },
    isEmpty() { return quill.getText().trim().length === 0 && !quill.root.querySelector("figure"); },
    setReadOnly(ro) { quill.enable(!ro); },
    focus() { quill.focus(); },
  };
}

export const previewDoc = ({ heading, title, categoryName, cover, coverAlt, content, dateText, source }) => {
  const base = new URL("../", location.href).href;
  return `<!doctype html><html lang="vi"><head><meta charset="utf-8"><base href="${esc(base)}"><link rel="stylesheet" href="css/style.css"></head>
  <body><main class="container section-padding article-container"><a class="back-link">← Quay lại danh sách tin tức</a>
  <article class="card article-card"><div class="article-header"><span class="tag">${esc(categoryName || "Tin Giáo Xứ")}</span>
  <h1 class="article-title">${esc(heading || title || "(Chưa có tiêu đề)")}</h1><p class="article-meta">Đăng ngày: ${esc(dateText)}${source ? " | Nguồn: " + esc(source) : ""} | #gxhoagiang</p></div>
  ${cover ? `<img src="${esc(cover)}" alt="${esc(coverAlt)}" class="article-img" />` : ""}${content}</article></main></body></html>`;
};
