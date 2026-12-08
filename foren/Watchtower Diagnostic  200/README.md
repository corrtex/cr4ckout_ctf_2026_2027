# Watchtower Diagnostic

**Category:** Forensics  
**Points:** 200  
**Author:** cortex

## Description

During routine Watchtower security maintenance, Alfred captured raw input data from an unresponsive control deck during an active admin session. Analyze the packet stream to recover the entered commands before archiving the log.

## Files

Given to players:

- `usb.pcap`

Author files (not given to players):

- `task.py`
- `solver.py`
- `flag.txt`

## Tools

tshark, python

## Solution

The pcap is a **USB HID keyboard** capture (usbmon, linktype 220). Each 8-byte report is
`[modifier, 0, keycode, 0, 0, 0, 0, 0]`.

1. Extract the HID data:
   ```bash
   tshark -r usb.pcap -T fields -e usb.capdata
   ```
2. Skip the key-release reports (keycode `00`).
3. Map each keycode with the HID usage table (`0x04`=a ... `0x1d`=z, `0x1e`-`0x27`=1..0, `0x2d`=`-`, `0x2f`=`[`, `0x30`=`]`).
4. If the modifier is `0x02`/`0x20` (Shift), use uppercase / `_` / `{` / `}`.

`solver.py` does it all. Run it next to `usb.pcap`.

## Flag

```
cr4ckout{w4tcht0w3r_d14gn0st1c_p4ss3d_succ3ssfully}
```
