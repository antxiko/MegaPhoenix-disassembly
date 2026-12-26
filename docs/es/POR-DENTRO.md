# Por dentro

## Rehacer la cinta

La cinta no se distribuye. Con la tuya en la raíz como `megaphoenix.tsx` (33.761 bytes, sha1 `569d50e0a19243cabf5332da78d8317dd35a937d`):

    make              # trazado, listados, la cinta montada byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego (necesitan gcc y una BIOS de MSX)
    make imagenes     # las imágenes (necesita PIL)
    make gif          # las escenas
    make sonidos      # los MP3 (necesita lameenc)
    make coteja       # lo dibujado contra lo ejecutado
    make web          # las páginas, con Jekyll

`make verify` reensambla los tres listados, vuelve a montar la cinta con ellos y la compara entera con la original.

## Las cifras

| | |
|---|---|
| bytes en los tres listados | 33.086 |
| de ellos, código | 12.733 |
| y datos, con nombre | 20.353 |
| bytes sin identificar | 0 |
| instrucciones | 6.300 |
| instrucciones comentadas | 2.680 (42,5 %) |
| rutinas y etiquetas | 611 |

No se ha probado en un MSX de verdad.

## Los listados

| | Qué es |
|---|---|
| `ranuras.asm` | busca dónde está la RAM |
| `traslado.asm` | lleva el juego a su sitio |
| `juego.asm` | el juego |

| En `juego.asm` | |
|---|---|
| `vuelca_cambios` (0x4F2A) | llevar a la pantalla lo que cambia |
| `vuelca_lienzo` (0x4FDB) | llevar el lienzo entero |
| `menu_bucle` (0x54AB) | el menú |
| `juega_pajaros` (0x5828) | una oleada de pájaros |
| `juega_aguilas` (0x5885) | una de águilas |
| `juega_megaphoenix` (0x58E6) | el MegaPhoenix |
| `juega_nave` (0x5936) | la nave nodriza |
| `pon_dificultad` (0x5A2F) | la dificultad, dentro del código |
| `suma_puntos` (0x5B37) | sumar puntos, y la lluvia de vidas |
| `pinta` (0x5B98) | pintar un dibujo |
| `mueve_escudo` (0x69EE) | el escudo |
| `lee_mandos` (0x6B34) | los mandos |
| `mueve_pajaros` (0x6E85) | mover los pájaros |
| `destruye_aguila` (0x71FB) | destruir un águila |
| `mueve_aguilas` (0x7414) | mover las águilas |
| `aguila_se_cierra` (0x759C) | el águila se cierra en un huevo |
| `gira_casco` (0x7A27) | girar el casco |
| `tiros_contra_nave` (0x89D7) | los tiros contra la nave nodriza |
| `suena` (0x933D) | el sonido |

## Cómo está hecho

- **El juego ocupa los 32 KB de 0x4000 a 0xBFFF**, la mitad de ellos encima de la ROM del BASIC. Como el BASIC sigue leyendo la cinta, entra en dos mitades, y un programa de 61 bytes cambia las ranuras y coloca cada una.
- **No hay sprites.** Todo se pinta en un lienzo de 6 KB en 0xC000 y se lleva a la pantalla. En cada vuelta solo viajan los rectángulos tocados, los de antes y los de ahora.
- **La dificultad se escribe dentro del código.** Al empezar la oleada, una tabla de once filas (0x667E) mete en once instrucciones el número que toca a ese nivel.
- **El fondo se convierte al arrancar**: 768 números de casilla pasan a ser las direcciones de sus dibujos, en el mismo sitio, empezando por el final para no pisarse.
- **Se mueve cada tres interrupciones**, unas 16 vueltas por segundo.
- **Los puertos del chip de vídeo se los pregunta a la BIOS** y los escribe en 39 instrucciones, en vez de darlos por sabidos. Pero el volcado de cada vuelta (0x4F97 a 0x4FC4) los lleva fijos.
- **Código de la casa**: los primeros 160 bytes de la cinta, los que buscan la RAM, son los mismos que en *Buggy Ranger*.
