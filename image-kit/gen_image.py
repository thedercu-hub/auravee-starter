#!/usr/bin/env python3
"""สร้างรูปด้วย OpenRouter (โมเดล gpt-image) — สำหรับ Mac / Linux
วิธีใช้:
  python3 image-kit/gen_image.py "คำสั่งภาษาอังกฤษ" images/web/my-hero.png --size 1824x1024
ตัวเลือก:
  --size     ขนาด กว้างxสูง (ต้องหาร 16 ลงตัว) ค่าเริ่มต้น 1536x1536
  --quality  low | medium | high  (ค่าเริ่มต้น high)
  --no-ref   ไม่ส่งรูปต้นแบบขวด (ใช้กับรูปที่ไม่มีสินค้า เช่น ภาพเนื้อครีม)
key อ่านจากไฟล์ .env บรรทัด OPENROUTER_API_KEY=...
"""
import argparse, base64, json, os, sys, time, urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
KIT = os.path.join(ROOT, "image-kit")

def read_key():
    path = os.path.join(ROOT, ".env")
    if os.path.exists(path):
        for line in open(path, encoding="utf-8"):
            if line.strip().startswith("OPENROUTER_API_KEY="):
                return line.split("=", 1)[1].strip().strip('"')
    return os.environ.get("OPENROUTER_API_KEY")

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("prompt"); ap.add_argument("out")
    ap.add_argument("--size", default="1536x1536")
    ap.add_argument("--quality", default="high")
    ap.add_argument("--no-ref", action="store_true")
    a = ap.parse_args()
    key = read_key()
    if not key:
        sys.exit("ไม่พบ OPENROUTER_API_KEY ในไฟล์ .env")
    style = open(os.path.join(KIT, "style.txt"), encoding="utf-8").read()
    body = {"model": "openai/gpt-image-2.6-sunburst", "prompt": style + "\n" + a.prompt,
            "size": a.size, "quality": a.quality, "n": 1}
    if not a.no_ref:
        ref = os.path.join(ROOT, "images", "web", "lineup.webp")
        body["images"] = ["data:image/webp;base64," + base64.b64encode(open(ref, "rb").read()).decode()]
    req = urllib.request.Request("https://openrouter.ai/api/v1/images", data=json.dumps(body).encode(),
                                 headers={"Authorization": "Bearer " + key, "Content-Type": "application/json"})
    t = time.time()
    try:
        r = json.load(urllib.request.urlopen(req, timeout=300))
    except urllib.error.HTTPError as e:
        sys.exit(f"สร้างรูปไม่สำเร็จ ({e.code}): {e.read().decode()[:300]}")
    d = r["data"][0]
    data = base64.b64decode(d["b64_json"]) if d.get("b64_json") else urllib.request.urlopen(d["url"]).read()
    os.makedirs(os.path.dirname(os.path.abspath(a.out)), exist_ok=True)
    open(a.out, "wb").write(data)
    cost = (r.get("usage") or {}).get("cost")
    print(f"บันทึกรูปที่ {a.out} ใช้เวลา {time.time()-t:.0f} วินาที" + (f" ค่าใช้จ่าย {cost:.3f} ดอลลาร์" if cost else ""))

if __name__ == "__main__":
    main()
