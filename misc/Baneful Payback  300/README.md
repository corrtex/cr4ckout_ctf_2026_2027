# Baneful Payback

**Category:** Misc  
**Points:** 300  
**Author:** cortex

## Description

Bane left a 16:10 commemorative wallpaper for Batman... but something feels cut off. The truth lies at the bottom of the Pit.

## Files

Given to players:

- `baneful_payback.png`

Author files (not given to players):

- `task.py`
- `solver`
- `flag.txt`

## Tools

exiftool, zsteg, binwalk, hexedit / Python, 7z

## Solution

The image has several layers, two of them decoys:

- `exiftool`: `Description` = `cr4ckout{n0t_s0_f4st_d3t3ct1v3}` (**fake flag**) and
  `Comment` = *"Every image has a breaking point. This one already met Bane."*
- Green-channel LSB (`zsteg`): *"The venom flows after the end."* → data after `IEND`.
- `binwalk` / exiftool warning: an **AES-encrypted zip** (`flag.txt`) is appended after `IEND`.

Finding the zip password:

1. The image is 1920x**1080** (16:9), but the description says **16:10** → it should be 1920x**1200**.
   The IHDR height was cropped; the hidden 120-pixel strip is still in the image data.
2. Patch the height in IHDR to 1200 and fix the CRC:
   ```python
   import zlib
   d = bytearray(open('baneful_payback.png','rb').read())
   d[20:24] = (1200).to_bytes(4,'big')
   d[29:33] = zlib.crc32(d[12:29]).to_bytes(4,'big')
   open('fixed.png','wb').write(d)
   ```
3. The bottom of `fixed.png` reads: **`zip password: d4rkn3ss_b3tr4y3d_y0u`**.
4. Extract the appended zip (AES, so use 7z):
   ```bash
   binwalk -e baneful_payback.png      # or cut after IEND
   7z x -pd4rkn3ss_b3tr4y3d_y0u <zip>
   cat flag.txt
   ```

## Flag

```
cr4ckout{3v3ry_m4n_h4s_4_br34k1ng_p01nt_3v3n_th3_b4tm4n}
```
