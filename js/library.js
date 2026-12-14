/* Thư viện ảnh (thu-vien.html): hiển thị mới nhất trước, nạp thêm theo từng đợt.
   Tổng số ảnh lấy từ thuộc tính data-total của #gallery-container.
   Modal xem ảnh dùng chung ở js/script.js (openModal). */
(function () {
  const PAGE_SIZE = 36;
  const container = document.getElementById("gallery-container");
  const loadMoreBtn = document.getElementById("load-more-btn");
  const countLabel = document.getElementById("gallery-count");
  if (!container || !loadMoreBtn) return;

  const total = parseInt(container.dataset.total, 10) || 0;
  let nextIndex = total;

  function renderNextBatch() {
    const stop = Math.max(nextIndex - PAGE_SIZE + 1, 1);
    let html = "";
    for (let i = nextIndex; i >= stop; i--) {
      const name = `GX-HoaGiang-${String(i).padStart(3, "0")}.jpg`;
      html += `<div class="gallery-card" data-full="./thu_vien/${i}.jpg" data-name="${name}" tabindex="0" role="button" aria-label="Xem ảnh ${i}">
        <img src="./thu_vien/thumb/${i}.jpg" data-full="./thu_vien/${i}.jpg" alt="Giáo Xứ Hòa Giang" loading="lazy" decoding="async">
      </div>`;
    }
    container.insertAdjacentHTML("beforeend", html);
    nextIndex = stop - 1;

    countLabel.textContent = `Đang hiển thị ${total - nextIndex} / ${total} ảnh`;
    if (nextIndex < 1) loadMoreBtn.style.display = "none";
  }

  // Chưa có ảnh nhỏ thì dùng ảnh gốc để lưới không bị vỡ.
  container.addEventListener(
    "error",
    (e) => {
      const img = e.target;
      if (img.tagName === "IMG" && img.dataset.full && !img.dataset.fallback) {
        img.dataset.fallback = "1";
        img.src = img.dataset.full;
      }
    },
    true,
  );

  const open = (card) => openModal(card.dataset.full, card.dataset.name);
  container.addEventListener("click", (e) => {
    const card = e.target.closest(".gallery-card");
    if (card) open(card);
  });
  container.addEventListener("keydown", (e) => {
    const card = e.target.closest(".gallery-card");
    if (card && (e.key === "Enter" || e.key === " ")) {
      e.preventDefault();
      open(card);
    }
  });

  loadMoreBtn.addEventListener("click", renderNextBatch);
  renderNextBatch();
})();
