# Secretos y fallos

## A los 650.000 puntos llueven vidas

![una vida por pájaro](../imagenes/lluvia_de_vidas.gif)

*Los puntos se han puesto en 649.700 a mano.*

Hay una vida cada 50.000 puntos. El juego guarda los puntos divididos entre diez, en un número que no pasa de 65.535, y al dar la vida suma 5.000 al tope siguiente. Tras la de 650.000, el tope sería 70.000: no cabe, da la vuelta y se queda en 4.464. **Desde ahí, cada vez que sumas puntos te da una vida**, hasta las nueve (`suma_puntos`, 0x5B37).

A los 655.360 da la vuelta también el marcador, y vuelves a cero.

## La basura en la pantalla de un MSX1

Circula un volcado de esta cinta marcado como **defectuoso**, con esta nota dentro: "accede demasiado deprisa a la memoria de vídeo en un MSX1; se corrompen los gráficos". **No es un fallo de ese volcado**: el programa es byte a byte el mismo en los dos, y lo hace el juego.

Con la imagen encendida, el chip de vídeo del MSX1 necesita unos 29 ciclos entre un dato y el siguiente. Medido:

| | Ciclos |
|---|---|
| Lo que cambia en cada vuelta (0x4F9E) | 33 |
| La pantalla entera, en los letreros (0x5279) | 25 en tres de cada ocho líneas |
| Las letras y las cifras (0x62A9) | 25 |
| Su color (0x62D7) | 22 |

Los que van demasiado seguidos se pueden perder. Les toca a los letreros y al marcador, y no a los pájaros ni a la nave. Nuestro emulador mide los ciclos pero no pierde datos, así que **aquí las imágenes salen limpias**; en un MSX de verdad no lo hemos probado.

## Lo que se quedó en la cinta

- **Una pantalla de carga que no llega.** El primer fichero se llama `screen` y lleva el principio de un programa para enseñar una pantalla en el formato del Spectrum, con su tabla de colores. Está cortado: ni el resto del programa ni la pantalla están en la cinta (`ensena_pantalla`, 0x90A0, en `ranuras.asm`).
- **Trozos de una versión anterior del juego**, en las zonas libres de la memoria (0xB538 y 0xB640).
- **Dos rutinas que nadie llama**: leer la memoria de vídeo (0x4DD5) y colocar la nave sin el escudo de regalo (0x8695).

## Lo que no hay

- **Ni claves ni mensajes escondidos.** Se han buscado textos sin usar, textos cifrados y combinaciones de teclas en toda la cinta.
- **Ni un final.** Doce niveles seguidos, jugados por un programa nuestro, sin que el juego se atasque.
