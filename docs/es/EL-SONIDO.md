# El sonido

Una música a tres voces, de José A. Martín según los créditos, y once efectos. Los MP3 salen de ejecutar el juego y sintetizar lo que escribe en el chip de sonido (`tools/sonidos.py`), a 50 Hz: no están grabados de un MSX. Las direcciones son de `juego.asm`.

## La música

| | |
|---|---|
| Menú, y partida si se pide (0x8A91) | <audio controls src="../audio/musica.mp3"></audio> |

Dura 50,6 segundos y vuelve a empezar. Son 44 trozos de ocho filas, sacados de 110 patrones de seis bytes.

## Los efectos

| | |
|---|---|
| Empieza la oleada (0x8F1F) | <audio controls src="../audio/son_oleada.mp3"></audio> |
| El tiro estrecho (0x8DDB) | <audio controls src="../audio/son_tiro_estrecho.mp3"></audio> |
| El tiro ancho (0x8D5E) | <audio controls src="../audio/son_tiro_ancho.mp3"></audio> |
| Cada paso del escudo (0x8C50) | <audio controls src="../audio/son_escudo.mp3"></audio> |
| Un pájaro se lanza por un lado (0x8E2D) | <audio controls src="../audio/son_ataque.mp3"></audio> |
| Cae un huevo o la bomba; también, cada cien puntos del premio (0x8E8E) | <audio controls src="../audio/son_huevo.mp3"></audio> |
| Se abre un huevo; también, cada tecla elegida (0x8ED1) | <audio controls src="../audio/son_huevo_abre.mp3"></audio> |
| Un águila pierde un ala (0x8EFA) | <audio controls src="../audio/son_ala.mp3"></audio> |
| Le das al MegaPhoenix (0x8E0E) | <audio controls src="../audio/son_megaphoenix_tocado.mp3"></audio> |
| Algo estalla (0x8E69) | <audio controls src="../audio/son_explosion.mp3"></audio> |
| El premio, y la vida extra (0x8D2B) | <audio controls src="../audio/son_premio.mp3"></audio> |

La tabla de efectos (0x8B4C) tiene 32 sitios. Los del 1 al 14 son para la percusión de la música. Otros siete, el 15, 16, 17, 23, 29, 30 y 31, están en la cinta pero no los pide nadie.
