# Image Kit — สร้างรูปเองให้แบรนด์ AURAVÉE

มี 2 ทางให้เลือก ทั้งสองทางใช้รูปต้นแบบขวด `images/web/lineup.webp` เป็นแบบ ขวดจึงออกมาหน้าตาเดียวกับรูปที่มีอยู่แล้ว

| | ChatGPT | OpenRouter API |
|---|---|---|
| ค่าใช้จ่าย | อยู่ในแพ็กเกจ ChatGPT ที่มีอยู่ | ประมาณ 0.08 ดอลลาร์ต่อรูปที่ความละเอียด high (ตอนทดสอบ quality low ใช้ 0.036 ดอลลาร์) |
| วิธีทำ | พิมพ์ในแชท ดาวน์โหลดรูปเอง | สั่ง Claude Code ให้สร้างและบันทึกรูปลงโฟลเดอร์ให้เลย |
| เหมาะกับ | ลองทีละรูป | ทำหลายรูป และให้ Claude ช่วยเช็กรูปก่อนใช้ |

## ทาง A: ChatGPT

1. เปิดแชทใหม่ใน ChatGPT แนบไฟล์ `images/web/lineup.webp`
2. วางข้อความในไฟล์ `style.txt` ทั้งหมด แล้วต่อท้ายด้วยสิ่งที่อยากได้ เช่น
   ```
   Wide 16:9. The Nº 01 Retinal Night Elixir dropper bottle standing on a wet black stone
   with soft morning mist, the left half empty for a headline. No other text.
   ```
3. เช็กตัวสะกดบนฉลาก ถ้าผิดให้พิมพ์ `Fix the label text to exactly: AURAVÉE`
4. ดาวน์โหลดแล้ววางใน `images/web/` ตั้งชื่อเป็นภาษาอังกฤษตัวเล็ก ไม่มีเว้นวรรค เช่น `my-hero.png`

## ทาง B: OpenRouter API (สั่งผ่าน Claude Code)

**ตั้งค่าครั้งเดียว**
1. ก๊อปไฟล์ `.env.example` เป็น `.env`
2. ใส่ key ที่ได้จากผู้สอนหลัง `OPENROUTER_API_KEY=`
3. ไฟล์ `.env` ไม่ถูกส่งขึ้น GitHub เพราะอยู่ใน `.gitignore` แล้ว

**สั่ง Claude Code แบบนี้**
```
ใช้ image-kit สร้างรูปใหม่ 1 รูป: ภาพแนวนอน 16:9 ขวด Nº 01 Retinal Night Elixir
วางบนหินสีดำเปียก มีหมอกบาง ๆ ฝั่งซ้ายว่างไว้ใส่หัวข้อ
บันทึกเป็น images/web/my-hero.png แล้วเปิดให้ฉันดู พร้อมเช็กว่าตัวสะกดบนฉลากถูกไหม
```

Claude จะแปลงคำสั่งเป็นภาษาอังกฤษและเรียกสคริปต์ให้เอง
- Mac: `python3 image-kit/gen_image.py "..." images/web/my-hero.png --size 1824x1024`
- Windows: `powershell -ExecutionPolicy Bypass -File image-kit\gen-image.ps1 -Prompt "..." -Out images\web\my-hero.png -Size 1824x1024`

**ขนาดที่ใช้บ่อย** (ต้องหาร 16 ลงตัว)
| ใช้ทำ | ขนาด |
|---|---|
| รูปสี่เหลี่ยมจัตุรัส (การ์ดสินค้า) | 1536x1536 |
| รูปแนวนอน (ภาพหลัก แบนเนอร์) | 1824x1024 |
| รูปแนวตั้ง | 1216x1824 |

**ตัวเลือกเพิ่มเติม**
- `--quality low` (Windows: `-Quality low`): ลองไอเดียแบบเร็วและถูก แล้วค่อยใช้ high กับรูปที่จะใช้จริง
- `--no-ref` (Windows: `-NoRef`): ใช้กับรูปที่ไม่มีขวดอยู่ในภาพ เช่น ภาพเนื้อครีม หรือภาพบรรยากาศ

## เคล็ดลับเขียนคำสั่งรูป
1. บอกสัดส่วนภาพก่อน เช่น Square 1:1 หรือ Wide 16:9
2. บอกสินค้าพร้อมชื่อบนฉลากให้ครบ เช่น `a 30 ml dropper bottle labeled "Nº 01 RETINAL NIGHT ELIXIR"`
3. บอกฉาก แสง และพื้นหลัง
4. ถ้าจะวางตัวหนังสือทับรูป ให้บอกว่าเว้นที่ว่างไว้ฝั่งไหน
5. ปิดท้ายด้วย `No other text.` เพื่อไม่ให้มีตัวหนังสือแปลก ๆ โผล่มาในภาพ
