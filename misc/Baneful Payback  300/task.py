from PIL import Image, ImageDraw, ImageFont
from PIL.PngImagePlugin import PngInfo
import subprocess, os
import zlib

W, H, STRIP = 1920, 1080, 120
PASSWORD = "d4rkn3ss_b3tr4y3d_y0u"
REAL_FLAG = "cr4ckout{3v3ry_m4n_h4s_4_br34k1ng_p01nt_3v3n_th3_b4tm4n}"
FAKE_FLAG = "cr4ckout{n0t_s0_f4st_d3t3ct1v3}"
LSB_MSG   = "The venom flows after the end."
COMMENT   = "Every image has a breaking point. This one already met Bane."

# 1. Full image = cover + hidden bottom strip with the password
cover = Image.open("cover.png").convert("RGB").resize((W, H))
img = Image.new("RGB", (W, H + STRIP), (12, 12, 14))
img.paste(cover, (0, 0))
try:
    font = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", 40)
except OSError:
    font = ImageFont.load_default(size=56)
ImageDraw.Draw(img).text((60, H + 30), f"zip password: {PASSWORD}", fill=(150, 20, 20), font=font)

# 2. Green-channel LSB message (row by row from the top, MSB-first, null-terminated)
bits = "".join(f"{b:08b}" for b in LSB_MSG.encode() + b"\x00")
px = img.load()
for i, bit in enumerate(bits):
    x, y = i % W, i // W
    r, g, b = px[x, y]
    px[x, y] = (r, (g & ~1) | int(bit), b)

# 3. Metadata: real hint + fake flag
meta = PngInfo()
meta.add_text("Comment", COMMENT)
meta.add_text("Description", FAKE_FLAG)
img.save("full.png", pnginfo=meta)

# 4. Crop: patch IHDR height 1200 -> 1080, keep the ORIGINAL CRC
data = bytearray(open("full.png", "rb").read())
assert data[12:16] == b"IHDR"
data[20:24] = H.to_bytes(4, "big")
data[29:33] = zlib.crc32(bytes(data[12:29])).to_bytes(4, "big")

# 5. AES zip with the real flag
with open("flag.txt", "w") as f:
    f.write(REAL_FLAG + "\n")
if os.path.exists("venom_payload.zip"):
    os.remove("venom_payload.zip")
subprocess.run(["7z", "a", "-tzip", "-mem=AES256", f"-p{PASSWORD}",
                "venom_payload.zip", "flag.txt"], check=True, stdout=subprocess.DEVNULL)

# 6. Append the zip after IEND
with open("baneful_payback.png", "wb") as f:
    f.write(data)
    f.write(open("venom_payload.zip", "rb").read())

print("[+] baneful_payback.png built")