# Devil May Cry

**Category:** Misc  
**Points:** 250  
**Author:** cortex

## Description

Dante could never have crossed the nine circles alone. Virgil was his guide every step of the way. Two pictures, one journey... maybe they should travel together once more.

## Files

Given to players:

- `dante.png`
- `virgil.png`

Author files (not given to players):

- `task.py`
- `solver.py`
- `mask.png`
- `flag.txt`

## Tools

Python (PIL, numpy) / StegSolve

## Solution

The two images look like ordinary pictures. "Travel together" = combine them: **XOR** the images.

`virgil.png`'s least significant bits were built as `LSB(dante) XOR mask`, where the mask is an image of the flag.
So XOR the two LSB planes and scale to black/white:

```python
from PIL import Image; import numpy as np
a = np.array(Image.open("dante.png")); b = np.array(Image.open("virgil.png"))
Image.fromarray((((a ^ b) & 1) * 255).astype(np.uint8)).save("out.png")
```

`out.png` shows the flag in white on black. (StegSolve → *Image Combiner* → XOR, then look at plane 0, also works.)

## Flag

```
cr4ckout{t4sk_s0_g00d_3v3n_4_d3v1l_m4y_cry}
```
