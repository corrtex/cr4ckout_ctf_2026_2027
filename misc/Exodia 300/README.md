# Exodia

**Category:** Misc  
**Points:** 300  
**Author:** cortex

## Description

Thieves robbed the late Keeper's vault, leaving behind two seemingly worthless cards: Pot of Greed and Graceful Charity.

One surviving journal entry reads:

> "Drew the last piece tonight. I still scream it at an empty room, 'exodia_obliterate!!!' The Forbidden One is whole again."

Draw the cards, recover the five pieces, and assemble the Forbidden One.

## Files

Given to players:

- `handout/pot_of_greed.jpg`
- `handout/graceful_charity.jpg`

Author files (not given to players):

- `lsb_steg.py`
- `corrupt_write.py`
- `flag.txt`

## Tools

binwalk, zsteg, hexedit, base64, steghide, sleuthkit / foremost

## Solution

**Draw the cards.** Each card has a zip appended after the JPEG data (`binwalk`):

```bash
binwalk -e pot_of_greed.jpg        # right_arm.jpg, right_leg.txt
binwalk -e graceful_charity.jpg    # left_arm.jpg, left_legg.jpg, head.img
```

**The five pieces** (in flag order):

| Piece | Technique | How | Fragment |
|-------|-----------|-----|----------|
| Right arm `right_arm.jpg` | It's really a PNG, LSB in R,G,B ending with `<<<END>>>` | `zsteg right_arm.jpg` or a LSB script | `cr4ckout{3` |
| Left arm `left_arm.jpg` | First 4 bytes zeroed | Restore `FF D8 FF E0`, open the image | `x0d14_` |
| Right leg `right_leg.txt` | Base64 of a JPEG | `base64 -d right_leg.txt > leg.jpg`, open it | `th3_f0rb` |
| Left leg `left_legg.jpg` | steghide, the journal phrase is the passphrase | `steghide extract -sf left_legg.jpg -p 'exodia_obliterate!!!'` | `1dd3n_` |
| Head `head.img` | FAT16 image with a deleted `HEAD.JPG` (and `NOTES.TXT`: *"Trust the heart of cards"*) | `fls`/`icat`, Autopsy, `photorec` or `foremost head.img` | `0n3_h4s_b33n_r3l3as3d}` |

**Assemble the Forbidden One:** `cr4ckout{3` + `x0d14_` + `th3_f0rb` + `1dd3n_` + `0n3_h4s_b33n_r3l3as3d}`

## Flag

```
cr4ckout{3x0d14_th3_f0rb1dd3n_0n3_h4s_b33n_r3l3as3d}
```
