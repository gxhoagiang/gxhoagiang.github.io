/* ==========================================================
   GIÁO XỨ HÒA GIANG — script dùng chung cho mọi trang
   Gồm: nạp header/footer, menu, modal ảnh, gallery bài viết,
   tìm kiếm/lọc tin, tin mới ở trang chủ, nút liên kết nổi.
   ========================================================== */

/** Thoát ký tự HTML. BẮT BUỘC dùng cho mọi dữ liệu chèn vào innerHTML. */
function escapeHtml(value) {
  return String(value ?? "").replace(
    /[&<>"']/g,
    (ch) =>
      ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[ch],
  );
}

/** Chỉ cho phép URL tương đối cùng site hoặc http(s); chặn javascript:, data:... */
function safeUrl(url) {
  const value = String(url ?? "").trim();
  if (!value) return "#";
  if (/^(https?:)?\/\//i.test(value) || !/^[a-z][a-z0-9+.-]*:/i.test(value)) {
    return value;
  }
  return "#";
}

/** Địa chỉ gốc của thư mục site, suy ra từ vị trí file script này (chạy đúng ở mọi độ sâu URL, kể cả trang 404). */
const SITE_BASE = (() => {
  const src = document.currentScript && document.currentScript.src;
  return src ? new URL("../", src).href : "";
})();

/** Tên trang hiện tại, ví dụ "tin-tuc.html"; thư mục gốc coi là "index.html". */
function currentPageName() {
  return window.location.pathname.split("/").pop() || "index.html";
}

document.addEventListener("DOMContentLoaded", function () {
  loadComponent("header-placeholder", SITE_BASE + "components/header.html", initHeader);
  loadComponent("footer-placeholder", SITE_BASE + "components/footer.html");
  ensureImageModal();
  renderPostGalleries();
  linkCardImages();
  initNewsFilter();
  loadDynamicNews();
  addFloatingWidgets();
  ensureCanonical();
});

/* ---------- 1. Header & Footer ---------- */
function loadComponent(placeholderId, url, onLoaded) {
  const placeholder = document.getElementById(placeholderId);
  if (!placeholder) return;
  fetch(url)
    .then((response) => {
      if (!response.ok) throw new Error(`Không thể nạp ${url}`);
      return response.text();
    })
    .then((html) => {
      placeholder.innerHTML = html;
      if (onLoaded) onLoaded();
    })
    .catch((err) => console.warn("Lưu ý:", err.message));
}

function initHeader() {
  const page = currentPageName();
  document.querySelectorAll("#main-nav a").forEach((link) => {
    if (link.getAttribute("data-page") === page) {
      link.classList.add("active");
      link.setAttribute("aria-current", "page");
    }
  });

  const button = document.getElementById("mobile-btn");
  const nav = document.getElementById("main-nav");
  if (!button || !nav) return;

  const setOpen = (open) => {
    nav.classList.toggle("show", open);
    button.setAttribute("aria-expanded", String(open));
    button.setAttribute("aria-label", open ? "Đóng menu" : "Mở menu");
  };
  button.addEventListener("click", () =>
    setOpen(!nav.classList.contains("show")),
  );
  nav.addEventListener("click", (e) => {
    if (e.target.closest("a")) setOpen(false);
  });
  document.addEventListener("keydown", (e) => {
    if (e.key === "Escape" && nav.classList.contains("show")) {
      setOpen(false);
      button.focus();
    }
  });
}

/* ---------- 2. Modal phóng to ảnh (kiểu dáng: css/src/components/modal.css) ---------- */
function ensureImageModal() {
  if (document.getElementById("image-modal")) return;
  document.body.insertAdjacentHTML(
    "beforeend",
    `
    <div id="image-modal" class="modal" role="dialog" aria-modal="true" aria-label="Xem ảnh phóng to">
      <button type="button" class="modal-close" aria-label="Đóng">&times;</button>
      <a id="modal-download" class="modal-download" href="" download>
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
          <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path>
          <polyline points="7 10 12 15 17 10"></polyline>
          <line x1="12" y1="15" x2="12" y2="3"></line>
        </svg>
        Tải về
      </a>
      <img id="modal-img" src="" alt="Ảnh phóng to" />
    </div>`,
  );
  const modal = document.getElementById("image-modal");
  // Bấm nền hoặc nút × thì đóng; bấm vào ảnh / nút tải thì không.
  modal.addEventListener("click", (e) => {
    if (e.target === modal || e.target.closest(".modal-close")) closeModal();
  });
}

let lastFocusedBeforeModal = null;

function openModal(imgSrc, downloadName) {
  ensureImageModal();
  const modal = document.getElementById("image-modal");
  const modalImg = document.getElementById("modal-img");
  const modalDownload = document.getElementById("modal-download");
  lastFocusedBeforeModal = document.activeElement;
  modalImg.src = imgSrc;
  if (modalDownload) {
    modalDownload.href = imgSrc;
    modalDownload.setAttribute("download", downloadName || "GX-HoaGiang-Image.jpg");
  }
  modal.classList.add("is-open");
  const closeBtn = modal.querySelector(".modal-close");
  if (closeBtn) closeBtn.focus();
}

function closeModal() {
  const modal = document.getElementById("image-modal");
  if (!modal) return;
  modal.classList.remove("is-open");
  if (lastFocusedBeforeModal && lastFocusedBeforeModal.focus) {
    lastFocusedBeforeModal.focus();
  }
}

document.addEventListener("keydown", (e) => {
  const modal = document.getElementById("image-modal");
  if (e.key === "Escape" && modal && modal.classList.contains("is-open")) {
    closeModal();
  }
});

/* ---------- 3. Gallery trong bài viết (.post-gallery data-start/end) ---------- */
function renderPostGalleries() {
  document.querySelectorAll(".post-gallery").forEach((gallery) => {
    const start = parseInt(gallery.getAttribute("data-start"), 10);
    const end = parseInt(gallery.getAttribute("data-end"), 10);
    if (!start || !end || end < start) return;

    let html = "";
    for (let i = start; i <= end; i++) {
      const name = `GX-HoaGiang-${String(i).padStart(3, "0")}.jpg`;
      // Ảnh nhỏ cho lưới; nếu chưa có thì dùng ảnh gốc để trang không bị vỡ.
      html += `<img src="./thu_vien/thumb/${i}.jpg" data-full="./thu_vien/${i}.jpg" data-name="${name}" alt="Ảnh sự kiện Giáo Xứ Hòa Giang ${i}" loading="lazy" decoding="async" tabindex="0" role="button">`;
    }
    gallery.innerHTML = html;

    gallery.addEventListener("error", (e) => {
      const img = e.target;
      if (img.tagName === "IMG" && img.src !== new URL(img.dataset.full, location.href).href) {
        img.src = img.dataset.full;
      }
    }, true);
    const open = (img) => openModal(img.dataset.full, img.dataset.name);
    gallery.addEventListener("click", (e) => {
      const img = e.target.closest("img[data-full]");
      if (img) open(img);
    });
    gallery.addEventListener("keydown", (e) => {
      const img = e.target.closest("img[data-full]");
      if (img && (e.key === "Enter" || e.key === " ")) {
        e.preventDefault();
        open(img);
      }
    });
  });
}

/* ---------- 4. Bọc link cho ảnh trong thẻ tin ---------- */
function linkCardImages() {
  document.querySelectorAll(".card").forEach((card) => {
    const img = card.querySelector("img");
    const detailLink =
      card.querySelector(".card-title a, a.card-link, .article-header a") ||
      card.querySelector("a[href]");
    if (img && detailLink && img.parentElement.tagName !== "A") {
      const wrapper = document.createElement("a");
      wrapper.href = detailLink.getAttribute("href");
      wrapper.style.display = "block";
      img.parentNode.insertBefore(wrapper, img);
      wrapper.appendChild(img);
    }
  });
}

/* ---------- 5. Tìm kiếm & lọc danh mục tin tức ---------- */
function removeAccents(str) {
  return String(str)
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .replace(/đ/g, "d")
    .replace(/Đ/g, "D")
    .toLowerCase();
}

function normalizeCategory(str) {
  if (!str) return "";
  return removeAccents(str).replace(/[\s-]+/g, "");
}

function initNewsFilter() {
  const searchInput = document.getElementById("search-input");
  const suggestionsBox = document.getElementById("search-suggestions");
  const filterButtons = document.querySelectorAll(".filter-btn");
  let currentCategory = "all";

  window.filterAndSearch = function () {
    const rawKeyword = searchInput ? searchInput.value.trim() : "";
    const keyword = removeAccents(rawKeyword);
    let matchCount = 0;
    let suggestionHTML = "";

    document.querySelectorAll(".card").forEach((card) => {
      const titleElem = card.querySelector(".card-title");
      const tagElem = card.querySelector(".tag");
      const linkElem =
        card.querySelector(".card-title a") || card.querySelector("a");

      const titleText = titleElem ? titleElem.textContent.trim() : "";
      const tagText = tagElem ? tagElem.textContent.trim() : "";
      const postUrl = linkElem ? linkElem.getAttribute("href") : "#";

      const cleanTitle = removeAccents(titleText);
      const cleanTag = normalizeCategory(tagText);

      const matchesCategory =
        currentCategory === "all" || cleanTag === currentCategory;
      const matchesSearch =
        keyword === "" ||
        cleanTitle.includes(keyword) ||
        cleanTag.includes(keyword);

      if (matchesCategory && matchesSearch) {
        card.style.removeProperty("display");
        if (searchInput && rawKeyword && matchCount < 5 && suggestionsBox) {
          matchCount++;
          suggestionHTML += `<a class="search-suggestion" href="${escapeHtml(safeUrl(postUrl))}">🔍 <b>${escapeHtml(titleText)}</b> <span class="search-suggestion-tag">${escapeHtml(tagText)}</span></a>`;
        }
      } else {
        card.style.setProperty("display", "none", "important");
      }
    });

    if (suggestionsBox) {
      const show = searchInput && rawKeyword && suggestionHTML !== "";
      suggestionsBox.innerHTML = show ? suggestionHTML : "";
      suggestionsBox.style.display = show ? "block" : "none";
    }
  };

  if (searchInput) {
    searchInput.addEventListener("input", window.filterAndSearch);
    document.addEventListener("click", (e) => {
      if (
        suggestionsBox &&
        !searchInput.contains(e.target) &&
        !suggestionsBox.contains(e.target)
      ) {
        suggestionsBox.style.display = "none";
      }
    });
    searchInput.addEventListener("keydown", (e) => {
      if (e.key === "Escape" && suggestionsBox) {
        suggestionsBox.style.display = "none";
      }
    });
  }

  filterButtons.forEach((button) => {
    button.setAttribute("aria-pressed", String(button.classList.contains("active")));
    button.addEventListener("click", function () {
      filterButtons.forEach((btn) => {
        btn.classList.remove("active");
        btn.setAttribute("aria-pressed", "false");
      });
      this.classList.add("active");
      this.setAttribute("aria-pressed", "true");
      const filterValue =
        this.getAttribute("data-filter") || this.textContent.trim();
      currentCategory = normalizeCategory(filterValue);
      window.filterAndSearch();
    });
  });
}

/* ---------- 6. Tin mới ở trang chủ ---------- */
function newsCardData(card) {
  const text = (sel) => card.querySelector(sel)?.textContent?.trim() || "";
  return {
    img: card.querySelector("img")?.getAttribute("src") || "",
    alt: card.querySelector("img")?.getAttribute("alt") || "",
    title: text(".card-title, h3, h2"),
    link: card.querySelector("a")?.getAttribute("href") || "#",
    tag: text(".tag") || "Thông Báo",
    desc: text(".card-desc, p"),
    date: text(".card-date, .article-meta"),
  };
}

/**
 * Lấy danh sách tin cho trang chủ.
 * 1) data/posts.json (do tools/build_site.py sinh từ CMS) — nguồn chính.
 * 2) Dự phòng: đọc các thẻ trong tin-tuc.html (khi chưa có posts.json hoặc file lỗi).
 */
async function fetchNewsItems() {
  try {
    const res = await fetch(SITE_BASE + "data/posts.json", { cache: "no-cache" });
    if (res.ok) {
      const data = await res.json();
      if (Array.isArray(data.posts)) {
        return data.posts.map((p) => ({
          img: p.cover, alt: p.cover_alt || p.title, title: p.title, link: p.url,
          tag: p.category, desc: p.excerpt, date: p.date,
        }));
      }
    }
  } catch (err) {
    console.warn("Không đọc được data/posts.json, dùng tin-tuc.html:", err.message);
  }
  const response = await fetch(SITE_BASE + "tin-tuc.html");
  if (!response.ok) throw new Error(`HTTP ${response.status}`);
  const doc = new DOMParser().parseFromString(await response.text(), "text/html");
  return Array.from(doc.querySelectorAll(".card")).map(newsCardData);
}

function renderNewsStatus(container, message, linkText) {
  container.innerHTML = `<p class="news-status">${escapeHtml(message)}${
    linkText
      ? ` <a href="tin-tuc.html" class="view-all">${escapeHtml(linkText)}</a>`
      : ""
  }</p>`;
}

async function loadDynamicNews() {
  const container = document.getElementById("dynamic-news-container");
  if (!container) return;
  renderNewsStatus(container, "Đang tải tin tức…");

  try {
    const cards = await fetchNewsItems();

    if (cards.length === 0) {
      renderNewsStatus(container, "Chưa có tin tức nào được đăng.");
      return;
    }

    const [hero, ...rest] = cards;
    let html = `
      <div class="container" style="margin-top: 20px;">
        <div class="section-header">
          <h2>Tin Hot</h2>
          <a href="tin-tuc.html" class="view-all">Xem tất cả tin tức ➔</a>
        </div>
        <div class="hero-card" style="margin-bottom: 30px;">
          <a href="${escapeHtml(safeUrl(hero.link))}" style="display: block;">
            <img src="${escapeHtml(safeUrl(hero.img))}" alt="${escapeHtml(hero.alt || hero.title)}" class="hero-img" />
          </a>
          <div class="hero-body">
            <span class="tag">${escapeHtml(hero.tag)}</span>
            <h2 class="hero-title" style="margin: 10px 0; color: var(--navy-blue); font-size: 1.8rem; font-weight: bold;">
              <a href="${escapeHtml(safeUrl(hero.link))}" style="text-decoration: none; color: inherit;">${escapeHtml(hero.title)}</a>
            </h2>
            <p class="hero-desc" style="color: var(--text-muted); margin-bottom: 15px">${escapeHtml(hero.desc)}</p>
            <p class="article-meta" style="color: var(--text-muted); font-size: 0.9rem; margin-bottom: 15px;">${escapeHtml(hero.date)}</p>
            <a href="${escapeHtml(safeUrl(hero.link))}" class="btn-primary" style="display: inline-block;">Xem Chi Tiết ➔</a>
          </div>
        </div>
      </div>`;

    const grid = rest.slice(0, 3);
    if (grid.length > 0) {
      html += `
      <section class="container section-padding" style="margin-bottom: 40px;">
        <div class="section-header">
          <h2>Tin Tức & Thông Báo Gần Đây</h2>
          <a href="tin-tuc.html" class="view-all">Xem tất cả tin tức ➔</a>
        </div>
        <div class="grid-3" style="margin-top: 20px;">
          ${grid
            .map(
              (c) => `
            <article class="card">
              <a href="${escapeHtml(safeUrl(c.link))}" style="display: block;">
                <img src="${escapeHtml(safeUrl(c.img))}" alt="${escapeHtml(c.alt || c.title)}" class="card-img" loading="lazy" style="width: 100%; height: 200px; object-fit: cover; border-radius: 8px;">
              </a>
              <div class="card-body" style="padding: 15px;">
                <span class="tag">${escapeHtml(c.tag)}</span>
                <h3 class="card-title" style="font-size: 1.2rem; margin: 10px 0;">
                  <a href="${escapeHtml(safeUrl(c.link))}" style="text-decoration: none; color: inherit;">${escapeHtml(c.title)}</a>
                </h3>
                <p class="card-desc" style="color: #555; font-size: 0.95rem; margin-bottom: 10px;">${escapeHtml(c.desc)}</p>
                <p class="article-meta" style="color: #666; font-size: 0.9rem; margin-bottom: 10px;">${escapeHtml(c.date)}</p>
                <a href="${escapeHtml(safeUrl(c.link))}" class="card-link" style="font-weight: bold; text-decoration: none;">Xem Chi Tiết ➔</a>
              </div>
            </article>`,
            )
            .join("")}
        </div>
      </section>`;
    }

    container.innerHTML = html;
    if (typeof window.filterAndSearch === "function") window.filterAndSearch();
  } catch (error) {
    console.error("Lỗi tải tin tức:", error);
    renderNewsStatus(
      container,
      "Không tải được tin tức lúc này.",
      "Mở trang Tin Tức ➔",
    );
  }
}

/* ---------- 7. Nút liên kết nổi ---------- */
function addFloatingWidgets() {
  const links = [
    ["https://www.facebook.com/gxhoagiangxdpherodoancongquy", "Fanpage Giáo Xứ", "img/fanbage_icon.webp", "Facebook"],
    ["https://www.youtube.com/@giaoxuhoagiang1997", "YouTube Giáo Xứ", "img/youtube_icon.webp", "YouTube"],
    ["https://www.tiktok.com/@gxhoagiang", "TikTok Truyền Thông", "img/tiktok_icon.webp", "TikTok"],
  ];
  const wrap = document.createElement("div");
  wrap.className = "floating-widgets";
  wrap.innerHTML = links
    .map(
      ([href, tip, icon, alt]) =>
        `<a href="${href}" target="_blank" rel="noopener" class="float-btn" data-tooltip="${tip}" aria-label="${tip}"><img src="${icon}" alt="${alt}"></a>`,
    )
    .join("");
  document.body.appendChild(wrap);
}

/* ---------- 8. Canonical ---------- */
/** Chỉ thêm khi trang chưa có; dùng URL sạch (không ?query, không #hash). */
function ensureCanonical() {
  if (document.querySelector('link[rel="canonical"]')) return;
  const link = document.createElement("link");
  link.rel = "canonical";
  const path = window.location.pathname.replace(/index\.html$/, "");
  link.href = window.location.origin + path;
  document.head.appendChild(link);
}
