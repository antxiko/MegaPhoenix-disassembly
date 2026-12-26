# Under the hood

## Rebuilding the tape

The tape is not distributed. With yours in the root as `megaphoenix.tsx` (33,761 bytes, sha1 `569d50e0a19243cabf5332da78d8317dd35a937d`):

    make              # trace, listings, the tape rebuilt byte for byte and checks
    make test         # the listing's tests
    make test_juego   # the game's tests (they need gcc and an MSX BIOS)
    make imagenes     # the pictures (needs PIL)
    make gif          # the scenes
    make sonidos      # the MP3s (needs lameenc)
    make coteja       # what is drawn against what is run
    make web          # the pages, with Jekyll

`make verify` reassembles the three listings, rebuilds the tape from them and compares it whole with the original.

## The numbers

| | |
|---|---|
| bytes in the three listings | 33,086 |
| of them, code | 12,733 |
| and data, named | 20,353 |
| unidentified bytes | 0 |
| instructions | 6,300 |
| commented instructions | 2,680 (42.5%) |
| routines and labels | 611 |

It has not been tried on a real MSX.

## The listings

| | What it is |
|---|---|
| `ranuras.asm` | finds where the RAM is |
| `traslado.asm` | puts the game in its place |
| `juego.asm` | the game |

| In `juego.asm` | |
|---|---|
| `vuelca_cambios` (0x4F2A) | sending what changes to the screen |
| `vuelca_lienzo` (0x4FDB) | sending the whole canvas |
| `menu_bucle` (0x54AB) | the menu |
| `juega_pajaros` (0x5828) | a wave of birds |
| `juega_aguilas` (0x5885) | one of eagles |
| `juega_megaphoenix` (0x58E6) | the MegaPhoenix |
| `juega_nave` (0x5936) | the mothership |
| `pon_dificultad` (0x5A2F) | the difficulty, inside the code |
| `suma_puntos` (0x5B37) | adding points, and the rain of lives |
| `pinta` (0x5B98) | painting a drawing |
| `mueve_escudo` (0x69EE) | the shield |
| `lee_mandos` (0x6B34) | the controls |
| `mueve_pajaros` (0x6E85) | moving the birds |
| `destruye_aguila` (0x71FB) | destroying an eagle |
| `mueve_aguilas` (0x7414) | moving the eagles |
| `aguila_se_cierra` (0x759C) | the eagle closes into an egg |
| `gira_casco` (0x7A27) | turning the hull |
| `tiros_contra_nave` (0x89D7) | the shots against the mothership |
| `suena` (0x933D) | the sound |

## How it is made

- **The game fills the 32 KB from 0x4000 to 0xBFFF**, half of them on top of the BASIC ROM. Since BASIC is still reading the tape, it comes in two halves, and a 61-byte program switches the slots and places each one.
- **There are no sprites.** Everything is painted on a 6 KB canvas at 0xC000 and sent to the screen. On each turn only the touched rectangles travel, the previous ones and the current ones.
- **The difficulty is written into the code.** When a wave starts, a table of eleven rows (0x667E) puts that level's number into eleven instructions.
- **The background is converted at start-up**: 768 block numbers become the addresses of their drawings, in the same place, starting from the end so as not to overwrite itself.
- **It moves every three interrupts**, about 16 turns per second.
- **It asks the BIOS for the video chip's ports** and writes them into 39 instructions, instead of taking them for granted. But the code that sends each turn's changes (0x4F97 to 0x4FC4) has them fixed.
- **House code**: the first 160 bytes of the tape, the ones that look for the RAM, are the same as in *Buggy Ranger*.
