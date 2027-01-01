# Under the hood

| | |
|---|---|
| Bytes explained | 16,384, 100% |
| Code | 5,108 bytes |
| Data | 11,276 bytes |
| Instructions | 2,431 |
| Commented | 974, 40.1% |
| Routines and labels | 264 |
| sha1 of the dump | `f72681f09b52d530ec905e8df21c4a15e30201ab` |

The listing reassembles into **the same cartridge, byte for byte**. Of the comments, 128 are written by hand, besides the names of the routines; the rest say which variable, which data or which routine each thing is. The listing is in Spanish.

## The street is the drawing

There is no map of walls. `mira_alrededor` (0x870A) looks at which character the car has on each side: if it is tarmac, you go through; if it is the mouth of a bridge, you go underneath. The car and the three pursuers all use it.

## The figures

![the figures](imagenes/figuras.png)

*The car, and the three pursuers, each with its own drawing.*

## What is left over

- When loading the characters it copies 256 and there are only 186. The other 70 are **colours taken for drawings**. They are never seen.
- The sound engine knows how to put the music away, silence it and later pick it up where it was. Nobody asks it to.

## What has been checked

- A whole game by a program of ours, with the keys: it cleared two rounds and ended in the third, with 55,790 points. It rehearses every move on a copy of the machine, which a player cannot do. Of the fourth and fifth rounds we know the map and the code, but we have not played them.
- That you can't be caught under a bridge, and the petrol sums: running.
- Nothing was written into memory for the pictures.
- We have not played with a joystick.
- It has not been tried on a real MSX.
