# AURAVÉE Starter — Dercu Vibe Code Workshop

ข้อมูลและรูปของแบรนด์สกินแคร์ AURAVÉE Laboratoire สำหรับฝึกสร้างเว็บแบรนด์ด้วย Claude Code
AURAVÉE เป็นแบรนด์สมมติ ชื่อ สินค้า ราคา และรูปทั้งหมดเป็นข้อมูลตัวอย่างที่สร้างขึ้นสำหรับเวิร์กช็อป

## ในนี้มีอะไร
```
├── GUIDE.md          ← เริ่มอ่านที่นี่: 5 ขั้นตอนของภาค 1
├── CLAUDE.md         กติกาที่ Claude Code อ่านเองอัตโนมัติ
├── brand-brief.md    ตัวตนแบรนด์ ลูกค้า หน้าตา น้ำเสียง
├── data/brand.js     ข้อมูลแบรนด์และสินค้า 18 รายการ
├── images/
│   ├── products/     รูปสินค้าพื้นเทา 18 รูป (ชื่อไฟล์ = รหัสสินค้า)
│   ├── styled/       รูปสินค้าแบบจัดองค์ประกอบ 18 รูป
│   └── web/          รูปแคมเปญ 11 รูป
├── references/       วางรูปแบบอ้างอิงจาก Pinterest ที่นี่ (backup/ = แบบสำรอง)
├── image-kit/        เครื่องมือสร้างรูปด้วย ChatGPT และ OpenRouter (ผู้สอนสาธิตในห้อง)
└── .env.example      ต้นแบบไฟล์เก็บ API key
```

ยังไม่มี `index.html` เพราะคุณจะเป็นคนสร้างเอง

## เตรียมก่อนเรียน
- ติดตั้งแอป Claude Desktop และล็อกอินด้วยแพ็กเกจ Pro ขึ้นไป (แท็บ Code ต้องใช้แพ็กเกจแบบเสียเงิน)
- ติดตั้ง Git (Windows: Git for Windows / Mac: พิมพ์ `git --version` ใน Terminal แล้วกดติดตั้งตามที่ขึ้น)
- สมัครบัญชี GitHub และบัญชี Vercel (สมัคร Vercel ด้วยบัญชี GitHub ได้เลย)
- บัญชี Pinterest (ใช้ค้นหาแบบ)

## เริ่มต้นใน Claude Desktop
1. กด **Use this template** → **Create a new repository** (ไม่ต้องติ๊ก Include all branches)
2. สร้างโฟลเดอร์ว่าง เช่น `Documents/workshop`
3. เปิด Claude Desktop → แท็บ **Code** → ตัวเลือกแรกใต้ช่องพิมพ์เลือก **Local** → **Open folder…** เลือกโฟลเดอร์ `workshop`
4. พิมพ์ `clone https://github.com/ชื่อบัญชี/ชื่อrepo มาไว้ในโฟลเดอร์นี้`
5. เริ่ม session ใหม่ แล้ว **Open folder…** เลือกโฟลเดอร์ repo ที่ clone มา
6. เปิด `GUIDE.md` แล้วเริ่มขั้นที่ 1

ใช้ Terminal แทนได้: `git clone …` → `cd ชื่อrepo` → `claude`

## ตัวอย่างผลงาน
[auravee-example](https://github.com/thedercu-hub/auravee-example) คือเว็บ 5 หน้าที่สร้างจากข้อมูลชุดนี้ ใช้ดูเป็นแรงบันดาลใจได้ เปิดดูเว็บจริงได้ที่ https://auravee-example.vercel.app/

## ขึ้นเว็บจริง
เว็บที่ทำเป็น HTML/CSS/JS ล้วน ขึ้นได้ทันทีโดยไม่ต้อง build
- **Vercel:** Add New → Project → เลือก repo → Deploy
- **Netlify Drop:** ลากโฟลเดอร์ไปวางที่ app.netlify.com/drop
- **โฮสต์ทั่วไป (cPanel):** อัปโหลดทั้งโฟลเดอร์ขึ้น public_html
