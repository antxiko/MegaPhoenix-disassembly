# Secrets and bugs

## At 650,000 points it rains lives

![a life per bird](imagenes/lluvia_de_vidas.gif)

*The score has been set to 649,700 by hand.*

There is a life every 50,000 points. The game keeps the score divided by ten, in a number that cannot go past 65,535, and when it gives a life it adds 5,000 to the next target. After the one at 650,000 the target would be 70,000: it does not fit, wraps round and ends up at 4,464. **From then on, every time you score you get a life**, up to nine (`suma_puntos`, 0x5B37).

At 655,360 the score itself wraps too, and you are back to zero.

## Rubbish on an MSX1 screen

There is a dump of this tape going round marked as **faulty**, with this note inside: "too fast access to VRAM on MSX1. Graphical corruption". **It is not a fault of that dump**: the program is byte for byte the same in both, and it is the game that does it.

With the picture on, the MSX1's video chip needs about 29 cycles between one piece of data and the next. Measured:

| | Cycles |
|---|---|
| What changes on every turn (0x4F9E) | 33 |
| The whole screen, for the messages (0x5279) | 25 on three lines out of eight |
| Letters and digits (0x62A9) | 25 |
| Their colour (0x62D7) | 22 |

Those that come too close together can be lost. It affects the messages and the score line, not the birds or the ship. Our emulator measures the cycles but loses no data, so **the pictures here come out clean**; we have not tried it on a real MSX.

## What was left on the tape

- **A loading screen that never arrives.** The first file is called `screen` and holds the start of a program to show a screen in Spectrum format, with its colour table. It is cut short: neither the rest of the program nor the screen are on the tape (`ensena_pantalla`, 0x90A0, in `ranuras.asm`).
- **Bits of an earlier version of the game**, in the free areas of memory (0xB538 and 0xB640).
- **Two routines nobody calls**: reading video memory (0x4DD5) and placing the ship without the free shield (0x8695).

## What there is not

- **No codes and no hidden messages.** The whole tape has been searched for unused text, encrypted text and key combinations.
- **No ending.** Twelve levels in a row, played by a program of ours, without the game getting stuck.
