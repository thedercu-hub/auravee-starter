# AURAVÉE Starter Kit — Dercu Vibe Code Workshop

ชุดเริ่มต้นสำหรับสร้างเว็บแบรนด์สกินแคร์ 5 หน้า (Home, Shop, หน้าสินค้า, About, Contact) ด้วย Claude Code
AURAVÉE เป็นแบรนด์สมมติ ชื่อ สินค้า ราคา และรูปทั้งหมดเป็นข้อมูลตัวอย่างที่สร้างขึ้นสำหรับเวิร์กช็อป

## เริ่มต้น
1. กด **Use this template** → **Create a new repository** (ติ๊ก **Include all branches**)
2. Clone repo ของคุณ แล้วเปิดโฟลเดอร์ใน Claude Code
3. เปิด `PROMPTS.md` ทำตามทีละบท
4. ดูผลงาน: ดับเบิลคลิก `index.html` (ไม่ต้องติดตั้งอะไร ไม่ต้อง build)

## Branch
| Branch | สถานะ |
|---|---|
| `main` | จุดเริ่มต้น: ชิ้นส่วน สี ฟอนต์ ข้อมูล และรูปพร้อม ทุกหน้ายังว่าง |
| `ch1-home` | เสร็จบท 1: หน้า Home |
| `ch2-shop` | เสร็จบท 2: หน้า Shop และหน้าสินค้า |
| `final` | เสร็จทุกหน้า (เฉลย) |

## โครงสร้าง
```
├── CLAUDE.md          กติกาที่ Claude Code ต้องทำตาม
├── PROMPTS.md         Prompt ทุกบท
├── index.html  shop.html  product.html  about.html  contact.html
├── css/
│   ├── tokens.css     สี ฟอนต์ ระยะ ธีม 7 แบบ (แก้ที่นี่ที่เดียวเปลี่ยนทั้งเว็บ)
│   ├── components.css เมนู ปุ่ม แท็บ การ์ดสินค้า
│   └── pages.css      สไตล์ของแต่ละส่วนในแต่ละหน้า
├── js/
│   ├── layout.js      เมนูและท้ายเว็บที่ใช้ร่วมกันทุกหน้า
│   └── site.js        อ่านข้อมูลแล้ววาดเนื้อหา
├── data/brand.js      ข้อมูลแบรนด์และสินค้า 18 รายการ
└── images/
    ├── products/      รูปสินค้าพื้นเทา (ชื่อไฟล์ = รหัสสินค้า)
    ├── styled/        รูปสินค้าแบบจัดองค์ประกอบ
    └── web/           รูปประกอบเว็บ
```

## ขึ้นเว็บจริง
เว็บนี้เป็น HTML/CSS/JS ล้วน ขึ้นได้ทันทีโดยไม่ต้อง build
- **Vercel:** Add New → Project → เลือก repo → Deploy
- **Netlify Drop:** ลากโฟลเดอร์ไปวางที่ app.netlify.com/drop
- **โฮสต์ทั่วไป (cPanel):** อัปโหลดทั้งโฟลเดอร์ขึ้น public_html

## ก่อนใช้กับแบรนด์จริง
- [ ] เปลี่ยนลิงก์ร้านใน `data/brand.js`
- [ ] เปลี่ยนข้อมูลติดต่อใน `contact.html`
- [ ] ลบบรรทัด "แบรนด์สมมติ" ใน `js/layout.js`
- [ ] ใส่ favicon และรูปแชร์ลิงก์ (OG image)
- [ ] ใส่ Meta Pixel / GA4
- [ ] เชื่อมฟอร์มติดต่อเข้าฐานข้อมูลจริง
- [ ] ตรวจข้อความโฆษณาเครื่องสำอางตามข้อกำหนด อย.
