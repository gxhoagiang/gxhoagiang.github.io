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

/** Trang bài viết (có dòng "Đăng ngày"): menu/tab coi như đang ở mục Tin tức. */
function isArticlePage() {
  const meta = document.querySelector("main .article-header .article-meta");
  return Boolean(meta && /Đăng ngày/.test(meta.textContent));
}

document.addEventListener("DOMContentLoaded", function () {
  prepareMain();
  loadComponent("header-placeholder", SITE_BASE + "components/header.html", initHeader);
  loadComponent("footer-placeholder", SITE_BASE + "components/footer.html");
  buildTabbar();
  ensureImageModal();
  renderPostGalleries();
  linkCardImages();
  initNewsFilter();
  loadDynamicNews();
  initArticleExtras();
  addFloatingWidgets();
  ensureCanonical();
});

/** Liên kết "Bỏ qua đến nội dung" + mốc #main cho bàn phím và trình đọc màn hình. */
function prepareMain() {
  const main = document.querySelector("main");
  if (main && !main.id) main.id = "main";
  if (main) main.setAttribute("tabindex", "-1");
  if (!document.querySelector(".skip-link")) {
    document.body.insertAdjacentHTML("afterbegin", '<a class="skip-link" href="#main">Bỏ qua đến nội dung</a>');
  }
}

const TAB_ICONS = {
  home: '<path d="M3 11.5 12 4l9 7.5V20a1 1 0 0 1-1 1h-5v-6H9v6H4a1 1 0 0 1-1-1z"/>',
  calendar: '<rect x="3" y="4" width="18" height="17" rx="3"/><path d="M8 2v4M16 2v4M3 10h18"/>',
  news: '<path d="M4 5h13a3 3 0 0 1 3 3v11H7a3 3 0 0 1-3-3z"/><path d="M8 9h8M8 13h8"/>',
  photos: '<rect x="3" y="4" width="18" height="16" rx="3"/><circle cx="9" cy="10" r="2"/><path d="m21 16-5-5-8 8"/>',
  people: '<circle cx="9" cy="8" r="3.5"/><path d="M2.5 20a6.5 6.5 0 0 1 13 0M17 5a3.5 3.5 0 0 1 0 7M21.5 20a6.5 6.5 0 0 0-4-6"/>',
};

/** Thanh tab cố định phía dưới (chỉ hiện trên điện thoại, xem css/src/layout/header.css). */
function buildTabbar() {
  if (document.querySelector(".tabbar")) return;
  const current = isArticlePage() ? "tin-tuc.html" : currentPageName();
  const items = [
    ["index.html", "/", "Trang chủ", "home"],
    ["lich-cong-giao.html", "/lich-cong-giao.html", "Lịch lễ", "calendar"],
    ["tin-tuc.html", "/tin-tuc.html", "Tin tức", "news"],
    ["thu-vien.html", "/thu-vien.html", "Thư viện", "photos"],
    ["to-chuc.html", "/to-chuc.html", "Tổ chức", "people"],
  ];
  const nav = document.createElement("nav");
  nav.className = "tabbar";
  nav.setAttribute("aria-label", "Điều hướng nhanh");
  nav.innerHTML = items
    .map(([page, href, label, icon]) =>
      `<a href="${href}"${page === current ? ' aria-current="page"' : ""}><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">${TAB_ICONS[icon]}</svg><span>${label}</span></a>`)
    .join("");
  document.body.appendChild(nav);
}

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
  const page = isArticlePage() ? "tin-tuc.html" : currentPageName();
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
  button.addEventListener("click", () => setOpen(!nav.classList.contains("show")));
  nav.addEventListener("click", (e) => {
    if (e.target.closest("a")) setOpen(false);
  });
  // Bấm ra ngoài menu hoặc nhấn Esc thì đóng
  document.addEventListener("click", (e) => {
    if (nav.classList.contains("show") && !nav.contains(e.target) && !button.contains(e.target)) setOpen(false);
  });
  document.addEventListener("keydown", (e) => {
    if (e.key === "Escape" && nav.classList.contains("show")) {
      setOpen(false);
      button.focus();
    }
  });
}

/* ---------- 2. Xem ảnh toàn màn hình (kiểu dáng: css/src/components/modal.css) ---------- */
let modalGroup = [];
let modalIndex = 0;
let lastFocusedBeforeModal = null;

function ensureImageModal() {
  if (document.getElementById("image-modal")) return;
  document.body.insertAdjacentHTML(
    "beforeend",
    `
    <div id="image-modal" class="modal" role="dialog" aria-modal="true" aria-label="Xem ảnh phóng to">
      <button type="button" class="modal-close" aria-label="Đóng">&times;</button>
      <span class="modal-counter" id="modal-counter" aria-live="polite"></span>
      <button type="button" class="modal-nav modal-prev" aria-label="Ảnh trước">&#8249;</button>
      <img id="modal-img" src="" alt="Ảnh phóng to" draggable="false" />
      <button type="button" class="modal-nav modal-next" aria-label="Ảnh sau">&#8250;</button>
      <a id="modal-download" class="modal-download" href="" download>
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path><polyline points="7 10 12 15 17 10"></polyline><line x1="12" y1="15" x2="12" y2="3"></line></svg>
        Tải về
      </a>
    </div>`,
  );
  const modal = document.getElementById("image-modal");
  modal.addEventListener("click", (e) => {
    if (e.target === modal || e.target.closest(".modal-close")) closeModal();
    else if (e.target.closest(".modal-prev")) stepModal(-1);
    else if (e.target.closest(".modal-next")) stepModal(1);
  });
  // Vuốt ngang để chuyển ảnh (điện thoại)
  let sx = 0, sy = 0;
  modal.addEventListener("touchstart", (e) => { sx = e.touches[0].clientX; sy = e.touches[0].clientY; }, { passive: true });
  modal.addEventListener("touchend", (e) => {
    const dx = e.changedTouches[0].clientX - sx, dy = e.changedTouches[0].clientY - sy;
    if (Math.abs(dx) > 50 && Math.abs(dx) > Math.abs(dy) * 1.5) stepModal(dx < 0 ? 1 : -1);
  }, { passive: true });
}

function showModalAt(i) {
  const item = modalGroup[i];
  if (!item) return;
  document.getElementById("modal-img").src = item.full;
  const dl = document.getElementById("modal-download");
  dl.href = item.full;
  dl.setAttribute("download", item.name || "GX-HoaGiang-Image.jpg");
  const many = modalGroup.length > 1;
  document.getElementById("modal-counter").textContent = many ? `${i + 1} / ${modalGroup.length}` : "";
  document.querySelectorAll("#image-modal .modal-nav").forEach((b) => (b.hidden = !many));
  if (many) new Image().src = modalGroup[(i + 1) % modalGroup.length].full;   // nạp trước ảnh kế tiếp
}

function stepModal(d) {
  if (modalGroup.length < 2) return;
  modalIndex = (modalIndex + d + modalGroup.length) % modalGroup.length;
  showModalAt(modalIndex);
}

/** Mở xem ảnh. group = [{full, name}] để vuốt qua lại giữa các ảnh cùng bộ. */
function openModal(imgSrc, downloadName, group, index) {
  ensureImageModal();
  const modal = document.getElementById("image-modal");
  lastFocusedBeforeModal = document.activeElement;
  modalGroup = group && group.length ? group : [{ full: imgSrc, name: downloadName }];
  modalIndex = typeof index === "number" ? index : 0;
  showModalAt(modalIndex);
  modal.classList.add("is-open");
  document.documentElement.style.overflow = "hidden";    // khóa cuộn trang phía sau
  const closeBtn = modal.querySelector(".modal-close");
  if (closeBtn) closeBtn.focus();
}

function closeModal() {
  const modal = document.getElementById("image-modal");
  if (!modal) return;
  modal.classList.remove("is-open");
  document.documentElement.style.overflow = "";
  if (lastFocusedBeforeModal && lastFocusedBeforeModal.focus) lastFocusedBeforeModal.focus();
}

document.addEventListener("keydown", (e) => {
  const modal = document.getElementById("image-modal");
  if (!modal || !modal.classList.contains("is-open")) return;
  if (e.key === "Escape") closeModal();
  else if (e.key === "ArrowLeft") stepModal(-1);
  else if (e.key === "ArrowRight") stepModal(1);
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
      html += `<img src="./thu_vien/thumb/${i}.jpg" data-full="./thu_vien/${i}.jpg" data-name="${name}" alt="Ảnh sự kiện Giáo Xứ Hòa Giang ${i}" width="640" height="480" loading="lazy" decoding="async" tabindex="0" role="button">`;
    }
    gallery.innerHTML = html;

    gallery.addEventListener("error", (e) => {
      const img = e.target;
      if (img.tagName === "IMG" && img.src !== new URL(img.dataset.full, location.href).href) img.src = img.dataset.full;
    }, true);
    const open = (img) => {
      const imgs = [...gallery.querySelectorAll("img[data-full]")];
      openModal(img.dataset.full, img.dataset.name, imgs.map((x) => ({ full: x.dataset.full, name: x.dataset.name })), imgs.indexOf(img));
    };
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
    const detailLink = card.querySelector(".card-title a, a.card-link, .article-header a") || card.querySelector("a[href]");
    if (img && detailLink && img.parentElement.tagName !== "A") {
      const wrapper = document.createElement("a");
      wrapper.className = "card-media";
      wrapper.href = detailLink.getAttribute("href");
      wrapper.tabIndex = -1;                 // liên kết tiêu đề đã là điểm dừng bàn phím; tránh trùng lặp
      wrapper.setAttribute("aria-hidden", "true");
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

  const PAGE_SIZE = 12;               // số bài hiển thị mỗi lượt khi chưa lọc/tìm
  let shown = PAGE_SIZE;
  const grid = document.querySelector(".news-grid");
  let moreWrap = null;
  if (grid) {
    moreWrap = document.createElement("div");
    moreWrap.className = "load-more-wrap";
    moreWrap.innerHTML = '<p class="load-more-count" aria-live="polite"></p><p class="news-status" hidden>Không tìm thấy bài viết phù hợp.</p><button type="button" class="load-more-btn" id="news-more">Xem thêm bài</button>';
    grid.after(moreWrap);
    moreWrap.querySelector("#news-more").addEventListener("click", () => {
      shown += PAGE_SIZE;
      window.filterAndSearch({ keepSuggestions: true });
    });
  }

  window.filterAndSearch = function (opts) {
    const rawKeyword = searchInput ? searchInput.value.trim() : "";
    const keyword = removeAccents(rawKeyword);
    const filtering = currentCategory !== "all" || keyword !== "";
    if (!(opts && opts.keepSuggestions) && !filtering) shown = Math.max(shown, PAGE_SIZE);
    let matchCount = 0;       // số gợi ý tìm kiếm
    let matchTotal = 0;       // tổng số bài khớp bộ lọc
    let visible = 0;
    let suggestionHTML = "";

    document.querySelectorAll(".card").forEach((card) => {
      const titleElem = card.querySelector(".card-title");
      const tagElem = card.querySelector(".tag");
      const linkElem = card.querySelector(".card-title a") || card.querySelector("a");

      const titleText = titleElem ? titleElem.textContent.trim() : "";
      const tagText = tagElem ? tagElem.textContent.trim() : "";
      const postUrl = linkElem ? linkElem.getAttribute("href") : "#";

      const cleanTitle = removeAccents(titleText);
      const cleanTag = normalizeCategory(tagText);

      const matchesCategory = currentCategory === "all" || cleanTag === currentCategory;
      const matchesSearch = keyword === "" || cleanTitle.includes(keyword) || cleanTag.includes(keyword);

      if (matchesCategory && matchesSearch) {
        matchTotal++;
        // Khi đang lọc/tìm: hiện tất cả kết quả; khi xem chung: phân trang "Xem thêm"
        if (!grid || filtering || matchTotal <= shown) {
          card.style.removeProperty("display");
          visible++;
        } else {
          card.style.setProperty("display", "none", "important");
        }
        if (searchInput && rawKeyword && matchCount < 5 && suggestionsBox) {
          matchCount++;
          suggestionHTML += `<a class="search-suggestion" href="${escapeHtml(safeUrl(postUrl))}"><span><b>${escapeHtml(titleText)}</b></span> <span class="search-suggestion-tag">${escapeHtml(tagText)}</span></a>`;
        }
      } else {
        card.style.setProperty("display", "none", "important");
      }
    });

    if (moreWrap) {
      const left = matchTotal - visible;
      const btn = moreWrap.querySelector("#news-more");
      btn.hidden = left <= 0;
      btn.textContent = left > 0 ? `Xem thêm ${Math.min(PAGE_SIZE, left)} bài` : "Xem thêm bài";
      moreWrap.querySelector(".load-more-count").textContent = matchTotal ? `Đang hiển thị ${visible} / ${matchTotal} bài` : "";
      moreWrap.querySelector(".news-status").hidden = matchTotal !== 0;
    }

    if (suggestionsBox) {
      const show = searchInput && rawKeyword && suggestionHTML !== "" && !(opts && opts.keepSuggestions);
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

  if (grid) window.filterAndSearch();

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
          img: p.thumb || p.cover, srcset: p.srcset || "", alt: p.cover_alt || p.title, title: p.title, link: p.url,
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
    linkText ? ` <a href="tin-tuc.html" class="view-all">${escapeHtml(linkText)}</a>` : ""
  }</p>`;
}

/** Thẻ tin dạng chuẩn (cùng markup với tin-tuc.html) cho trang chủ và "bài liên quan". */
function cardMarkup(c) {
  const link = escapeHtml(safeUrl(c.link));
  return `<article class="card">
    <a class="card-media" href="${link}" tabindex="-1" aria-hidden="true"><img src="${escapeHtml(safeUrl(c.img))}"${c.srcset ? ` srcset="${escapeHtml(c.srcset)}" sizes="(min-width: 64rem) 22rem, (min-width: 40rem) 45vw, 92vw"` : ""} alt="" class="card-img" width="640" height="400" loading="lazy" decoding="async"></a>
    <div class="card-body">
      <span class="tag">${escapeHtml(c.tag)}</span>
      <h3 class="card-title"><a href="${link}">${escapeHtml(c.title)}</a></h3>
      <p class="card-desc">${escapeHtml(c.desc)}</p>
      <p class="card-date">${escapeHtml(c.date)}</p>
      <a href="${link}" class="card-link" aria-hidden="true" tabindex="-1">Xem chi tiết &rarr;</a>
    </div>
  </article>`;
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
    const heroLink = escapeHtml(safeUrl(hero.link));
    let html = `
      <div class="section-header">
        <h2>Tin Hot</h2>
        <a href="tin-tuc.html" class="view-all">Xem tất cả &rsaquo;</a>
      </div>
      <article class="hero-card">
        <a class="card-media" href="${heroLink}" tabindex="-1" aria-hidden="true">
          <img src="${escapeHtml(safeUrl(hero.img))}"${hero.srcset ? ` srcset="${escapeHtml(hero.srcset)}" sizes="(min-width: 64rem) 36rem, 92vw"` : ""} alt="${escapeHtml(hero.alt || hero.title)}" class="hero-img" width="960" height="600" decoding="async" />
        </a>
        <div class="hero-body">
          <span class="tag">${escapeHtml(hero.tag)}</span>
          <h3 class="hero-title"><a href="${heroLink}">${escapeHtml(hero.title)}</a></h3>
          <p class="hero-desc">${escapeHtml(hero.desc)}</p>
          <p class="card-date">${escapeHtml(hero.date)}</p>
          <a href="${heroLink}" class="btn btn-primary" aria-hidden="true" tabindex="-1">Xem chi tiết</a>
        </div>
      </article>`;

    const grid = rest.slice(0, 3);
    if (grid.length > 0) {
      html += `
      <div class="section-header">
        <h2>Tin Tức &amp; Thông Báo Gần Đây</h2>
        <a href="tin-tuc.html" class="view-all">Xem tất cả &rsaquo;</a>
      </div>
      <div class="grid-3">${grid.map(cardMarkup).join("")}</div>`;
    }

    container.innerHTML = html;
    if (typeof window.filterAndSearch === "function") window.filterAndSearch();
  } catch (error) {
    console.error("Lỗi tải tin tức:", error);
    renderNewsStatus(container, "Không tải được tin tức lúc này.", "Mở trang Tin Tức ➔");
  }
}

/* ---------- 6b. Cuối bài viết: chia sẻ + bài liên quan ---------- */
async function initArticleExtras() {
  const article = document.querySelector("main article.article-card");
  if (!article || !isArticlePage() || document.querySelector(".share")) return;
  const main = article.closest("main");
  const title = (document.querySelector("h1") || document.title).textContent || document.title;
  const canonical = document.querySelector('link[rel="canonical"]');
  const url = canonical ? canonical.href : location.href.split("#")[0];

  const share = document.createElement("section");
  share.className = "share";
  share.setAttribute("aria-label", "Chia sẻ bài viết");
  const enc = encodeURIComponent(url);
  share.innerHTML = `<p class="share-label">Chia sẻ bài viết này</p>
    ${navigator.share ? '<button type="button" class="btn btn-primary" data-share="native">Chia sẻ…</button>' : ""}
    <a class="btn btn-outline" target="_blank" rel="noopener" href="https://www.facebook.com/sharer/sharer.php?u=${enc}">Facebook</a>
    <button type="button" class="btn btn-outline" data-share="copy">Sao chép liên kết</button>`;
  main.appendChild(share);
  share.addEventListener("click", async (e) => {
    const b = e.target.closest("[data-share]");
    if (!b) return;
    if (b.dataset.share === "native") {
      try { await navigator.share({ title: title.trim(), url }); } catch { /* người dùng đóng hộp chia sẻ */ }
    } else {
      try { await navigator.clipboard.writeText(url); b.textContent = "Đã sao chép ✓"; }
      catch { window.prompt("Sao chép liên kết:", url); }
      setTimeout(() => (b.textContent = "Sao chép liên kết"), 2500);
    }
  });

  // Bài liên quan: cùng danh mục trước, rồi bài mới nhất
  try {
    const items = await fetchNewsItems();
    const here = currentPageName();
    const tag = (article.querySelector(".tag") || {}).textContent;
    const others = items.filter((i) => i.link.split("/").pop() !== here);
    const same = others.filter((i) => tag && i.tag.trim().toLowerCase() === tag.trim().toLowerCase());
    const pick = [...same, ...others.filter((i) => !same.includes(i))].slice(0, 3);
    if (!pick.length) return;
    const rel = document.createElement("section");
    rel.className = "related";
    rel.setAttribute("aria-labelledby", "related-title");
    rel.innerHTML = `<h2 id="related-title">Bài viết khác</h2><div class="news-grid">${pick.map(cardMarkup).join("")}</div>`;
    main.appendChild(rel);
  } catch { /* không có danh sách tin thì bỏ qua phần này */ }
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
