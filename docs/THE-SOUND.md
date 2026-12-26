# The sound

One tune for three voices, by José A. Martín according to the credits, and eleven effects. The MP3s come from running the game and synthesising what it writes to the sound chip (`tools/sonidos.py`), at 50 Hz: they are not recorded from an MSX. The addresses are from `juego.asm`.

## The music

| | |
|---|---|
| Menu, and play if asked for (0x8A91) | <audio controls src="audio/musica.mp3"></audio> |

It lasts 50.6 seconds and starts over. It is 44 sections of eight rows, taken from 110 patterns of six bytes.

## The effects

| | |
|---|---|
| The wave begins (0x8F1F) | <audio controls src="audio/son_oleada.mp3"></audio> |
| The narrow shot (0x8DDB) | <audio controls src="audio/son_tiro_estrecho.mp3"></audio> |
| The wide shot (0x8D5E) | <audio controls src="audio/son_tiro_ancho.mp3"></audio> |
| Each step of the shield (0x8C50) | <audio controls src="audio/son_escudo.mp3"></audio> |
| A bird sets off to one side (0x8E2D) | <audio controls src="audio/son_ataque.mp3"></audio> |
| An egg or the bomb falls; also, every hundred points of the bonus (0x8E8E) | <audio controls src="audio/son_huevo.mp3"></audio> |
| An egg hatches; also, every key chosen (0x8ED1) | <audio controls src="audio/son_huevo_abre.mp3"></audio> |
| An eagle loses a wing (0x8EFA) | <audio controls src="audio/son_ala.mp3"></audio> |
| You hit the MegaPhoenix (0x8E0E) | <audio controls src="audio/son_megaphoenix_tocado.mp3"></audio> |
| Something blows up (0x8E69) | <audio controls src="audio/son_explosion.mp3"></audio> |
| The prize, and the extra life (0x8D2B) | <audio controls src="audio/son_premio.mp3"></audio> |

The effects table (0x8B4C) has 32 places. Numbers 1 to 14 are for the percussion in the music. Another seven, 15, 16, 17, 23, 29, 30 and 31, are on the tape but nothing ever asks for them.
