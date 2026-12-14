// ============================================================
// Dercu Starter Kit — site.js
// อ่านข้อมูลจาก data/brand.js แล้ววาดเนื้อหาของแต่ละหน้า
// หน้าไหนมีส่วนไหน ดูจาก id ในหน้านั้น (ไม่มี id ก็ข้ามไป)
// ============================================================
{
  const B = window.BRAND, P = window.PRODUCTS;
  const $ = (s) => document.querySelector(s);
  const esc = (v) => String(v ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
  const baht = (n) => "฿" + Number(n).toLocaleString("th-TH");
  const img = (p) => `images/products/${p.sku}.webp`;   // รูปพื้นเทา
  const shot = (p) => `images/styled/${p.sku}.webp`;    // รูปจัดองค์ประกอบ
  const url = (p) => `product.html#${p.sku}`;           // ลิงก์หน้าสินค้า
  const bySku = Object.fromEntries(P.map((p) => [p.sku, p]));
  const label = (p) => (p.no ? `Nº ${p.no}` : "Set");
  const catName = (id) => (B.categories.find((c) => c.id === id) || {}).label || "";

  // ลิงก์ร้านค้า: ใส่ data-shop="shopee" หรือ "tiktok" ที่ลิงก์ไหนก็ได้
  document.querySelectorAll("[data-shop]").forEach((a) => (a.href = B.shops[a.dataset.shop]));

  // การ์ดสินค้า (full = มีคำอธิบายและป้าย)
  const card = (p, cls = "", full = false) => `
    <article class="card ${cls}">
      <a class="ph" href="${url(p)}" aria-label="ดูสินค้า ${esc(p.name)}">
        ${full && p.badge ? `<span class="badge">${esc(p.badge)}</span>` : ""}
        <img src="${shot(p)}" alt="${esc(p.name)} ${esc(p.size)}" loading="lazy">
      </a>
      <div class="row"><span class="nm">${esc(p.name)}</span><span class="pr">${baht(p.price)}</span></div>
      ${full ? `<p class="ds">${esc(p.desc)}</p>` : ""}
      <div><a class="shopnow" href="${url(p)}">Shop Now</a></div>
    </article>`;

}
