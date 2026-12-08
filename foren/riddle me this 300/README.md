# Riddle Me This

**Category:** Forensics  
**Points:** 300  
**Author:** cortex

## Description

The Riddler locked Gotham's power grid shutdown codes inside a raw storage dump. No headers, high entropy, zero file system visible. Solve his riddle, construct the keyphrase, and mount the volume before Gotham goes dark.

## Files

Given to players:

- `handout.zip (gotham_grid_override.raw + riddle_me_this.jpg)`

Author files (not given to players):

- `flag.txt`

## Tools

exiftool, VeraCrypt

## Solution

1. `gotham_grid_override.raw` (10 MB) has no signature and looks random → "no headers, high entropy" and
   "mount the volume" point to a **VeraCrypt** container.
2. The keyphrase is in the image metadata:
   ```bash
   exiftool riddle_me_this.jpg
   # Image Description: You looked beyond the surface, but can your fragile mind piece together the key?
   #                    Passphrase: A_BOOK_OF_ARKHAM_ASYLUM_BLOCK_C
   ```
3. Mount it with VeraCrypt (AES, SHA-512, default PIM):
   ```bash
   mkdir /tmp/gotham
   sudo veracrypt --text --password='A_BOOK_OF_ARKHAM_ASYLUM_BLOCK_C' --pim=0 \
        --keyfiles='' --protect-hidden=no gotham_grid_override.raw /tmp/gotham
   cat /tmp/gotham/flag.txt
   ```
   (Or the VeraCrypt GUI: *Select File* → *Mount* → enter the passphrase.)
4. The FAT16 volume contains `flag.txt`.

## Flag

```
cr4ckout{r1ddl3_m3_th1s_wh4t_sh1n3s_1n_th3_n1ght_sky_y3t_c4sts_th3_d4rk3st_sh4d0w}
```
