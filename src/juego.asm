; ==========================================================================
; MEGA PHOENIX - MSX (Dinamic) - el juego
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l72e4h:	equ 0x072e4
l736eh:	equ 0x0736e

; ----------------------------------------------------------------------
; DATOS fondo_mapa: Que casilla va en cada sitio: 24 filas de 32
;   0x4000..0x4300  (768 bytes)

; ----------------------------------------------------------------------
; ===== EL FONDO =====
; 768 numeros de casilla, 32 por fila, y el dibujo de cada casilla. Al arrancar, 0x5CA2 cambia en el sitio cada numero por la direccion de su
; dibujo: los 768 bytes pasan a 1536 y pisan 0x4300-0x45FF, que por eso no importa lo que lleve en la cinta.
; ----------------------------------------------------------------------
DATA_fondo_mapa:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4000  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4020  ................................
	defb 009h,0e6h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c5h,0c6h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e5h,000h,000h,000h,000h	; 4040  ................................
	defb 006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,0e4h,000h	; 4060  ................................
	defb 000h,000h,000h,0e3h,0e2h,0e1h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c5h,0e0h,000h,000h,0dfh,0deh,0ddh,0dch,0dbh	; 4080  ................................
	defb 000h,0dah,0d9h,0d8h,0d7h,000h,000h,000h,000h,0d6h,00ch,000h,000h,000h,017h,000h,000h,000h,000h,000h,000h,000h,0d5h,000h,00bh,000h,0d4h,0d3h,0d2h,0d1h,0d0h,0cfh	; 40a0  ................................
	defb 0ceh,000h,000h,0cdh,0cch,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c6h,0cbh,000h,000h,000h,0cah,0c9h,0c8h,0c7h,0c6h,0c5h,0c4h,0c3h,0c2h,0c1h,0c0h,0bfh,0beh	; 40c0  ................................
	defb 000h,000h,000h,000h,000h,000h,0bdh,000h,0bch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0bbh,0bah,0b9h,000h,000h,0b8h,0b7h,0b6h,0b5h,0b4h,0b3h,0b2h,0b1h	; 40e0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,0b0h,000h,000h,000h,000h,000h,000h,000h,000h,008h,038h,038h,0afh,000h,000h,000h,0aeh,0adh,0ach,0abh,0aah,0a9h,0a8h,0a7h,0a6h	; 4100  .................88.............
	defb 000h,000h,000h,000h,012h,0a5h,0a4h,000h,000h,000h,000h,000h,000h,000h,009h,000h,000h,028h,028h,000h,000h,000h,000h,0a3h,0a2h,0a1h,0a0h,09fh,09eh,09dh,09ch,09bh	; 4120  .................((.............
	defb 000h,000h,000h,09ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,099h,000h,000h,000h,000h,000h,000h,098h,097h,096h,095h,094h,093h,092h,091h,090h	; 4140  ................................
	defb 08fh,000h,000h,08eh,08dh,08ch,08bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,08ah,005h,000h,000h,089h,088h,087h,086h,085h,084h,083h,082h,081h	; 4160  ................................
	defb 000h,000h,080h,07fh,07eh,07dh,07ch,000h,000h,000h,057h,000h,000h,000h,000h,000h,000h,000h,000h,07bh,000h,000h,000h,07ah,079h,078h,077h,076h,075h,074h,073h,072h	; 4180  ....~}|...W........{...zyxwvutsr
	defb 000h,071h,070h,06fh,06eh,06dh,06ch,000h,000h,000h,06bh,000h,000h,000h,000h,000h,06ah,000h,000h,000h,000h,000h,000h,069h,068h,067h,066h,065h,064h,063h,062h,061h	; 41a0  .qponml...k.....j......ihgfedcba
	defb 000h,060h,05fh,05eh,05dh,05ch,05bh,000h,000h,000h,05ah,000h,000h,000h,000h,059h,058h,04eh,04eh,000h,000h,057h,056h,055h,054h,053h,052h,051h,050h,04eh,04fh,04eh	; 41c0  .`_^]\[...Z....YXNN..WVUTSRQPNON
	defb 000h,04dh,04ch,04bh,04ah,049h,048h,000h,000h,000h,000h,000h,000h,000h,047h,046h,000h,000h,000h,000h,000h,000h,00bh,000h,045h,044h,043h,042h,041h,040h,03fh,000h	; 41e0  .MLKJIH.......GF........EDCBA@?.
	defb 03eh,03dh,03ch,03bh,03ah,039h,000h,000h,000h,000h,000h,000h,00dh,038h,037h,036h,000h,000h,000h,000h,000h,035h,034h,000h,000h,033h,032h,031h,030h,02fh,02eh,02dh	; 4200  >=<;:9.......876.....54..3210/.-
	defb 02ch,000h,02bh,02ah,029h,000h,000h,000h,000h,000h,000h,000h,028h,028h,027h,000h,000h,000h,000h,026h,025h,024h,023h,022h,000h,000h,021h,020h,01fh,01eh,01dh,01ch	; 4220  ,.+*).......(('....&%$#"..! ....
	defb 000h,01bh,000h,01ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,019h,018h,017h,016h,000h,000h,000h,015h,014h,013h,000h	; 4240  ................................
	defb 000h,000h,000h,000h,012h,011h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4260  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,009h,000h,000h,000h,000h,000h,00eh,00dh,000h,000h,000h,000h,000h,000h,000h,000h,00ch,00bh,000h,000h,00ah,009h	; 4280  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,000h,005h,000h,000h	; 42a0  ................................
	defb 000h,000h,000h,000h,000h,004h,003h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 42c0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 42e0  ................................

; ----------------------------------------------------------------------
; DATOS fondo_hueco: Lo que habia en la memoria al grabar la cinta. Lo pisa
;   0x5CA2 antes de usarse
;   0x4300..0x4600  (768 bytes)
DATA_fondo_hueco:
	defb 0ffh,0ffh,0ffh,0ffh,080h,0c0h,041h,010h,008h,084h,003h,060h,000h,000h,000h,000h,01bh,080h,000h,000h,000h,003h,080h,001h,080h,000h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4300  ......A....`..............?.....
	defb 0ffh,0ffh,0ffh,0ffh,0e0h,0d5h,055h,055h,055h,055h,05bh,06ah,0aah,0aah,07fh,0ffh,0ebh,015h,055h,055h,055h,053h,080h,01ah,0aah,0aah,003h,0ffh,0ffh,0ffh,0ffh,0ffh	; 4320  ......UUUU[j......UUUS..........
	defb 0ffh,0ffh,0ffh,0ffh,0f8h,0d0h,000h,000h,000h,000h,00bh,068h,000h,000h,07fh,0ffh,0f3h,0a0h,006h,003h,040h,00bh,081h,080h,008h,010h,000h,03fh,0ffh,0ffh,0ffh,0ffh	; 4340  ...........h........@......?....
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0dfh,0fch,09fh,0f1h,07fh,0fbh,06fh,0ffh,0ffh,0ffh,0ffh,0d9h,0bfh,0ffh,0ffh,0ffh,0fbh,09dh,0ffh,0ffh,0ffh,0ffh,003h,0ffh,0ffh,0ffh,0ffh	; 4360  ...........o....................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0c0h,0afh,080h,007h,0ffh,0ffh,0ffh,0ffh,0e0h	; 4380  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,01bh,0ffh,0f8h,00dh,0bfh,011h,0bfh,0c3h,0ffh,0ffh,0cbh,0ffh,0ffh,0f7h,0feh,063h,0fbh,0fbh,0e6h,05fh,030h,07fh,01fh,0c0h,000h,000h	; 43a0  .....................c..._0.....
	defb 0ffh,0ffh,0ffh,0ffh,0f8h,04fh,0f8h,0e0h,07fh,0ffh,0ffh,0ffh,0ffh,0f0h,00fh,011h,07fh,0ffh,0ffh,0b1h,0fdh,0feh,07fh,03fh,083h,0ffh,020h,080h,000h,000h,000h,000h	; 43c0  .....O.................?.. .....
	defb 0ffh,0ffh,0ffh,0fch,027h,0ffh,0ffh,08eh,003h,0ffh,000h,007h,0fch,0ffh,0e7h,07fh,0e1h,0ffh,076h,078h,07fh,081h,0ffh,0f7h,0f9h,0ffh,01fh,0f0h,000h,000h,000h,000h	; 43e0  ....'.............vx............
	defb 0ffh,0ffh,0ffh,0ffh,080h,0dfh,0ffh,008h,010h,0ffh,0fbh,06fh,0ffh,0ffh,0ffh,0ffh,0d8h,0bfh,0ffh,0ffh,0ffh,0fbh,080h,003h,0bfh,0f8h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4400  ...........o..............?.....
	defb 0ffh,0ffh,0ffh,0ffh,0e0h,0d0h,000h,000h,000h,000h,00bh,068h,000h,000h,000h,000h,043h,0a0h,000h,000h,000h,000h,000h,038h,000h,000h,003h,0ffh,0ffh,0ffh,0ffh,0ffh	; 4420  ...........h....C......8........
	defb 0ffh,0ffh,0ffh,0ffh,0f8h,0d0h,000h,000h,000h,000h,00bh,068h,000h,000h,07fh,0ffh,0ebh,0a0h,006h,001h,040h,00bh,083h,080h,018h,018h,000h,03fh,0ffh,0ffh,0ffh,0ffh	; 4440  ...........h........@......?....
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0dfh,0fch,08fh,0e1h,07fh,0fbh,06fh,0ffh,0ffh,0ffh,0ffh,0d3h,0bfh,0ffh,0ffh,0ffh,0fbh,0bdh,0ffh,0ffh,0ffh,0ffh,003h,0ffh,0ffh,0ffh,0ffh	; 4460  ...........o....................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,040h,05fh,0bfh,0f3h,0ffh,0ffh,0ffh,0fch,01fh	; 4480  .......................@_.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,037h,0ffh,0fch,019h,0ffh,021h,0bfh,0cfh,0ffh,07fh,0e3h,0ffh,0bfh,0f7h,0ffh,063h,0fdh,0f9h,0f8h,0dfh,020h,07ch,0ffh,000h,000h,000h	; 44a0  ......7....!.........c.... |....
	defb 0ffh,0ffh,0ffh,0ffh,0f0h,09fh,0f1h,087h,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,05fh,07ah,0ffh,0ffh,0ffh,0b1h,0fch,0ffh,07fh,0bfh,081h,0ffh,080h,000h,000h,000h,010h,000h	; 44c0  .............._z................
	defb 0ffh,0ffh,0ffh,0f8h,04fh,0ffh,0fch,070h,077h,0feh,000h,00fh,0fch,07fh,0f2h,0ffh,0c1h,0ffh,077h,0f0h,07fh,088h,0ffh,0fbh,0f9h,0ffh,00fh,0f8h,000h,000h,000h,000h	; 44e0  ....O..pw.........w.............
	defb 0ffh,0ffh,0ffh,0ffh,080h,0dfh,0ffh,0c4h,021h,0ffh,0fbh,06fh,0ffh,0ffh,0ffh,0ffh,0d8h,0bfh,0ffh,0ffh,0ffh,0fbh,080h,003h,07fh,0fch,01fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4500  ........!..o....................
	defb 0ffh,0ffh,0ffh,0ffh,0e0h,0d0h,000h,000h,000h,000h,00bh,068h,000h,000h,000h,000h,043h,0a0h,007h,0ffh,0ffh,0ffh,080h,030h,001h,080h,001h,0ffh,0ffh,0ffh,0ffh,0ffh	; 4520  ...........h....C......0........
	defb 0ffh,0ffh,0ffh,0ffh,0f8h,0d5h,055h,055h,055h,055h,05bh,06ah,0aah,0aah,000h,000h,01bh,0b5h,059h,0ffh,055h,05bh,083h,0aah,09fh,0fah,0a8h,01fh,0ffh,0ffh,0ffh,0ffh	; 4540  ......UUUU[j......Y.U[..........
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0c0h,000h,087h,0c1h,000h,001h,060h,000h,000h,000h,000h,013h,080h,000h,000h,000h,003h,0b8h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh	; 4560  ...........`....................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0e0h,000h,000h,000h,000h,000h,000h,008h,060h,03fh,03fh,0f1h,0ffh,0ffh,0ffh,0c1h,0feh	; 4580  .......................`??......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0e1h,03fh,0ffh,0ffh,023h,0feh,023h,07fh,0cfh,0fch,0bfh,0fbh,0fch,000h,007h,0ffh,0b3h,0fdh,0f8h,0feh,0bfh,0a0h,0f3h,0fch,000h,000h,004h	; 45a0  ......?..#.#....................
	defb 0ffh,0ffh,0ffh,0ffh,0e0h,03fh,0e0h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,07bh,0f5h,0ffh,0ffh,0ffh,080h,0feh,07fh,0ffh,0bfh,0c0h,0ffh,0c0h,000h,000h,000h,000h,000h	; 45c0  .....?.?......{.................
	defb 0ffh,0ffh,0ffh,0f0h,09fh,0ffh,0e0h,003h,097h,0feh,03fh,0efh,0f8h,03fh,0f9h,0ffh,091h,0ffh,000h,000h,03fh,0cch,07fh,0fbh,0f9h,0feh,087h,0fch,000h,000h,000h,000h	; 45e0  ..........?..?......?...........

; ----------------------------------------------------------------------
; DATOS fondo_casillas: Los 231 dibujos de casilla, de 8 bytes
;   0x4600..0x4d38  (1848 bytes)
DATA_fondo_casillas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 4600  ........
	defb 004h,000h,000h,000h,000h,000h,000h,000h	; 4608  ........
	defb 000h,000h,000h,000h,040h,000h,000h,000h	; 4610  ....@...
	defb 002h,000h,000h,000h,000h,000h,000h,000h	; 4618  ........
	defb 000h,000h,000h,000h,000h,000h,050h,000h	; 4620  ......P.
	defb 000h,004h,000h,000h,000h,000h,000h,000h	; 4628  ........
	defb 000h,000h,000h,001h,000h,000h,000h,000h	; 4630  ........
	defb 000h,000h,010h,000h,000h,000h,000h,000h	; 4638  ........
	defb 000h,000h,000h,000h,000h,000h,020h,000h	; 4640  ...... .
	defb 000h,000h,000h,008h,000h,000h,000h,000h	; 4648  ........
	defb 010h,000h,000h,000h,000h,000h,001h,000h	; 4650  ........
	defb 000h,000h,000h,080h,000h,000h,000h,000h	; 4658  ........
	defb 000h,000h,000h,000h,000h,000h,004h,000h	; 4660  ........
	defb 000h,000h,000h,000h,020h,000h,000h,000h	; 4668  .... ...
	defb 000h,000h,000h,000h,000h,000h,001h,000h	; 4670  ........
	defb 004h,000h,000h,002h,000h,000h,002h,000h	; 4678  ........
	defb 040h,040h,000h,000h,000h,000h,000h,000h	; 4680  @@......
	defb 000h,008h,000h,010h,000h,000h,000h,000h	; 4688  ........
	defb 000h,000h,000h,000h,000h,008h,000h,000h	; 4690  ........
	defb 02ah,0d4h,06ah,050h,000h,000h,000h,000h	; 4698  *.jP....
	defb 0fdh,0ffh,007h,000h,000h,000h,000h,000h	; 46a0  ........
	defb 00fh,001h,000h,000h,000h,000h,000h,000h	; 46a8  ........
	defb 000h,000h,000h,000h,001h,000h,000h,000h	; 46b0  ........
	defb 000h,000h,008h,000h,000h,000h,000h,000h	; 46b8  ........
	defb 040h,044h,002h,040h,040h,000h,040h,000h	; 46c0  @D.@@.@.
	defb 002h,000h,000h,000h,004h,000h,000h,000h	; 46c8  ........
	defb 028h,005h,000h,000h,000h,000h,000h,000h	; 46d0  (.......
	defb 000h,000h,00ah,000h,000h,000h,000h,000h	; 46d8  ........
	defb 0a0h,000h,080h,000h,0a0h,000h,000h,000h	; 46e0  ........
	defb 0deh,05fh,0adh,07fh,0d6h,0fch,072h,0f0h	; 46e8  ._....r.
	defb 055h,0c0h,02ah,051h,05bh,0ffh,0ffh,0ffh	; 46f0  U.*Q[...
	defb 0abh,0f7h,0dbh,0f4h,0ffh,0fdh,0ffh,07fh	; 46f8  ........
	defb 0fch,0ffh,0ffh,0ffh,077h,01fh,003h,000h	; 4700  ....w...
	defb 03dh,00fh,003h,001h,000h,000h,000h,000h	; 4708  =.......
	defb 000h,000h,000h,002h,000h,091h,000h,000h	; 4710  ........
	defb 000h,044h,040h,040h,0e0h,0feh,0e0h,050h	; 4718  .D@@...P
	defb 001h,000h,000h,000h,000h,05bh,080h,001h	; 4720  .....[..
	defb 000h,000h,000h,000h,000h,005h,080h,000h	; 4728  ........
	defb 000h,000h,000h,000h,000h,001h,000h,000h	; 4730  ........
	defb 020h,001h,000h,000h,000h,000h,000h,000h	; 4738   .......
	defb 000h,008h,000h,000h,000h,000h,000h,000h	; 4740  ........
	defb 0aah,0d0h,0aah,0c0h,0aah,040h,0a8h,000h	; 4748  .....@..
	defb 0bfh,0ffh,07fh,0bfh,059h,006h,0bah,054h	; 4750  ....Y..T
	defb 0f7h,061h,031h,010h,008h,004h,002h,000h	; 4758  .a1.....
	defb 008h,000h,000h,000h,000h,000h,000h,000h	; 4760  ........
	defb 000h,000h,000h,000h,020h,010h,0aah,040h	; 4768  .... ..@
	defb 080h,0fch,0a8h,070h,022h,054h,0a6h,0fch	; 4770  ...p"T..
	defb 06ah,0ffh,07fh,01fh,0a7h,0ffh,0eah,05fh	; 4778  j......_
	defb 0ffh,0dfh,0eah,06fh,0a9h,0d3h,07fh,051h	; 4780  ...o...Q
	defb 0dfh,0c7h,0b7h,03ch,0ffh,0e1h,0eeh,0fch	; 4788  ...<....
	defb 09fh,0ffh,028h,0d0h,0fdh,0ffh,0ffh,07fh	; 4790  ..(.....
	defb 0ddh,07fh,027h,01bh,00dh,003h,001h,000h	; 4798  ..'.....
	defb 000h,000h,040h,000h,000h,040h,040h,040h	; 47a0  ..@..@@@
	defb 000h,000h,000h,002h,000h,000h,000h,000h	; 47a8  ........
	defb 0a0h,000h,080h,000h,000h,010h,000h,000h	; 47b0  ........
	defb 000h,021h,002h,006h,007h,02ah,004h,000h	; 47b8  .!...*..
	defb 002h,000h,000h,000h,008h,020h,000h,000h	; 47c0  ..... ..
	defb 004h,008h,008h,01ch,008h,000h,000h,000h	; 47c8  ........
	defb 0f4h,0c8h,00ch,090h,080h,080h,000h,0c0h	; 47d0  ........
	defb 05fh,007h,0ach,0f4h,0ffh,08fh,0ffh,07fh	; 47d8  _.......
	defb 0aah,017h,00bh,025h,033h,075h,0bah,0ddh	; 47e0  ...%3u..
	defb 00fh,006h,007h,006h,002h,003h,001h,000h	; 47e8  ........
	defb 000h,000h,000h,001h,000h,000h,000h,040h	; 47f0  .......@
	defb 080h,000h,000h,000h,000h,000h,080h,000h	; 47f8  ........
	defb 000h,000h,002h,000h,008h,000h,08ah,000h	; 4800  ........
	defb 0e0h,0c4h,0cah,0f8h,0fch,0c7h,0f8h,0fch	; 4808  ........
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; 4810  ........
	defb 0ffh,0ffh,0d7h,0efh,0a3h,0d7h,0d7h,0f7h	; 4818  ........
	defb 0ddh,07fh,0c7h,0b1h,05ch,0ffh,077h,07fh	; 4820  ....\.w.
	defb 03ch,01ch,00fh,00fh,005h,003h,002h,001h	; 4828  <.......
	defb 000h,010h,040h,000h,024h,040h,000h,000h	; 4830  ..@.$@..
	defb 000h,000h,000h,00ah,000h,000h,022h,004h	; 4838  ......".
	defb 000h,000h,000h,000h,000h,080h,000h,080h	; 4840  ........
	defb 078h,068h,078h,0e0h,070h,020h,000h,006h	; 4848  xhx.p ..
	defb 090h,040h,048h,087h,002h,0c7h,0deh,0ffh	; 4850  .@H.....
	defb 040h,000h,050h,0a0h,0d5h,03ah,09fh,03fh	; 4858  @.P..:.?
	defb 0f5h,05eh,08bh,005h,0aah,000h,0aah,050h	; 4860  .^.....P
	defb 01fh,01dh,01eh,01dh,01eh,00fh,00eh,00fh	; 4868  ........
	defb 080h,000h,000h,000h,000h,000h,000h,000h	; 4870  ........
	defb 00ah,000h,000h,000h,080h,000h,000h,000h	; 4878  ........
	defb 082h,004h,080h,0c0h,0c0h,080h,000h,0c0h	; 4880  ........
	defb 031h,0ffh,0ffh,0ffh,0ffh,07fh,07fh,0ffh	; 4888  1.......
	defb 0bfh,07fh,0ffh,0f1h,06ah,0deh,0fdh,0ffh	; 4890  ....j...
	defb 05fh,07fh,0f3h,01fh,0afh,00fh,0afh,075h	; 4898  _......u
	defb 0a6h,000h,023h,0d8h,0cah,0f4h,0f6h,03ch	; 48a0  ..#....<
	defb 007h,003h,003h,001h,001h,000h,000h,000h	; 48a8  ........
	defb 000h,000h,000h,040h,028h,000h,008h,000h	; 48b0  ...@(...
	defb 000h,000h,000h,000h,004h,000h,000h,000h	; 48b8  ........
	defb 000h,010h,000h,000h,000h,020h,000h,000h	; 48c0  ..... ..
	defb 000h,000h,000h,020h,000h,000h,000h,000h	; 48c8  ... ....
	defb 000h,012h,000h,000h,010h,000h,000h,000h	; 48d0  ........
	defb 000h,080h,000h,000h,000h,000h,000h,000h	; 48d8  ........
	defb 040h,031h,00fh,09ah,090h,038h,078h,014h	; 48e0  @1...8x.
	defb 0cah,052h,073h,0c0h,030h,070h,051h,070h	; 48e8  .Rs.0pQp
	defb 03fh,0fch,07dh,086h,055h,001h,000h,000h	; 48f0  ?.}.U...
	defb 0c0h,072h,0efh,099h,095h,098h,0d5h,058h	; 48f8  .r.....X
	defb 00fh,00dh,00dh,012h,01dh,01fh,01fh,01ch	; 4900  ........
	defb 082h,046h,000h,0c0h,080h,040h,088h,000h	; 4908  .F...@..
	defb 002h,001h,002h,001h,081h,003h,001h,003h	; 4910  ........
	defb 0aah,0fch,020h,0c0h,08eh,000h,0e0h,0c0h	; 4918  .. .....
	defb 0f4h,0ffh,0f5h,0feh,0d3h,0f1h,0bah,001h	; 4920  ........
	defb 0ffh,0ffh,07fh,07fh,05fh,03fh,023h,0f0h	; 4928  ...._?#.
	defb 0ffh,0ffh,059h,0f1h,0e0h,040h,0e0h,0f4h	; 4930  ..Y..@..
	defb 069h,0f1h,082h,000h,001h,005h,087h,07dh	; 4938  i......}
	defb 077h,07fh,0a3h,050h,0c8h,004h,062h,040h	; 4940  w..P..b@
	defb 03dh,017h,01ch,01dh,01eh,00fh,00dh,007h	; 4948  =.......
	defb 000h,000h,000h,004h,004h,000h,000h,000h	; 4950  ........
	defb 014h,09ah,030h,068h,000h,000h,002h,008h	; 4958  ..0h....
	defb 010h,020h,040h,000h,000h,000h,000h,000h	; 4960  . @.....
	defb 000h,000h,000h,060h,080h,000h,080h,080h	; 4968  ...`....
	defb 09ch,000h,004h,008h,008h,004h,08bh,081h	; 4970  ........
	defb 0ach,005h,05eh,0f0h,0ech,05ch,000h,05dh	; 4978  ..^..\.]
	defb 0a3h,0c0h,0a0h,000h,000h,0a1h,080h,0c5h	; 4980  ........
	defb 000h,001h,001h,003h,002h,006h,005h,00dh	; 4988  ........
	defb 080h,040h,040h,040h,000h,000h,000h,000h	; 4990  .@@@....
	defb 000h,0f4h,076h,07ch,0bbh,014h,022h,001h	; 4998  ..v|..".
	defb 0e3h,05fh,0ach,018h,098h,07ch,0f6h,0f8h	; 49a0  ._...|..
	defb 0aah,0d4h,058h,0c0h,0f2h,0f4h,0f6h,0f7h	; 49a8  ..X.....
	defb 083h,0f3h,0e7h,07fh,0bfh,07fh,0ffh,0ffh	; 49b0  ........
	defb 0feh,0fdh,0ffh,0fch,07ah,0fdh,0ffh,0fdh	; 49b8  ....z...
	defb 07fh,0ffh,0feh,0ffh,0ffh,0fdh,0fbh,0f7h	; 49c0  ........
	defb 0fdh,0ffh,0ffh,0ffh,0dfh,0ffh,08fh,0ffh	; 49c8  ........
	defb 0d5h,07fh,056h,07fh,05fh,03fh,03fh,03fh	; 49d0  ..V._???
	defb 001h,000h,000h,000h,000h,000h,000h,000h	; 49d8  ........
	defb 080h,0c0h,080h,080h,000h,000h,005h,020h	; 49e0  ....... 
	defb 083h,0e7h,0e7h,0d5h,0aah,03dh,07ah,034h	; 49e8  .....=z4
	defb 07eh,0bfh,0dfh,04fh,04bh,0f8h,0d3h,086h	; 49f0  ~..OK...
	defb 0fah,0fch,0dah,0b9h,09bh,0abh,0f3h,082h	; 49f8  ........
	defb 000h,001h,007h,00dh,019h,039h,07bh,0d6h	; 4a00  .....9{.
	defb 000h,000h,080h,000h,000h,000h,000h,040h	; 4a08  .......@
	defb 0dah,050h,0a8h,0fch,0dah,070h,0d6h,07fh	; 4a10  .P...p..
	defb 0ach,06ch,0a8h,007h,080h,000h,000h,000h	; 4a18  .l......
	defb 072h,0f0h,07ah,0fdh,086h,001h,030h,071h	; 4a20  r.z...0q
	defb 056h,0f5h,09ah,0d8h,02fh,047h,0adh,007h	; 4a28  V.../G..
	defb 027h,00fh,0adh,057h,05ah,0fdh,0ech,0ffh	; 4a30  '..WZ...
	defb 0d9h,0ffh,0f7h,0ffh,0ddh,07fh,0ffh,0ffh	; 4a38  ........
	defb 0ddh,0ffh,08dh,077h,0dah,0fch,0feh,0ffh	; 4a40  ...w....
	defb 0dfh,0fdh,0feh,0fdh,0ddh,0ffh,0f7h,0ffh	; 4a48  ........
	defb 000h,000h,000h,001h,000h,000h,001h,000h	; 4a50  ........
	defb 000h,000h,000h,040h,000h,050h,080h,050h	; 4a58  ...@.P.P
	defb 000h,000h,000h,0f5h,06ah,0d5h,0a0h,043h	; 4a60  ....j..C
	defb 000h,000h,000h,007h,07fh,0ffh,07eh,0bdh	; 4a68  ......~.
	defb 000h,000h,000h,000h,000h,003h,00ch,03ch	; 4a70  .......<
	defb 000h,000h,000h,000h,000h,000h,000h,008h	; 4a78  ........
	defb 0a8h,010h,020h,000h,000h,000h,000h,000h	; 4a80  .. .....
	defb 0a6h,01ch,02ah,000h,008h,01ch,0bah,078h	; 4a88  ..*....x
	defb 0bch,05dh,0a9h,000h,0a3h,000h,0a8h,000h	; 4a90  .]......
	defb 02ah,0d5h,0e4h,0ddh,00ah,074h,02ah,07dh	; 4a98  *....t*}
	defb 057h,0fdh,058h,0c7h,0f2h,07fh,062h,0fdh	; 4aa0  W.X...b.
	defb 0b5h,0cfh,04fh,0bfh,095h,0ffh,094h,05dh	; 4aa8  ..O....]
	defb 07bh,03fh,0b1h,07bh,0dfh,077h,0f7h,0feh	; 4ab0  {?.{.w..
	defb 0dfh,09fh,090h,03fh,0d4h,0feh,0f4h,0fdh	; 4ab8  ...?....
	defb 036h,035h,049h,072h,05eh,07dh,07fh,0fdh	; 4ac0  65Ir^}..
	defb 040h,000h,000h,000h,000h,000h,000h,000h	; 4ac8  @.......
	defb 000h,000h,000h,000h,000h,000h,090h,000h	; 4ad0  ........
	defb 00ah,000h,080h,000h,0a0h,000h,00ah,000h	; 4ad8  ........
	defb 0a8h,000h,0aah,001h,082h,0c0h,098h,01ch	; 4ae0  ........
	defb 0aah,01dh,083h,007h,0aah,018h,0b0h,01ch	; 4ae8  ........
	defb 0cah,0d5h,05ah,0d0h,07ah,0f1h,036h,005h	; 4af0  ..Z.z.6.
	defb 0a8h,005h,07dh,0f7h,0a9h,0dfh,054h,0ffh	; 4af8  ..}...T.
	defb 01ah,070h,057h,0f5h,055h,0ffh,055h,057h	; 4b00  .pW.U.UW
	defb 02ah,005h,029h,00fh,0d5h,05dh,0d2h,0d0h	; 4b08  *.)..]..
	defb 09eh,07ch,0feh,0fch,0f8h,0f9h,0cbh,0f7h	; 4b10  .|......
	defb 00ch,00ch,01eh,01ch,012h,01dh,036h,03fh	; 4b18  ......6?
	defb 000h,000h,000h,010h,000h,000h,000h,000h	; 4b20  ........
	defb 000h,000h,000h,000h,000h,000h,008h,002h	; 4b28  ........
	defb 000h,000h,0a8h,000h,080h,000h,008h,000h	; 4b30  ........
	defb 0aah,000h,0a2h,050h,0aah,004h,082h,000h	; 4b38  ...P....
	defb 0aah,040h,082h,000h,082h,001h,0a2h,040h	; 4b40  .@.....@
	defb 020h,000h,0a2h,041h,0aah,055h,0aah,044h	; 4b48   ..A.U.D
	defb 0aah,058h,0aah,000h,0aah,055h,0aah,050h	; 4b50  .X...U.P
	defb 0aah,011h,0aah,055h,0aah,054h,0aah,011h	; 4b58  ...U.T..
	defb 0dbh,07fh,07eh,004h,00ah,004h,08ah,000h	; 4b60  ..~.....
	defb 0ddh,0feh,0e8h,0e4h,060h,081h,0b4h,01eh	; 4b68  ....`...
	defb 000h,000h,001h,001h,003h,003h,007h,007h	; 4b70  ........
	defb 000h,020h,000h,000h,000h,010h,000h,000h	; 4b78  . ......
	defb 020h,000h,000h,000h,000h,000h,000h,000h	; 4b80   .......
	defb 088h,000h,020h,000h,080h,000h,020h,000h	; 4b88  .. ... .
	defb 0bah,0f1h,05ah,0f0h,098h,005h,080h,000h	; 4b90  ..Z.....
	defb 0aah,01fh,036h,007h,0f8h,0e0h,080h,000h	; 4b98  ..6.....
	defb 0afh,0fch,0a2h,0c0h,080h,0c7h,083h,000h	; 4ba0  ........
	defb 0eah,081h,0afh,007h,0a9h,051h,0adh,017h	; 4ba8  .....Q..
	defb 0e4h,0cfh,05fh,0ffh,0c2h,0cch,0aah,000h	; 4bb0  .._.....
	defb 0f5h,0ffh,0f7h,0fdh,0aah,003h,083h,07fh	; 4bb8  ........
	defb 003h,003h,007h,00fh,017h,03fh,03fh,07fh	; 4bc0  .....??.
	defb 088h,028h,0c0h,000h,040h,040h,000h,000h	; 4bc8  .(..@@..
	defb 002h,015h,048h,018h,000h,001h,030h,010h	; 4bd0  ..H...0.
	defb 000h,000h,001h,022h,000h,003h,000h,000h	; 4bd8  ..."....
	defb 000h,080h,001h,000h,000h,000h,040h,000h	; 4be0  ......@.
	defb 000h,000h,000h,000h,000h,000h,000h,004h	; 4be8  ........
	defb 0aah,010h,0bah,0c4h,08ah,010h,020h,000h	; 4bf0  ...... .
	defb 0f5h,0ffh,075h,0edh,049h,0feh,036h,014h	; 4bf8  ..u.I.6.
	defb 05fh,0ffh,07fh,0ffh,05dh,05fh,0b7h,0ffh	; 4c00  _...]_..
	defb 09fh,07fh,0b7h,06fh,065h,074h,035h,01dh	; 4c08  ...oet5.
	defb 070h,0f0h,0e8h,0f4h,0e2h,0f0h,06ah,060h	; 4c10  p.....j`
	defb 0dfh,0f1h,053h,0d7h,04dh,0f0h,063h,0c7h	; 4c18  ..S.M.c.
	defb 001h,007h,00fh,01bh,03dh,07fh,0f5h,0f1h	; 4c20  ....=...
	defb 000h,000h,000h,000h,000h,000h,000h,001h	; 4c28  ........
	defb 000h,000h,020h,000h,000h,000h,000h,000h	; 4c30  .. .....
	defb 020h,001h,000h,040h,010h,000h,000h,000h	; 4c38   ..@....
	defb 008h,000h,008h,000h,092h,038h,0f1h,020h	; 4c40  .....8. 
	defb 000h,000h,001h,000h,004h,001h,00bh,00bh	; 4c48  ........
	defb 000h,000h,000h,000h,000h,000h,000h,002h	; 4c50  ........
	defb 000h,000h,004h,000h,000h,000h,000h,000h	; 4c58  ........
	defb 088h,000h,080h,000h,000h,000h,000h,000h	; 4c60  ........
	defb 000h,002h,000h,000h,000h,000h,004h,000h	; 4c68  ........
	defb 000h,000h,000h,000h,000h,000h,010h,000h	; 4c70  ........
	defb 0fah,070h,048h,070h,02ah,040h,02ah,0c0h	; 4c78  .pHp*@*.
	defb 0dah,045h,0a0h,000h,000h,000h,0a0h,0ffh	; 4c80  .E......
	defb 0feh,0fch,0f2h,0fch,0e8h,0f0h,0f0h,0ffh	; 4c88  ........
	defb 0ddh,0ffh,07fh,00eh,08bh,00fh,02fh,03fh	; 4c90  ....../?
	defb 00dh,03fh,0f4h,0f8h,0f0h,0f3h,06ch,0fch	; 4c98  .?....l.
	defb 000h,000h,000h,003h,00fh,01fh,07fh,0ffh	; 4ca0  ........
	defb 001h,000h,000h,000h,000h,000h,000h,080h	; 4ca8  ........
	defb 000h,001h,000h,000h,000h,000h,000h,000h	; 4cb0  ........
	defb 080h,080h,0a0h,0c0h,0f9h,0c0h,080h,080h	; 4cb8  ........
	defb 000h,000h,000h,001h,037h,001h,000h,000h	; 4cc0  ....7...
	defb 000h,000h,000h,000h,002h,000h,000h,000h	; 4cc8  ........
	defb 000h,000h,000h,001h,002h,000h,000h,000h	; 4cd0  ........
	defb 000h,000h,080h,000h,0a8h,000h,080h,040h	; 4cd8  .......@
	defb 000h,000h,0d5h,0f5h,0d2h,0f4h,076h,0fch	; 4ce0  ......v.
	defb 000h,000h,000h,00fh,0ffh,0ffh,0f7h,0ffh	; 4ce8  ........
	defb 000h,000h,000h,000h,000h,00fh,07dh,0ffh	; 4cf0  ......}.
	defb 000h,000h,000h,000h,000h,000h,000h,003h	; 4cf8  ........
	defb 000h,000h,000h,040h,000h,000h,000h,010h	; 4d00  ...@....
	defb 000h,000h,000h,000h,000h,000h,000h,010h	; 4d08  ........
	defb 000h,000h,000h,000h,000h,080h,080h,000h	; 4d10  ........
	defb 000h,020h,000h,000h,000h,008h,000h,020h	; 4d18  . ..... 
	defb 000h,000h,004h,000h,000h,000h,001h,000h	; 4d20  ........
	defb 000h,000h,000h,000h,000h,000h,008h,000h	; 4d28  ........
	defb 000h,000h,000h,000h,000h,080h,000h,000h	; 4d30  ........

; ======================================================================
; CODIGO 0x4d38..0x4df3  (187 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL ARRANQUE =====
; ----------------------------------------------------------------------
arranque:
	di			;4d38
	ld sp,0f55ch		;4d39   ; la pila, debajo de lo que usa el BASIC
	ld a,(00006h)		;4d3c   ; el puerto con que esta BIOS lee del VDP
	ld (04de5h),a		;4d3f   ; a la rutina que leeria la VRAM
	inc a			;4d42   ; el de mandos es el siguiente
	ld (0bfc2h),a		;4d43   ; al "in" de la interrupcion
	ld a,(00007h)		;4d46   ; el puerto con que escribe
	ld hl,04df3h		;4d49   ; donde estan las instrucciones que hay que cambiar
	ld b,01bh		;4d4c   ; 27
arranque_datos:
	ld e,(hl)			;4d4e   ; la direccion del numero de puerto
	inc hl			;4d4f
	ld d,(hl)			;4d50
	inc hl			;4d51
	ld (de),a			;4d52
	djnz arranque_datos		;4d53   ; le pone el que toca
	inc a			;4d55
	ld b,00ch		;4d56   ; el puerto de mandos
arranque_mandos:
	ld e,(hl)			;4d58   ; 12
	inc hl			;4d59
	ld d,(hl)			;4d5a
	inc hl			;4d5b
	ld (de),a			;4d5c
	djnz arranque_mandos		;4d5d
	ld a,0beh		;4d5f
	ld i,a		;4d61   ; la tabla de la interrupcion, en 0xBE00
	im 2		;4d63   ; modo 2
	call pon_registros		;4d65   ; los ocho registros del VDP, de 0xBF04 a 0xBF0B
	call apaga_pantalla		;4d68   ; apaga la pantalla
	call numera_casillas		;4d6b   ; los nombres 0 a 255 en cada tercio de la pantalla
	ei			;4d6e
	xor a			;4d6f   ; la cuenta de interrupciones, a cero
	ld (0bf03h),a		;4d70   ; guarda las interrupciones que han pasado
	call enciende_pantalla		;4d73   ; enciende la pantalla
	call colores_iniciales		;4d76   ; los colores de toda la pantalla
	jp empieza_programa		;4d79   ; al menu
enciende_pantalla:		; Enciende la pantalla
	ld hl,0bf05h		;4d7c   ; los registros del VDP
	set 6,(hl)		;4d7f   ; enciende la imagen
pon_registro_1:		; Escribe el registro 1 del VDP
	ld b,(hl)			;4d81   ; lo que vale
	ld c,001h		;4d82   ; el registro 1
pon_registro:		; El valor B en el registro C del VDP
	ld a,b			;4d84
	out (000h),a		;4d85   ; el valor
	ld a,c			;4d87
	or 080h		;4d88   ; el registro, con el bit 7
	out (000h),a		;4d8a   ; el puerto lo pone el arranque
	ret			;4d8c
apaga_pantalla:		; Apaga la pantalla
	ld hl,0bf05h		;4d8d   ; el registro 1 del VDP
	res 6,(hl)		;4d90   ; apaga la imagen
	jr pon_registro_1		;4d92
pon_registros:		; Los ocho registros del VDP, de 0xBF04 a 0xBF0B
	ld hl,0bf0bh		;4d94   ; el ultimo de los ocho
	ld c,007h		;4d97
pon_registros_1:
	ld b,(hl)			;4d99
	call pon_registro		;4d9a   ; el valor B en el registro C del VDP
	dec hl			;4d9d   ; uno menos
	dec c			;4d9e
	jp p,pon_registros_1		;4d9f
	ret			;4da2
numera_casillas:		; Los nombres 0 a 255 en cada tercio de la pantalla. Asi cada punto tiene su sitio en la VRAM
	ld e,000h		;4da3   ; el primer nombre
	ld bc,00300h		;4da5   ; 768 casillas
	ld hl,01800h		;4da8   ; la tabla de nombres
numera_casillas_1:
	ld a,e			;4dab
	call escribe_vram		;4dac   ; A en la direccion HL de la VRAM
	inc e			;4daf   ; el siguiente, de 0 a 255 y vuelta
	inc hl			;4db0
	dec bc			;4db1
	ld a,b			;4db2
	or c			;4db3
	jr nz,numera_casillas_1		;4db4
	ret			;4db6
escribe_vram:		; A en la direccion HL de la VRAM
	push af			;4db7
	ld a,l			;4db8
	di			;4db9
	out (000h),a		;4dba   ; el puerto lo pone el arranque
	ld a,h			;4dbc   ; la parte alta, para escribir
	or 040h		;4dbd
	out (000h),a		;4dbf   ; el puerto lo pone el arranque
	pop af			;4dc1
	out (000h),a		;4dc2   ; el byte
	ei			;4dc4
	ret			;4dc5
pon_direccion:		; Prepara la VRAM para escribir desde HL
	ld a,l			;4dc6
	di			;4dc7
	out (000h),a		;4dc8   ; el puerto lo pone el arranque
	ld a,h			;4dca
	and 03fh		;4dcb
	or 040h		;4dcd   ; la parte alta, para escribir
	out (000h),a		;4dcf   ; el puerto lo pone el arranque
	ret			;4dd1
manda_vram:		; El byte siguiente a la VRAM
	out (000h),a		;4dd2   ; el puerto lo pone el arranque
	ret			;4dd4

; ----------------------------------------------------------------------
; Nadie llama a esta rutina: leeria un byte de la VRAM y lo dejaria en (DE). El arranque le pone los puertos como a las demas.
; ----------------------------------------------------------------------
lee_vram:		; Lee un byte de la VRAM. Nadie la llama
	ld a,l			;4dd5
	di			;4dd6
	out (000h),a		;4dd7   ; el puerto lo pone el arranque
	ld a,h			;4dd9
	and 03fh		;4dda
	out (000h),a		;4ddc   ; para leer
	nop			;4dde
	nop			;4ddf
	nop			;4de0
	nop			;4de1
	nop			;4de2
	nop			;4de3
	in a,(000h)		;4de4   ; lee un byte
	ld (de),a			;4de6   ; lo deja en DE
	ei			;4de7
	ret			;4de8
rellena_vram:		; Escribe A en B bytes de la VRAM, C veces
	call escribe_vram		;4de9   ; A en la direccion HL de la VRAM
	inc hl			;4dec
	djnz rellena_vram		;4ded   ; B bytes
	dec c			;4def   ; C veces
	jr nz,rellena_vram		;4df0
	ret			;4df2

; ----------------------------------------------------------------------
; DATOS puertos_datos_no: Las 27 instrucciones "out (n),a" a las que hay que
;   poner el puerto de datos
;   0x4df3..0x4e29  (54 bytes)
DATA_puertos_datos_no:
	defw 04dc3h,0527bh,05280h,05287h,0528eh,05292h,05297h,0529bh,0529fh	; 4df3
	defw 04dd3h,07adch,062aah,062aeh,062b2h,062b6h,062bah,062beh,062c2h	; 4e05
	defw 062c6h,062d8h,062dch,062e0h,062e4h,062e8h,062ech,062f0h,062f4h	; 4e17

; ----------------------------------------------------------------------
; DATOS puertos_mandos_no: Las 12 que van al puerto de mandos
;   0x4e29..0x4e41  (24 bytes)
DATA_puertos_mandos_no:
	defw 04dbbh,04dc0h,04dd8h,04dddh,04d86h,04d8bh	; 4e29
	defw 04dc9h,04dd0h,062a1h,062a6h,062cfh,062d4h	; 4e35

; ======================================================================
; CODIGO 0x4e41..0x52e5  (1188 bytes)
; ======================================================================


marca_jugador:		; Ilumina arriba al jugador que juega y repone los colores del fondo
	ld a,(07b55h)		;4e41   ; el que esta marcado
	ld b,a			;4e44
	ld a,(07b56h)		;4e45   ; el que juega
	ld (07b55h),a		;4e48   ; lo apunta
	cp b			;4e4b   ; es el mismo?
	jr nz,colores_casillas		;4e4c   ; si: solo los del jugador
	ld de,0672eh		;4e4e   ; los colores desde la fila 2
	ld hl,06200h		;4e51   ; la tabla de colores de la VRAM
	call pon_direccion		;4e54   ; prepara la VRAM para escribir desde HL
	ld bc,0c003h		;4e57   ; 704 casillas
	jr colores_casillas_1		;4e5a
colores_iniciales:		; Los colores de toda la pantalla
	ld hl,06000h		;4e5c   ; la tabla de colores
	ld a,0f1h		;4e5f   ; blanco sobre negro
	ld bc,0001bh		;4e61   ; todas
	call rellena_vram		;4e64   ; escribe A en B bytes de la VRAM, C veces
colores_casillas:		; Un color por casilla, repetido en sus ocho lineas
	ld de,066eeh		;4e67   ; los colores, desde la primera casilla
	ld hl,06000h		;4e6a
	call pon_direccion		;4e6d   ; prepara la VRAM para escribir desde HL
	ld bc,00003h		;4e70   ; 768 casillas
colores_casillas_1:
	ld a,(de)			;4e73   ; el mismo color en las ocho lineas
	call manda_vram		;4e74   ; el byte siguiente a la VRAM
	call manda_vram		;4e77   ; el byte siguiente a la VRAM
	call manda_vram		;4e7a   ; el byte siguiente a la VRAM
	call manda_vram		;4e7d   ; el byte siguiente a la VRAM
	call manda_vram		;4e80   ; el byte siguiente a la VRAM
	call manda_vram		;4e83   ; el byte siguiente a la VRAM
	call manda_vram		;4e86   ; el byte siguiente a la VRAM
	call manda_vram		;4e89   ; el byte siguiente a la VRAM
	inc de			;4e8c   ; la casilla siguiente
	djnz colores_casillas_1		;4e8d   ; de 256 en 256
	dec c			;4e8f
	jr nz,colores_casillas_1		;4e90
colores_jugador:		; Trece casillas de las dos filas de arriba, en otro color, para el jugador que juega
	ld a,(07b56h)		;4e92   ; cual juega
	ld hl,06000h		;4e95
	and a			;4e98   ; el 1, por la izquierda
	jr nz,colores_jugador_1		;4e99
	ld hl,06098h		;4e9b   ; el 2, desde la casilla 19
colores_jugador_1:
	ld de,00100h		;4e9e   ; a la fila siguiente
	ld c,002h		;4ea1   ; dos filas
colores_jugador_2:
	ld b,068h		;4ea3   ; trece casillas de ocho lineas
	call pon_direccion		;4ea5   ; prepara la VRAM para escribir desde HL
	ld a,041h		;4ea8   ; azul claro sobre negro
colores_jugador_3:
	call manda_vram		;4eaa   ; el byte siguiente a la VRAM
	djnz colores_jugador_3		;4ead
	add hl,de			;4eaf
	dec c			;4eb0
	jr nz,colores_jugador_2		;4eb1
	ret			;4eb3
pinta_marcador:		; Las dos filas de arriba, que no pasan por el lienzo
	ld ix,0b246h		;4eb4   ; la fila de arriba
	ld hl,04000h		;4eb8
	call pinta_marcador_fila		;4ebb   ; una fila de 32 casillas desde un dibujo por lineas
	ld ix,0b346h		;4ebe   ; la segunda
	ld hl,04100h		;4ec2
pinta_marcador_fila:		; Una fila de 32 casillas desde un dibujo por lineas
	ld b,020h		;4ec5
	call pon_direccion		;4ec7   ; prepara la VRAM para escribir desde HL
pinta_marcador_fila_1:
	ld a,(ix-080h)		;4eca   ; un byte de cada linea, de arriba abajo
	call manda_vram		;4ecd   ; el byte siguiente a la VRAM
	ld a,(ix-060h)		;4ed0
	call manda_vram		;4ed3   ; el byte siguiente a la VRAM
	ld a,(ix-040h)		;4ed6
	call manda_vram		;4ed9   ; el byte siguiente a la VRAM
	ld a,(ix-020h)		;4edc
	call manda_vram		;4edf   ; el byte siguiente a la VRAM
	ld a,(ix+000h)		;4ee2
	call manda_vram		;4ee5   ; el byte siguiente a la VRAM
	ld a,(ix+020h)		;4ee8
	call manda_vram		;4eeb   ; el byte siguiente a la VRAM
	ld a,(ix+040h)		;4eee
	call manda_vram		;4ef1   ; el byte siguiente a la VRAM
	ld a,(ix+060h)		;4ef4
	call manda_vram		;4ef7   ; el byte siguiente a la VRAM
	inc ix		;4efa   ; la casilla siguiente
	djnz pinta_marcador_fila_1		;4efc
	ei			;4efe
	ret			;4eff
borra_marcador:		; Borra las dos filas de arriba
	ld hl,04000h		;4f00   ; el principio de la pantalla
	call pon_direccion		;4f03   ; prepara la VRAM para escribir desde HL
	xor a			;4f06   ; a cero
	ld bc,00002h		;4f07   ; 512 bytes
borra_marcador_1:
	call manda_vram		;4f0a   ; el byte siguiente a la VRAM
	djnz borra_marcador_1		;4f0d
	dec c			;4f0f
	jr nz,borra_marcador_1		;4f10
	ei			;4f12
	ret			;4f13
espera_3:		; Espera a que pasen tres interrupciones desde la ultima vez
	ld a,(0bf03h)		;4f14   ; las que han pasado
	cp 003h		;4f17   ; tres
	jr c,espera_3		;4f19   ; todavia no
	xor a			;4f1b   ; empieza la cuenta otra vez
	ld (0bf03h),a		;4f1c   ; guarda las interrupciones que han pasado
	ret			;4f1f
vuelca_todo:		; El lienzo entero a la pantalla
	call espera_3		;4f20   ; al ritmo del juego
	xor a			;4f23
	ld (0bf03h),a		;4f24   ; guarda las interrupciones que han pasado
	jp vuelca_lienzo		;4f27   ; de 0xC200 a 0xD7FF, a la VRAM 0x0200
vuelca_cambios:		; Solo los rectangulos tocados: los de antes y los de ahora
	call espera_3		;4f2a   ; espera a que pasen tres interrupciones desde la ultima vez
	xor a			;4f2d
	ld (0bf03h),a		;4f2e   ; guarda las interrupciones que han pasado
	ld a,(0b5c7h)		;4f31   ; los rectangulos de antes, para borrar
	ld hl,(0b5c5h)		;4f34   ; donde acaban los de la vuelta anterior
	call vuelca_lista		;4f37   ; los A rectangulos que acaban en HL
	ld a,(0b538h)		;4f3a   ; los de ahora
	ld hl,(0b536h)		;4f3d   ; donde se apunta el siguiente rectangulo
vuelca_lista:		; Los A rectangulos que acaban en HL
	and a			;4f40   ; ninguno?
	ret z			;4f41
	di			;4f42
vuelca_rectangulo:
	push af			;4f43   ; los que quedan
	ld de,0fffch		;4f44   ; cuatro bytes hacia atras: se empieza por el ultimo
	add hl,de			;4f47
	push hl			;4f48
	ld c,(hl)			;4f49   ; su x
	inc hl			;4f4a
	ld b,(hl)			;4f4b   ; su altura
	inc hl			;4f4c
	ld a,(hl)			;4f4d   ; su ancho
	srl a		;4f4e   ; en casillas
	ld (04f7fh),a		;4f50   ; a la instruccion que las cuenta
	ld e,a			;4f53
	ld a,b			;4f54   ; la x de la izquierda
	inc a			;4f55
	add a,(hl)			;4f56
	rra			;4f57   ; mas el ancho
	sub e			;4f58   ; en casillas
	ld (04f9dh),a		;4f59   ; a la instruccion de 0x4F9D
	inc hl			;4f5c
	ld a,(hl)			;4f5d
	ld d,a			;4f5e   ; su alto
	and 0f8h		;4f5f
	ld b,a			;4f61   ; la fila de casillas donde empieza
	ld a,c			;4f62
	add a,d			;4f63
	add a,007h		;4f64   ; hasta donde llega
	sub b			;4f66
	srl a		;4f67   ; en filas de casillas
	srl a		;4f69
	srl a		;4f6b
	ld (04f92h),a		;4f6d   ; a la instruccion que las cuenta
	ld a,b			;4f70   ; la primera fila
	srl a		;4f71
	rra			;4f73
	rra			;4f74
	cp 002h		;4f75   ; las dos del marcador no se tocan
	jr nc,vuelca_rectangulo_1		;4f77
	ld a,002h		;4f79
vuelca_rectangulo_1:
	add a,0c0h		;4f7b   ; el lienzo empieza en 0xC000
	ld d,a			;4f7d
	ld e,000h		;4f7e
	add a,080h		;4f80   ; y la VRAM, en 0x4000 para escribir
	ld h,a			;4f82
	ld a,e			;4f83   ; la columna, por ocho
	add a,a			;4f84
	add a,a			;4f85
	add a,a			;4f86
	ld l,a			;4f87
	defb 0ddh,062h	;ld ixh,d		;4f88
	defb 0ddh,06bh	;ld ixl,e		;4f8a
	ld de,00080h		;4f8c   ; a mitad de las ocho lineas, para llegar con IX a todas
	add ix,de		;4f8f
	ld a,000h		;4f91   ; las filas; el numero lo pone 0x4F6D
vuelca_fila:
	ex af,af'			;4f93
	push ix		;4f94
	ld a,l			;4f96
	out (099h),a		;4f97   ; la direccion en la VRAM
	ld a,h			;4f99
	out (099h),a		;4f9a   ; la direccion de la VRAM
	ld b,000h		;4f9c
vuelca_casilla:
	ld a,(ix-080h)		;4f9e   ; las ocho lineas de la casilla
	out (098h),a		;4fa1   ; a la VRAM
	ld a,(ix-060h)		;4fa3
	out (098h),a		;4fa6   ; a la VRAM
	ld a,(ix-040h)		;4fa8
	out (098h),a		;4fab   ; a la VRAM
	ld a,(ix-020h)		;4fad
	out (098h),a		;4fb0   ; a la VRAM
	ld a,(ix+000h)		;4fb2
	out (098h),a		;4fb5   ; a la VRAM
	ld a,(ix+020h)		;4fb7
	out (098h),a		;4fba   ; a la VRAM
	ld a,(ix+040h)		;4fbc
	out (098h),a		;4fbf   ; a la VRAM
	ld a,(ix+060h)		;4fc1
	out (098h),a		;4fc4   ; a la VRAM
	defb 0ddh,02ch	;inc ixl		;4fc6   ; la casilla de al lado
	djnz vuelca_casilla		;4fc8
	pop ix		;4fca
	inc h			;4fcc   ; la fila siguiente, en la VRAM y en el lienzo
	defb 0ddh,024h	;inc ixh		;4fcd
	ex af,af'			;4fcf
	dec a			;4fd0   ; quedan filas?
	jr nz,vuelca_fila		;4fd1
	pop hl			;4fd3
	pop af			;4fd4
	dec a			;4fd5   ; quedan rectangulos?
	jp nz,vuelca_rectangulo		;4fd6
	ei			;4fd9
	ret			;4fda

; ----------------------------------------------------------------------
; ----- EL LIENZO ENTERO -----
; Deja puestos ocho punteros, uno por linea de la casilla, y manda la fila de 32 casillas. Va desenrollado: una vez por cada una de las 22 filas.
; ----------------------------------------------------------------------
vuelca_lienzo:		; De 0xC200 a 0xD7FF, a la VRAM 0x0200
	ld hl,04200h		;4fdb   ; la VRAM, desde la fila 2
	call pon_direccion		;4fde   ; prepara la VRAM para escribir desde HL
	ld bc,0c2a0h		;4fe1   ; las lineas 6, 7 y 8
	ld de,0c2c0h		;4fe4
	ld hl,0c2e0h		;4fe7
	exx			;4fea
	ld bc,0c200h		;4feb   ; las cinco primeras
	ld de,0c220h		;4fee
	ld ix,0c240h		;4ff1
	ld iy,0c260h		;4ff5
	ld hl,0c280h		;4ff9
	call vuelca_32		;4ffc   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0c3a0h		;4fff
	ld de,0c3c0h		;5002
	ld hl,0c3e0h		;5005
	exx			;5008
	ld bc,0c300h		;5009
	ld de,0c320h		;500c
	ld ix,0c340h		;500f
	ld iy,0c360h		;5013
	ld hl,0c380h		;5017
	call vuelca_32		;501a   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0c4a0h		;501d
	ld de,0c4c0h		;5020
	ld hl,0c4e0h		;5023
	exx			;5026
	ld bc,0c400h		;5027
	ld de,0c420h		;502a
	ld ix,0c440h		;502d
	ld iy,0c460h		;5031
	ld hl,0c480h		;5035
	call vuelca_32		;5038   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0c5a0h		;503b
	ld de,0c5c0h		;503e
	ld hl,0c5e0h		;5041
	exx			;5044
	ld bc,0c500h		;5045
	ld de,0c520h		;5048
	ld ix,0c540h		;504b
	ld iy,0c560h		;504f
	ld hl,0c580h		;5053
	call vuelca_32		;5056   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0c6a0h		;5059
	ld de,0c6c0h		;505c
	ld hl,0c6e0h		;505f
	exx			;5062
	ld bc,0c600h		;5063
	ld de,0c620h		;5066
	ld ix,0c640h		;5069
	ld iy,0c660h		;506d
	ld hl,0c680h		;5071
	call vuelca_32		;5074   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0c7a0h		;5077
	ld de,0c7c0h		;507a
	ld hl,0c7e0h		;507d
	exx			;5080
	ld bc,0c700h		;5081
	ld de,0c720h		;5084
	ld ix,0c740h		;5087
	ld iy,0c760h		;508b
	ld hl,0c780h		;508f
	call vuelca_32		;5092   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0c8a0h		;5095
	ld de,0c8c0h		;5098
	ld hl,0c8e0h		;509b
	exx			;509e
	ld bc,0c800h		;509f
	ld de,0c820h		;50a2
	ld ix,0c840h		;50a5
	ld iy,0c860h		;50a9
	ld hl,0c880h		;50ad
	call vuelca_32		;50b0   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0c9a0h		;50b3
	ld de,0c9c0h		;50b6
	ld hl,0c9e0h		;50b9
	exx			;50bc
	ld bc,0c900h		;50bd
	ld de,0c920h		;50c0
	ld ix,0c940h		;50c3
	ld iy,0c960h		;50c7
	ld hl,0c980h		;50cb
	call vuelca_32		;50ce   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0caa0h		;50d1
	ld de,0cac0h		;50d4
	ld hl,0cae0h		;50d7
	exx			;50da
	ld bc,0ca00h		;50db
	ld de,0ca20h		;50de
	ld ix,0ca40h		;50e1
	ld iy,0ca60h		;50e5
	ld hl,0ca80h		;50e9
	call vuelca_32		;50ec   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0cba0h		;50ef
	ld de,0cbc0h		;50f2
	ld hl,0cbe0h		;50f5
	exx			;50f8
	ld bc,0cb00h		;50f9
	ld de,0cb20h		;50fc
	ld ix,0cb40h		;50ff
	ld iy,0cb60h		;5103
	ld hl,0cb80h		;5107
	call vuelca_32		;510a   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0cca0h		;510d
	ld de,0ccc0h		;5110
	ld hl,0cce0h		;5113
	exx			;5116
	ld bc,0cc00h		;5117
	ld de,0cc20h		;511a
	ld ix,0cc40h		;511d
	ld iy,0cc60h		;5121
	ld hl,0cc80h		;5125
	call vuelca_32		;5128   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0cda0h		;512b
	ld de,0cdc0h		;512e
	ld hl,0cde0h		;5131
	exx			;5134
	ld bc,0cd00h		;5135
	ld de,0cd20h		;5138
	ld ix,0cd40h		;513b
	ld iy,0cd60h		;513f
	ld hl,0cd80h		;5143
	call vuelca_32		;5146   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0cea0h		;5149
	ld de,0cec0h		;514c
	ld hl,0cee0h		;514f
	exx			;5152
	ld bc,0ce00h		;5153
	ld de,0ce20h		;5156
	ld ix,0ce40h		;5159
	ld iy,0ce60h		;515d
	ld hl,0ce80h		;5161
	call vuelca_32		;5164   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0cfa0h		;5167
	ld de,0cfc0h		;516a
	ld hl,0cfe0h		;516d
	exx			;5170
	ld bc,0cf00h		;5171
	ld de,0cf20h		;5174
	ld ix,0cf40h		;5177
	ld iy,0cf60h		;517b
	ld hl,0cf80h		;517f
	call vuelca_32		;5182   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0d0a0h		;5185
	ld de,0d0c0h		;5188
	ld hl,0d0e0h		;518b
	exx			;518e
	ld bc,0d000h		;518f
	ld de,0d020h		;5192
	ld ix,0d040h		;5195
	ld iy,0d060h		;5199
	ld hl,0d080h		;519d
	call vuelca_32		;51a0   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0d1a0h		;51a3
	ld de,0d1c0h		;51a6
	ld hl,0d1e0h		;51a9
	exx			;51ac
	ld bc,0d100h		;51ad
	ld de,0d120h		;51b0
	ld ix,0d140h		;51b3
	ld iy,0d160h		;51b7
	ld hl,0d180h		;51bb
	call vuelca_32		;51be   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0d2a0h		;51c1
	ld de,0d2c0h		;51c4
	ld hl,0d2e0h		;51c7
	exx			;51ca
	ld bc,0d200h		;51cb
	ld de,0d220h		;51ce
	ld ix,0d240h		;51d1
	ld iy,0d260h		;51d5
	ld hl,0d280h		;51d9
	call vuelca_32		;51dc   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0d3a0h		;51df
	ld de,0d3c0h		;51e2
	ld hl,0d3e0h		;51e5
	exx			;51e8
	ld bc,0d300h		;51e9
	ld de,0d320h		;51ec
	ld ix,0d340h		;51ef
	ld iy,0d360h		;51f3
	ld hl,0d380h		;51f7
	call vuelca_32		;51fa   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0d4a0h		;51fd
	ld de,0d4c0h		;5200
	ld hl,0d4e0h		;5203
	exx			;5206
	ld bc,0d400h		;5207
	ld de,0d420h		;520a
	ld ix,0d440h		;520d
	ld iy,0d460h		;5211
	ld hl,0d480h		;5215
	call vuelca_32		;5218   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0d5a0h		;521b
	ld de,0d5c0h		;521e
	ld hl,0d5e0h		;5221
	exx			;5224
	ld bc,0d500h		;5225
	ld de,0d520h		;5228
	ld ix,0d540h		;522b
	ld iy,0d560h		;522f
	ld hl,0d580h		;5233
	call vuelca_32		;5236   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0d6a0h		;5239
	ld de,0d6c0h		;523c
	ld hl,0d6e0h		;523f
	exx			;5242
	ld bc,0d600h		;5243
	ld de,0d620h		;5246
	ld ix,0d640h		;5249
	ld iy,0d660h		;524d
	ld hl,0d680h		;5251
	call vuelca_32		;5254   ; una fila de 32 casillas, con un puntero por linea
	ld bc,0d7a0h		;5257
	ld de,0d7c0h		;525a
	ld hl,0d7e0h		;525d
	exx			;5260
	ld bc,0d700h		;5261
	ld de,0d720h		;5264
	ld ix,0d740h		;5267
	ld iy,0d760h		;526b
	ld hl,0d780h		;526f
	call vuelca_32		;5272   ; una fila de 32 casillas, con un puntero por linea
	jp enciende_pantalla		;5275   ; enciende la pantalla
vuelca_32:		; Una fila de 32 casillas, con un puntero por linea
	di			;5278   ; las interrupciones, quietas mientras se vuelca
vuelca_32_bucle:
	ld a,(bc)			;5279   ; una casilla entera: ocho lineas
	out (000h),a		;527a   ; el puerto lo pone el arranque
	inc c			;527c
	ld a,(de)			;527d
	inc e			;527e
	out (000h),a		;527f   ; el puerto lo pone el arranque
	ld a,(ix+000h)		;5281
	defb 0ddh,02ch	;inc ixl		;5284
	out (000h),a		;5286   ; el puerto lo pone el arranque
	ld a,(iy+000h)		;5288
	defb 0fdh,02ch	;inc iyl		;528b
	out (000h),a		;528d   ; el puerto lo pone el arranque
	ld a,(hl)			;528f
	inc l			;5290
	out (000h),a		;5291   ; el puerto lo pone el arranque
	exx			;5293
	ld a,(bc)			;5294
	inc c			;5295
	out (000h),a		;5296   ; el puerto lo pone el arranque
	ld a,(de)			;5298
	inc e			;5299
	out (000h),a		;529a   ; el puerto lo pone el arranque
	ld a,(hl)			;529c
	inc l			;529d
	out (000h),a		;529e   ; el puerto lo pone el arranque
	exx			;52a0   ; hasta que una de las direcciones acaba en 00
	jp nz,vuelca_32_bucle		;52a1
	exx			;52a4
	ei			;52a5
	ret			;52a6

; ----------------------------------------------------------------------
; ===== LOS MANDOS =====
; ----------------------------------------------------------------------
lee_teclado:		; Las nueve filas del teclado y las dos palancas. Lo hace la interrupcion
	ld hl,05357h		;52a7   ; donde se dejan
	xor a			;52aa   ; la fila 0
lee_teclado_1:
	push af			;52ab
	call 00141h		;52ac   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT: una fila del teclado
	di			;52af
	ld (hl),a			;52b0   ; la apunta
	inc hl			;52b1
	pop af			;52b2
	inc a			;52b3   ; la siguiente
	cp 009h		;52b4   ; nueve
	jr c,lee_teclado_1		;52b6
	ld a,001h		;52b8   ; la palanca 1
	ld (052d7h),a		;52ba   ; a la instruccion de 0x52D6
	call lee_palanca		;52bd   ; una palanca, traducida a bits como los de una fila del teclado
	ld a,003h		;52c0   ; la palanca 2
	ld (052d7h),a		;52c2
	dec a			;52c5
lee_palanca:		; Una palanca, traducida a bits como los de una fila del teclado
	push hl			;52c6
	call 000d5h		;52c7   ; BIOS GTSTCK - Returns the joystick status | GTSTCK: la direccion
	di			;52ca
	ld hl,052e5h		;52cb
	ld e,a			;52ce   ; de direccion a bits
	ld d,000h		;52cf
	add hl,de			;52d1
	ld a,(hl)			;52d2
	pop hl			;52d3
	ld (hl),a			;52d4
	push hl			;52d5
	ld a,000h		;52d6   ; el numero lo pone 0x52BA
	call 000d8h		;52d8   ; BIOS GTTRIG - Returns current trigger status | GTTRIG: el boton
	di			;52db
	pop hl			;52dc
	cp 0ffh		;52dd   ; apretado?
	jr nz,lee_palanca_1		;52df
	res 0,(hl)		;52e1   ; el bit 0, a cero
lee_palanca_1:
	inc hl			;52e3
	ret			;52e4

; ----------------------------------------------------------------------
; DATOS palanca_a_bits: Lo que vale cada una de las ocho direcciones: bit 4
;   izquierda, bit 5 arriba, bit 6 abajo, bit 7 derecha
;   0x52e5..0x52ee  (9 bytes)
DATA_palanca_a_bits:
	defb 0ffh,0dfh,05fh,07fh,03fh,0bfh,0afh,0efh,0cfh	; 52e5  .._.?....

; ======================================================================
; CODIGO 0x52ee..0x5357  (105 bytes)
; ======================================================================


tecla_pulsada:		; Devuelve el caracter de la tecla pulsada; Z, ninguna
	push bc			;52ee
	ld hl,0535fh		;52ef   ; la ultima fila del teclado
	ld b,009h		;52f2   ; nueve
tecla_pulsada_1:
	ld a,(hl)			;52f4
	cp 0ffh		;52f5   ; algo pulsado?
	jr nz,tecla_pulsada_2		;52f7   ; si
	dec hl			;52f9   ; la fila de arriba
	djnz tecla_pulsada_1		;52fa
	xor a			;52fc   ; ninguna
	jr tecla_pulsada_5		;52fd
tecla_pulsada_2:
	ld c,000h		;52ff   ; la columna
tecla_pulsada_3:
	rrca			;5301   ; busca el bit a cero
	jr nc,tecla_pulsada_4		;5302
	inc c			;5304
	jr tecla_pulsada_3		;5305
tecla_pulsada_4:
	ld a,b			;5307   ; la fila, contando desde 0
	dec a			;5308   ; por ocho
	add a,a			;5309
	add a,a			;530a
	add a,a			;530b
	or c			;530c   ; mas la columna
	ld c,a			;530d
	ld b,000h		;530e
	ld hl,05446h		;5310   ; el caracter que le toca
	add hl,bc			;5313
	ld a,(hl)			;5314
tecla_pulsada_5:
	pop bc			;5315
	ret			;5316
nada_pulsado:		; Z si no hay nada pulsado
	push hl			;5317
	push bc			;5318
	ld hl,05357h		;5319   ; el teclado y las palancas, como se han leido
	ld b,00bh		;531c   ; teclado y palancas, once bytes
	ld a,0ffh		;531e
nada_pulsado_1:
	and (hl)			;5320   ; todos juntos
	inc hl			;5321
	djnz nada_pulsado_1		;5322
	pop bc			;5324
	pop hl			;5325
	inc a			;5326   ; 0xFF y uno mas: cero
	ret			;5327
traduce_mandos:		; HALT y ABORT, y los cuatro mandos del jugador que juega
	ld hl,05366h		;5328   ; la tabla de mandos
	ld de,0537ah		;532b   ; la tecla HALT; 0, pulsada
	ld b,053h		;532e   ; las lecturas estan en 0x5357
	ld a,004h		;5330   ; cuatro mandos
	call traduce_grupo		;5332   ; A mandos
	ld de,0537ch		;5335   ; izquierda; 0, pulsada
	ld a,(07b56h)		;5338   ; quien juega
	ld hl,(05362h)		;533b   ; los del jugador 1
	and a			;533e
	jr z,traduce_mandos_1		;533f
	ld hl,(05364h)		;5341   ; los del jugador 2
traduce_mandos_1:
	ld a,004h		;5344
traduce_grupo:		; A mandos: fila y mascara en HL, resultado en DE
	ex af,af'			;5346   ; los que quedan
	ld a,(hl)			;5347   ; la fila
	inc hl			;5348
	add a,057h		;5349   ; su lectura
	ld c,a			;534b
	ld a,(bc)			;534c
	and (hl)			;534d   ; con su mascara
	inc hl			;534e
	ld (de),a			;534f   ; 0, pulsado
	inc de			;5350
	ex af,af'			;5351
	dec a			;5352
	jp nz,traduce_grupo		;5353
	ret			;5356

; ----------------------------------------------------------------------
; DATOS filas_teclado: Las nueve filas del teclado y las dos palancas; un 0,
;   pulsada
;   0x5357..0x5362  (11 bytes)
DATA_filas_teclado:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5357  ...........

; ----------------------------------------------------------------------
; DATOS mandos_de: Donde estan los mandos de cada jugador
;   0x5362..0x5366  (4 bytes)
DATA_mandos_de:
	defw 0536ah,0536ah	; 5362  -> DATA_mandos_teclado DATA_mandos_teclado

; ----------------------------------------------------------------------
; DATOS mandos_generales: HALT (H) y ABORT (ESC): fila y mascara
;   0x5366..0x536a  (4 bytes)
DATA_mandos_generales:
	defb 003h,020h	; 5366
	defb 007h,004h	; 5368

; ----------------------------------------------------------------------
; DATOS mandos_teclado: Izquierda (O), derecha (P), escudo (A) y disparo (la
;   barra)
;   0x536a..0x5372  (8 bytes)
DATA_mandos_teclado:
	defb 004h,010h	; 536a
	defb 004h,020h	; 536c
	defb 002h,040h	; 536e
	defb 008h,001h	; 5370

; ----------------------------------------------------------------------
; DATOS mandos_palanca: Lo mismo, en la fila 9: la palanca 1
;   0x5372..0x537a  (8 bytes)
DATA_mandos_palanca:
	defb 009h,010h	; 5372
	defb 009h,080h	; 5374
	defb 009h,040h	; 5376
	defb 009h,001h	; 5378

; ----------------------------------------------------------------------
; DATOS mandos_ahora: HALT, ABORT, izquierda, derecha, escudo y disparo; un 0,
;   pulsado
;   0x537a..0x5381  (7 bytes)
DATA_mandos_ahora:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 537a

; ======================================================================
; CODIGO 0x5381..0x5446  (197 bytes)
; ======================================================================


redefine_teclas:		; Pide las teclas una a una
	ld a,(06552h)		;5381   ; los mandos elegidos
	ld de,05366h		;5384   ; donde se apuntan
	ld hl,06584h		;5387   ; "HALT"
	ld b,002h		;538a   ; dos teclas: HALT y ABORT
	cp 001h		;538c   ; con la palanca, solo esas
	jr z,redefine_una		;538e
	jr c,redefine_teclas_1		;5390   ; con el teclado, las seis
	cp 002h		;5392   ; en KEYS:JOY, solo dos
	jr z,redefine_una		;5394
	ld a,(06541h)		;5396   ; en JOYS:KEY, segun los jugadores
	and a			;5399
	jr nz,redefine_una		;539a
redefine_teclas_1:
	ld b,006h		;539c   ; las seis
redefine_una:
	push bc			;539e
	push de			;539f
	call escribe_pantalla		;53a0   ; el lienzo a la pantalla, los colores y un texto
	push hl			;53a3   ; y queda en el texto siguiente
redefine_espera_suelta:
	call nada_pulsado		;53a4   ; espera a que no haya nada pulsado
	jr nz,redefine_espera_suelta		;53a7
redefine_busca:
	ld b,009h		;53a9   ; nueve filas
	ld hl,05357h		;53ab   ; el teclado y las palancas, como se han leido
redefine_busca_1:
	ld a,(hl)			;53ae   ; una fila
	cpl			;53af
	and a			;53b0
	jr z,redefine_busca_3		;53b1   ; nada: la siguiente
	ld e,a			;53b3   ; el bit pulsado
redefine_busca_2:
	srl a		;53b4   ; busca si hay uno solo
	jr nc,redefine_busca_2		;53b6
	jr nz,redefine_busca_3		;53b8
	ld a,009h		;53ba   ; mas de uno: no vale
	sub b			;53bc   ; la fila
	pop bc			;53bd
	pop hl			;53be
	ld (hl),a			;53bf
	inc hl			;53c0
	ld (hl),e			;53c1   ; apunta la fila
	inc hl			;53c2
	ex de,hl			;53c3   ; y la mascara
	ld h,b			;53c4
	ld l,c			;53c5   ; el efecto 0x1A
	ld a,01ah		;53c6
	call pide_efecto		;53c8   ; pide el efecto A
	pop bc			;53cb   ; otra tecla
	djnz redefine_una		;53cc
	ld hl,00000h		;53ce   ; la espera del menu, a cero
	ld (05562h),hl		;53d1   ; guarda la espera del menu
	ld hl,06407h		;53d4   ; y el menu otra vez
	jp escribe_pantalla		;53d7   ; el lienzo a la pantalla, los colores y un texto
redefine_busca_3:
	inc hl			;53da   ; la fila siguiente
	djnz redefine_busca_1		;53db
	jr redefine_busca		;53dd
entra_en_tabla:		; Busca el puesto de los puntos en la tabla de records y le hace sitio
	ld hl,065e7h		;53df   ; las cifras del primer record
	ld c,00ah		;53e2   ; diez
entra_en_tabla_1:
	push hl			;53e4
	ld de,06324h		;53e5   ; los puntos
	ld b,006h		;53e8   ; seis cifras
entra_en_tabla_2:
	ld a,(de)			;53ea
	cp (hl)			;53eb
	jr c,entra_en_tabla_3		;53ec   ; el record es menor: este es el sitio
	jr nz,entra_en_tabla_sitio		;53ee   ; es mayor: al siguiente
	inc de			;53f0
	inc hl			;53f1
	djnz entra_en_tabla_2		;53f2
entra_en_tabla_3:
	pop hl			;53f4
	ld de,00010h		;53f5   ; el record siguiente, 16 bytes despues
	add hl,de			;53f8
	dec c			;53f9
	jr nz,entra_en_tabla_1		;53fa
	ret			;53fc   ; no entra
entra_en_tabla_sitio:
	pop hl			;53fd
	push bc			;53fe
	pop bc			;53ff
	ld hl,0666ch		;5400   ; el ultimo record
	ld de,0667ch		;5403   ; una linea mas abajo
	ld a,c			;5406
entra_en_tabla_sitio_1:
	dec a			;5407   ; cuantos hay que bajar
	jr z,entra_en_tabla_sitio_2		;5408
	ld bc,00010h		;540a   ; una linea
	lddr		;540d
	jr entra_en_tabla_sitio_1		;540f
entra_en_tabla_sitio_2:
	inc hl			;5411
	ld (ix+000h),l		;5412   ; donde empieza
	ld (ix+001h),h		;5415   ; lo apunta para pedir el nombre
	inc hl			;5418
	inc hl			;5419
	inc hl			;541a
	ld b,006h		;541b   ; seis letras
entra_en_tabla_sitio_3:
	ld (hl),03ah		;541d   ; en blanco
	inc hl			;541f
	djnz entra_en_tabla_sitio_3		;5420
	inc hl			;5422
	ex de,hl			;5423
	ld hl,06324h		;5424   ; los puntos
	ld bc,00006h		;5427   ; seis cifras
	ldir		;542a   ; copia 6 bytes
	ret			;542c
azar:		; Un numero al azar en HL
	push de			;542d
	ld hl,(0bf01h)		;542e   ; el anterior
	ld a,r		;5431   ; el registro R
	add a,l			;5433
	ld l,a			;5434
	xor h			;5435
	ld h,a			;5436
	ld d,h			;5437
	ld e,l			;5438
	add hl,hl			;5439   ; por cinco
	add hl,hl			;543a
	add hl,de			;543b
	add hl,hl			;543c
	add hl,hl			;543d
	add hl,hl			;543e
	add hl,de			;543f
	ld (0bf01h),hl		;5440   ; guarda el numero al azar
	ld a,l			;5443   ; lo guarda para la proxima
	pop de			;5444
	ret			;5445

; ----------------------------------------------------------------------
; DATOS letras_teclas: El caracter de cada tecla, ocho por fila; "x", las que
;   no se pueden usar
;   0x5446..0x548a  (68 bytes)
DATA_letras_teclas:
	defb 030h,031h,032h,033h,034h,035h,036h,037h	; 5446  01234567
	defb 038h,039h,02dh,03dh,05ch,028h,029h,03ah	; 544e  89-=\():
	defb 027h,03bh,02ch,02eh,02fh,02fh,041h,042h	; 5456  ';,.//AB
	defb 043h,044h,045h,046h,047h,048h,049h,04ah	; 545e  CDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h	; 5466  KLMNOPQR
	defb 053h,054h,055h,056h,057h,058h,059h,05ah	; 546e  STUVWXYZ
	defb 078h,078h,078h,078h,078h,078h,078h,078h	; 5476  xxxxxxxx
	defb 078h,078h,078h,078h,078h,00ch,078h,00dh	; 547e  xxxxx.x.
	defb 020h,078h,078h,00ch	; 5486

; ----------------------------------------------------------------------
; DATOS cursor: La columna (en medias casillas) y la fila donde se escribe
;   0x548a..0x548c  (2 bytes)
DATA_cursor:
	defb 000h,000h	; 548a

; ----------------------------------------------------------------------
; DATOS jugadores: Los jugadores menos uno
;   0x548c..0x548d  (1 bytes)
DATA_jugadores:
	defb 001h	; 548c

; ======================================================================
; CODIGO 0x548d..0x5562  (213 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL MENU =====
; ----------------------------------------------------------------------
empieza_programa:		; Prepara el fondo una sola vez
	call fondo_a_direcciones		;548d   ; cambia cada numero de casilla por la direccion de su dibujo
	call vacia_rectangulos		;5490   ; vacia las dos listas de rectangulos
menu:		; El menu
	call pinta_fondo		;5493   ; el fondo entero en el lienzo
	call marca_jugador		;5496   ; ilumina arriba al jugador que juega y repone los colores del fondo
	call vuelca_todo		;5499   ; el lienzo entero a la pantalla
	call borra_marcador		;549c   ; borra las dos filas de arriba
	ld hl,06407h		;549f   ; el texto del menu
	call escribe		;54a2   ; escribe un texto, directamente en la VRAM
	ld hl,00000h		;54a5
	ld (05562h),hl		;54a8   ; guarda la espera del menu
menu_bucle:		; Aqui espera una tecla
	ld a,(08a87h)		;54ab   ; suena ya?
	and a			;54ae
	jr nz,menu_bucle_1		;54af
	ld bc,00000h		;54b1   ; la musica 0, y despues la 0
	call empieza_musica		;54b4   ; empieza la musica C, y despues la B
menu_bucle_1:
	call tecla_pulsada		;54b7   ; devuelve el caracter de la tecla pulsada
	cp 031h		;54ba   ; "1"
	jp z,empieza_partida		;54bc   ; a jugar
	ld hl,06541h		;54bf   ; 1: dos jugadores
	ld de,06424h		;54c2
	ld b,002h		;54c5   ; dos opciones
	cp 032h		;54c7   ; "2": jugadores
	jr z,menu_cambia		;54c9   ; pasa a la opcion siguiente y escribe su texto en el menu
	ld hl,06552h		;54cb   ; los mandos elegidos: 0 a 3
	ld de,06433h		;54ce
	ld b,004h		;54d1
	cp 033h		;54d3   ; "3": mandos
	jr z,menu_cambia		;54d5   ; pasa a la opcion siguiente y escribe su texto en el menu
	ld hl,06573h		;54d7   ; 0: la partida, sin musica; 1: con ella
	ld de,06453h		;54da
	ld b,002h		;54dd
	cp 035h		;54df
	jr z,menu_cambia		;54e1   ; pasa a la opcion siguiente y escribe su texto en el menu
	cp 034h		;54e3   ; "5": musica
	call z,redefine_teclas		;54e5   ; pide las teclas una a una
	ld hl,(05562h)		;54e8   ; una vuelta mas sin tocar nada
	inc hl			;54eb
	ld (05562h),hl		;54ec   ; 0xB400 vueltas
	ld a,h			;54ef
	cp 0b4h		;54f0
	jr c,menu_bucle		;54f2
	ld hl,0647eh		;54f4   ; los autores
	call escribe_pantalla		;54f7   ; el lienzo a la pantalla, los colores y un texto
	ld bc,0fde8h		;54fa   ; cuanto se quedan
menu_bucle_2:
	call nada_pulsado		;54fd   ; cualquier tecla lo quita
	jr nz,menu_bucle_4		;5500
	dec bc			;5502
	ld a,b			;5503
	or c			;5504
	jr nz,menu_bucle_2		;5505
	ld hl,065ddh		;5507   ; la tabla
	call escribe_pantalla		;550a   ; el lienzo a la pantalla, los colores y un texto
	ld hl,065b8h		;550d   ; el titulo de la tabla
	call escribe		;5510   ; escribe un texto, directamente en la VRAM
	ld bc,0fde8h		;5513   ; lo mismo
menu_bucle_3:
	call nada_pulsado		;5516   ; Z si no hay nada pulsado
	jr nz,menu_bucle_4		;5519
	dec bc			;551b
	ld a,b			;551c
	or c			;551d
	jr nz,menu_bucle_3		;551e
menu_bucle_4:
	ld hl,06407h		;5520   ; y vuelta al menu
	call escribe_pantalla		;5523   ; el lienzo a la pantalla, los colores y un texto
	ld hl,00000h		;5526
	ld (05562h),hl		;5529   ; guarda la espera del menu
	jp menu_bucle		;552c   ; aqui espera una tecla
menu_cambia:		; Pasa a la opcion siguiente y escribe su texto en el menu
	ld a,(hl)			;552f   ; la opcion siguiente
	inc a			;5530
	cp b			;5531
	jr nz,menu_cambia_1		;5532   ; la ultima: a la primera
	xor a			;5534
menu_cambia_1:
	ld (hl),a			;5535   ; la apunta
	inc hl			;5536
	add a,a			;5537   ; por ocho: el sitio de su texto
	add a,a			;5538
	add a,a			;5539
	add a,l			;553a
	ld l,a			;553b
	adc a,h			;553c
	sub l			;553d
	ld h,a			;553e
	ld bc,00008h		;553f   ; ocho letras
	ldir		;5542   ; en el menu
	ld hl,06407h		;5544
	call escribe		;5547   ; escribe un texto, directamente en la VRAM
	call espera_3		;554a   ; espera un poco, para no pasar dos de una vez
	call espera_3		;554d   ; espera a que pasen tres interrupciones desde la ultima vez
	call espera_3		;5550   ; espera a que pasen tres interrupciones desde la ultima vez
	call espera_3		;5553   ; espera a que pasen tres interrupciones desde la ultima vez
	call espera_3		;5556   ; espera a que pasen tres interrupciones desde la ultima vez
	ld hl,00000h		;5559
	ld (05562h),hl		;555c   ; guarda la espera del menu
	jp menu_bucle		;555f   ; aqui espera una tecla

; ----------------------------------------------------------------------
; DATOS espera_menu: Lo que lleva sin tocarse una tecla
;   0x5562..0x5564  (2 bytes)
DATA_espera_menu:
	defb 000h,000h	; 5562

; ----------------------------------------------------------------------
; DATOS tabla_mandos: Los mandos de los dos jugadores en KEYBOARD, JOYSTICK,
;   KEYS:JOY y JOYS:KEY
;   0x5564..0x5574  (16 bytes)
DATA_tabla_mandos:
	defw 0536ah,0536ah	; 5564  -> DATA_mandos_teclado DATA_mandos_teclado
	defw 05372h,05372h	; 5568  -> DATA_mandos_palanca DATA_mandos_palanca
	defw 0536ah,05372h	; 556c  -> DATA_mandos_teclado DATA_mandos_palanca
	defw 05372h,0536ah	; 5570  -> DATA_mandos_palanca DATA_mandos_teclado

; ======================================================================
; CODIGO 0x5574..0x57fc  (648 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA PARTIDA =====
; Un nivel son seis oleadas: dos de pajaros, dos de aguilas, el MegaPhoenix y la nave nodriza. Despues sube el nivel y vuelta a empezar, sin final.
; ----------------------------------------------------------------------
empieza_partida:
	ld a,(06541h)		;5574   ; cuantos juegan
	ld (0548ch),a		;5577   ; guarda los jugadores menos uno
	ld a,(06552h)		;557a   ; los mandos elegidos
	ld hl,05564h		;557d   ; la tabla
	add a,a			;5580
	add a,a			;5581   ; cuatro bytes cada uno
	add a,l			;5582
	ld l,a			;5583
	adc a,h			;5584
	sub l			;5585
	ld h,a			;5586
	ld de,05362h		;5587   ; donde se usan
	ld bc,00004h		;558a
	ldir		;558d   ; copia 4 bytes
	ld a,(06573h)		;558f   ; sin musica?
	and a			;5592
	call z,calla_musica		;5593   ; para la musica
	call pinta_fondo		;5596   ; el fondo entero en el lienzo
	call variables_nuevas		;5599   ; las variables de una partida nueva, para los dos jugadores
	call pinta_marcador		;559c   ; las dos filas de arriba, que no pasan por el lienzo
	call presenta		;559f   ; repone el fondo y el marcador
oleada_1:		; Primera oleada de pajaros
	xor a			;55a2   ; la oleada 0
	ld (07b5ah),a		;55a3   ; guarda la oleada: 0 a 5
	call pajaros_todos		;55a6   ; los doce
	ld hl,0632bh		;55a9   ; "GET READY PLAYER"
	call letrero		;55ac   ; escribe un letrero durante veinte vueltas
	ld hl,07e87h		;55af   ; los sitios de la primera
	call juega_pajaros		;55b2   ; una oleada de pajaros, hasta que se acaban o cae la nave
	jp c,al_menu		;55b5   ; se ha dejado
	jp z,vida_perdida		;55b8   ; le han dado
	ld a,001h		;55bb   ; la oleada 1
	ld (07b5ah),a		;55bd   ; guarda la oleada: 0 a 5
	call pajaros_todos		;55c0   ; otra vez los doce
	ld hl,06341h		;55c3   ; "WELL DONE  WAVE TWO"
	call letrero		;55c6   ; escribe un letrero durante veinte vueltas
	ld hl,07e9fh		;55c9   ; los sitios de la segunda
	call juega_pajaros		;55cc   ; una oleada de pajaros, hasta que se acaban o cae la nave
	jp c,al_menu		;55cf
	jp z,vida_perdida		;55d2
	ld a,002h		;55d5   ; la oleada 2
	ld (07b5ah),a		;55d7   ; guarda la oleada: 0 a 5
	call aguilas_todas		;55da   ; las aguilas, vivas y en huevo
	ld hl,06358h		;55dd   ; "ALL RIGHT"
	call letrero		;55e0   ; escribe un letrero durante veinte vueltas
	ld hl,06365h		;55e3   ; "BEWARE OF KILLING EGGS"
	call letrero		;55e6   ; escribe un letrero durante veinte vueltas
	xor a			;55e9   ; la primera de aguilas
	call juega_aguilas		;55ea   ; una oleada de aguilas
	jp c,al_menu		;55ed
	jp z,vida_perdida		;55f0
	ld a,003h		;55f3   ; la oleada 3
	ld (07b5ah),a		;55f5   ; guarda la oleada: 0 a 5
	call aguilas_todas		;55f8   ; las aguilas, vivas y en huevo
	ld hl,06341h		;55fb   ; "WELL DONE  WAVE TWO"
	call letrero		;55fe   ; escribe un letrero durante veinte vueltas
	ld a,001h		;5601   ; la segunda
	call juega_aguilas		;5603   ; una oleada de aguilas
	jp c,al_menu		;5606
	jp z,vida_perdida		;5609
	ld a,004h		;560c   ; la oleada 4
	ld (07b5ah),a		;560e   ; guarda la oleada: 0 a 5
	ld a,010h		;5611   ; 16 puntos de energia
	ld (07b73h),a		;5613   ; guarda la energia del MegaPhoenix: 16 al empezar
	ld hl,06358h		;5616   ; "ALL RIGHT"
	call letrero		;5619   ; escribe un letrero durante veinte vueltas
	ld hl,0637fh		;561c   ; "BEWARE OF MEGAPHOENIX"
	call letrero		;561f   ; escribe un letrero durante veinte vueltas
	call juega_megaphoenix		;5622   ; el MegaPhoenix
	jp c,al_menu		;5625
	jp z,vida_perdida		;5628
	ld a,005h		;562b   ; la oleada 5
	ld (07b5ah),a		;562d   ; guarda la oleada: 0 a 5
	ld hl,06398h		;5630
	call letrero		;5633   ; "WELL DONE"
	ld hl,063a5h		;5636
	call letrero		;5639   ; cuatro sitios de pajaros
	ld hl,07eb7h		;563c
	ld (083dah),hl		;563f   ; guarda el sitio de cada pajaro en la bandada
	call juega_nave		;5642   ; la nave nodriza
	jp c,al_menu		;5645
	jp z,vida_perdida		;5648   ; hasta donde ha bajado la nave
	ld a,(0829fh)		;564b   ; menos 36
	sub 024h		;564e
	ld b,030h		;5650
premio_decenas:
	sub 00ah		;5652   ; las decenas
	jr c,premio_escribe		;5654
	inc b			;5656
	jr premio_decenas		;5657
premio_escribe:
	add a,03ah		;5659   ; las unidades
	ld (063ebh),a		;565b   ; guarda las unidades del premio, en letra
	ld a,b			;565e
	ld (063eah),a		;565f   ; guarda las decenas del premio, en letra
	call pinta_fondo		;5662   ; el fondo entero en el lienzo
premio_cuenta:		; Suma el premio de cien en cien
	call puntos_a_letras		;5665   ; los puntos
	call escribe_marcador		;5668   ; las vidas y los puntos
	ld hl,063e0h		;566b   ; "BONUS"
	call escribe		;566e   ; escribe un texto, directamente en la VRAM
	call vuelca_todo		;5671   ; el lienzo entero a la pantalla
	ld a,(063ebh)		;5674   ; una centena menos
	dec a			;5677
	cp 02fh		;5678
	jr nz,premio_cuenta_1		;567a
	ld a,(063eah)		;567c   ; las decenas
	dec a			;567f
	ld (063eah),a		;5680   ; guarda las decenas del premio, en letra
	ld a,039h		;5683   ; y a nueve
premio_cuenta_1:
	ld (063ebh),a		;5685   ; guarda las unidades del premio, en letra
	ld a,00ah		;5688   ; diez, que son cien puntos
	call suma_puntos		;568a   ; suma A a los puntos, y da una vida al llegar al tope
	ld a,019h		;568d   ; el efecto 0x19
	call pide_efecto		;568f   ; pide el efecto A
	ld a,(063eah)		;5692   ; hasta que no queda nada
	cp 02fh		;5695
	jr nz,premio_cuenta		;5697
	ld a,(063ebh)		;5699   ; las unidades del premio, en letra
	cp 039h		;569c
	jr nz,premio_cuenta		;569e
	call presenta		;56a0   ; repone el fondo y el marcador
	ld a,(07b59h)		;56a3   ; el nivel siguiente
	inc a			;56a6
	ld (07b59h),a		;56a7   ; guarda el nivel, contando desde 0
	inc a			;56aa   ; uno mas para ensenarlo
	ld b,030h		;56ab
premio_cuenta_2:
	sub 00ah		;56ad   ; las decenas
	jr c,premio_cuenta_3		;56af
	inc b			;56b1
	jr premio_cuenta_2		;56b2
premio_cuenta_3:
	add a,03ah		;56b4
	ld (06405h),a		;56b6   ; guarda las unidades del nivel, en letra
	ld a,b			;56b9
	ld (06404h),a		;56ba   ; guarda las decenas del nivel, en letra
	ld hl,063efh		;56bd   ; "PREPARE FOR LEVEL"
	call letrero		;56c0   ; escribe un letrero durante veinte vueltas
	jp oleada_1		;56c3   ; y otra vez la primera oleada
vida_perdida:		; Otra vida o se acabo; con dos jugadores, el turno pasa al otro
	ld a,(07b5bh)		;56c6   ; le quedan vidas?
	and a			;56c9
	jp p,cambia_de_jugador		;56ca   ; si
	ld hl,063c0h		;56cd   ; "BAD LUCK"
	call letrero		;56d0   ; escribe un letrero durante veinte vueltas
	ld hl,063cch		;56d3   ; "YOU ARE FINISHED"
	call letrero		;56d6   ; escribe un letrero durante veinte vueltas
cambia_de_jugador:
	ld a,(07b56h)		;56d9   ; quien juega
	ld de,07b74h		;56dc   ; donde se guarda el 1
	and a			;56df
	jr z,cambia_de_jugador_1		;56e0
	ld de,07b90h		;56e2   ; el 2
cambia_de_jugador_1:
	ld hl,07b58h		;56e5   ; lo de este jugador
	ld bc,0001ch		;56e8   ; 28 bytes
	ldir		;56eb   ; copia 28 bytes
	ld a,(07b56h)		;56ed   ; el jugador que juega: 0 o 1
	xor 001h		;56f0   ; el otro
	ld d,a			;56f2
	ld hl,07b74h		;56f3
	jr z,cambia_de_jugador_2		;56f6
	ld hl,07b90h		;56f8
cambia_de_jugador_2:
	push hl			;56fb
	ld bc,00003h		;56fc
	add hl,bc			;56ff
	ld a,(hl)			;5700
	pop hl			;5701   ; las vidas del otro
	and a			;5702
	jp m,sigue_la_oleada		;5703
	ld a,d			;5706   ; no le quedan: sigue el mismo
	ld (07b56h),a		;5707   ; el turno cambia
	ld de,07b58h		;570a   ; la clase de oleada: 0 pajaros, 1 aguilas, 2 MegaPhoenix, 3 nave
	ld bc,0001ch		;570d   ; sus 28 bytes
	ldir		;5710   ; copia 28 bytes
sigue_la_oleada:
	call presenta		;5712   ; repone el fondo y el marcador
	ld a,(07b5bh)		;5715   ; le quedan?
	and a			;5718
	jp m,se_acabo		;5719
	ld a,(07b5ah)		;571c   ; la oleada donde estaba
	rlca			;571f   ; por dos
	ld c,a			;5720
	ld b,000h		;5721
	ld hl,05800h		;5723   ; la tabla de vueltas
	add hl,bc			;5726
	ld a,(hl)			;5727
	inc hl			;5728
	ld h,(hl)			;5729
	ld l,a			;572a
	push hl			;572b   ; se vuelve alli con un ret
	ld hl,0632bh		;572c   ; "GET READY PLAYER"
	ret			;572f
se_acabo:		; La tabla de records y los nombres
	call borra_marcador		;5730   ; borra las dos filas de arriba
	ld hl,00000h		;5733
	ld (057fch),hl		;5736   ; guarda el puesto del jugador 1 en la tabla; 0, ninguno
	ld (057feh),hl		;5739   ; guarda el puesto del jugador 2 en la tabla; 0, ninguno
	ld hl,(07b79h)		;573c
	call numero_a_letras		;573f   ; los puntos del 1
	ld ix,057fch		;5742   ; el puesto del jugador 1 en la tabla; 0, ninguno
	call entra_en_tabla		;5746   ; busca el puesto de los puntos en la tabla de records y le hace sitio
	ld a,(0548ch)		;5749   ; dos jugadores?
	and a			;574c
	jr z,se_acabo_1		;574d
	ld hl,(07b95h)		;574f   ; los del 2
	call numero_a_letras		;5752   ; HL, en cinco cifras
	ld ix,057feh		;5755   ; el puesto del jugador 2 en la tabla; 0, ninguno
	call entra_en_tabla		;5759   ; busca el puesto de los puntos en la tabla de records y le hace sitio
se_acabo_1:
	ld hl,065dfh		;575c   ; la fila de cada record
	ld a,004h		;575f   ; la 4
	ld b,00ah		;5761   ; diez
	ld de,00010h		;5763
se_acabo_2:
	ld (hl),a			;5766
	add hl,de			;5767
	add a,002h		;5768   ; de dos en dos
	djnz se_acabo_2		;576a
	ld hl,(057fch)		;576c   ; los dos puestos
	ld de,(057feh)		;576f   ; el puesto del jugador 2 en la tabla; 0, ninguno
	and a			;5773
	sbc hl,de		;5774   ; el 1 por encima?
	jr c,se_acabo_3		;5776
	ld a,d			;5778
	or e			;5779
	jr z,se_acabo_3		;577a
	ld hl,(057fch)		;577c   ; el 2 lo ha empujado una linea abajo
	ld de,00010h		;577f
	add hl,de			;5782
	ld (057fch),hl		;5783   ; guarda el puesto del jugador 1 en la tabla; 0, ninguno
	ld de,0667dh		;5786   ; se ha salido de la tabla?
	and a			;5789
	sbc hl,de		;578a
	jr nz,se_acabo_3		;578c
	ld (057fch),hl		;578e   ; guarda el puesto del jugador 1 en la tabla; 0, ninguno
se_acabo_3:
	ld de,(057fch)		;5791   ; el puesto del jugador 1 en la tabla; 0, ninguno
	ld a,031h		;5795   ; "1"
	call pide_nombre		;5797   ; seis letras para la tabla de records
	ld de,(057feh)		;579a   ; el puesto del jugador 2 en la tabla; 0, ninguno
	ld a,032h		;579e   ; "2"
	call pide_nombre		;57a0   ; seis letras para la tabla de records
	jp menu		;57a3   ; al menu
pide_nombre:		; Seis letras para la tabla de records
	ld (065dch),a		;57a6   ; guarda el numero de jugador del letrero
	ld a,d			;57a9
	or e			;57aa   ; no ha entrado
	ret z			;57ab
	inc de			;57ac
	inc de			;57ad   ; detras de la situacion, el nombre
	inc de			;57ae
	push de			;57af
	call pinta_fondo		;57b0   ; el fondo entero en el lienzo
	call vuelca_todo		;57b3   ; el lienzo entero a la pantalla
	pop de			;57b6   ; ninguna letra
	ld b,000h		;57b7
pide_nombre_1:
	push bc			;57b9   ; la tabla en pantalla
	push de			;57ba
	ld hl,065c7h		;57bb
	call escribe		;57be   ; escribe un texto, directamente en la VRAM
	call espera_3		;57c1   ; espera a que pasen tres interrupciones desde la ultima vez
	pop de			;57c4
	pop bc			;57c5
pide_nombre_2:
	call tecla_pulsada		;57c6   ; espera una tecla
	jr nz,pide_nombre_2		;57c9
pide_nombre_3:
	call tecla_pulsada		;57cb   ; y que la suelten
	jr z,pide_nombre_3		;57ce
	cp 00dh		;57d0   ; RETURN: acaba
	ret z			;57d2
	cp 00ch		;57d3
	jr z,pide_nombre_5		;57d5   ; borrar
	cp 05bh		;57d7
	jr nc,pide_nombre_2		;57d9   ; mas alla de la Z, no
	cp 041h		;57db
	jr nc,pide_nombre_4		;57dd   ; de la A en adelante, vale
	cp 020h		;57df
	jr nz,pide_nombre_2		;57e1   ; espacio
	ld a,03ah		;57e3   ; el hueco
pide_nombre_4:
	ld c,a			;57e5
	ld a,b			;57e6
	cp 006h		;57e7
	jr nc,pide_nombre_2		;57e9   ; caben seis
	inc b			;57eb
	ld a,c			;57ec
	ld (de),a			;57ed   ; la pone
	inc de			;57ee
	jr pide_nombre_1		;57ef
pide_nombre_5:
	ld a,b			;57f1
	and a			;57f2
	jr z,pide_nombre_2		;57f3
	dec b			;57f5   ; atras
	dec de			;57f6
	ld a,03ah		;57f7
	ld (de),a			;57f9   ; con un hueco
	jr pide_nombre_1		;57fa

; ----------------------------------------------------------------------
; DATOS puestos: El puesto de cada jugador en la tabla de records
;   0x57fc..0x5800  (4 bytes)
DATA_puestos:
	defw 00000h,00000h	; 57fc

; ----------------------------------------------------------------------
; DATOS por_donde_seguir: Donde se vuelve a entrar en cada una de las seis
;   oleadas tras perder una vida
;   0x5800..0x580c  (12 bytes)
DATA_por_donde_seguir:
	defw 055ach,055c6h,055e6h,055feh,0561fh,05639h	; 5800

; ======================================================================
; CODIGO 0x580c..0x5aca  (702 bytes)
; ======================================================================


al_menu:
	jp menu		;580c   ; el menu
letrero:		; Escribe un letrero durante veinte vueltas
	ld (05819h),hl		;580f   ; a la instruccion de 0x5818
	call pinta_fondo		;5812   ; el fondo entero en el lienzo
	ld b,014h		;5815   ; veinte veces
letrero_1:
	push bc			;5817   ; el texto lo pone 0x580F
	ld hl,00000h		;5818
	call escribe		;581b   ; escribe un texto, directamente en la VRAM
	call vuelca_todo		;581e   ; el lienzo entero a la pantalla
	pop bc			;5821
	djnz letrero_1		;5822   ; de cincuenta en cincuenta interrupciones, mas o menos
	call marca_jugador		;5824   ; ilumina arriba al jugador que juega y repone los colores del fondo
	ret			;5827
juega_pajaros:		; Una oleada de pajaros, hasta que se acaban o cae la nave
	ld (083dah),hl		;5828   ; los sitios de esta oleada
	call prepara_oleada		;582b   ; vacia las listas y pone la nave en su sitio, con el escudo
	ld a,00ch		;582e   ; doce pajaros
	ld (07d5bh),a		;5830   ; guarda los pajaros que quedan
	xor a			;5833
	ld (07b58h),a		;5834   ; guarda la clase de oleada: 0 pajaros, 1 aguilas, 2 MegaPhoenix, 3 nave
	call pon_pajaros		;5837   ; los que quedaban
juega_pajaros_vuelta:
	call borra_lo_pintado		;583a   ; repone el fondo en los rectangulos de la vuelta anterior
	call tiros_contra_pajaros		;583d   ; los tiros contra los pajaros
	call nave_contra_pajaros		;5840   ; la nave contra los pajaros
	call mueve_escudo		;5843   ; gasta el escudo o lo recarga
	call lanza_pajaro		;5846   ; elige un pajaro y lo lanza al ataque
	call mueve_bandada		;5849   ; el aleteo y el vaiven de la bandada
	call mueve_tiros		;584c   ; sube y pinta los tiros
	call lee_mandos		;584f   ; mueve la nave y dispara segun los mandos
	call pinta_nave		;5852   ; pinta la nave, con su inclinacion y sus canones, o su explosion
	call mueve_huevos		;5855   ; baja y pinta los huevos que tiran
	call mueve_pajaros		;5858   ; mueve y pinta los pajaros
	call mueve_explosiones		;585b   ; pinta las explosiones
	call puntos_a_letras		;585e   ; los puntos, en cinco cifras
	call escribe_marcador		;5861   ; las vidas y los puntos
	call escribe_escudo		;5864   ; la barra del escudo
	call vuelca_cambios		;5867   ; solo los rectangulos tocados
	call pausa_o_abandona		;586a   ; HALT para el juego hasta que se vuelve a pulsar
	ld a,(07d5bh)		;586d   ; ya no quedan?
	ld (05acah),a		;5870   ; guarda lo que queda por destruir; 0, oleada acabada
	call ha_acabado		;5873   ; Z si la oleada ha acabado
	jr nz,juega_pajaros_vuelta		;5876
	call guarda_pajaros		;5878   ; los que han quedado, para la vida siguiente
	ld a,(07b57h)		;587b   ; C, se ha dejado
	rrca			;587e
	ret c			;587f   ; Z, le han dado
	ld a,(07bafh)		;5880   ; el estado de la nave
	and a			;5883
	ret			;5884
juega_aguilas:		; Una oleada de aguilas
	ld (08039h),a		;5885   ; la primera o la segunda
	call prepara_oleada		;5888   ; vacia las listas y pone la nave en su sitio, con el escudo
	ld a,005h		;588b   ; cinco aguilas
	ld (08038h),a		;588d   ; guarda las aguilas que quedan
	ld a,001h		;5890
	ld (07b58h),a		;5892   ; guarda la clase de oleada: 0 pajaros, 1 aguilas, 2 MegaPhoenix, 3 nave
	call pon_aguilas		;5895   ; las que quedaban
juega_aguilas_vuelta:
	call borra_lo_pintado		;5898   ; repone el fondo en los rectangulos de la vuelta anterior
	call tiros_contra_aguilas		;589b   ; los tiros contra las aguilas
	call nave_contra_aguilas		;589e   ; la nave contra las aguilas
	call nave_contra_huevos		;58a1   ; la nave contra los huevos
	call franja_nave		;58a4   ; en que cuarto de la pantalla esta la nave
	call mueve_aguilas		;58a7   ; mueve las aguilas
	call mueve_escudo		;58aa   ; gasta el escudo o lo recarga
	call mueve_tiros		;58ad   ; sube y pinta los tiros
	call lee_mandos		;58b0   ; mueve la nave y dispara segun los mandos
	call pinta_nave		;58b3   ; pinta la nave, con su inclinacion y sus canones, o su explosion
	call mueve_huevos		;58b6   ; baja y pinta los huevos que tiran
	call pinta_aguilas		;58b9   ; pinta las aguilas
	call mueve_trozos		;58bc   ; los trozos que salen a los lados
	call puntos_a_letras		;58bf   ; los puntos, en cinco cifras
	call escribe_marcador		;58c2   ; las vidas y los puntos
	call escribe_escudo		;58c5   ; la barra del escudo
	call vuelca_cambios		;58c8   ; solo los rectangulos tocados
	call pausa_o_abandona		;58cb   ; HALT para el juego hasta que se vuelve a pulsar
	ld a,(08038h)		;58ce   ; las aguilas que quedan
	ld (05acah),a		;58d1   ; guarda lo que queda por destruir; 0, oleada acabada
	call ha_acabado		;58d4   ; Z si la oleada ha acabado
	jr nz,juega_aguilas_vuelta		;58d7
	call guarda_aguilas		;58d9   ; las que han quedado
	ld a,(07b57h)		;58dc   ; 0xFF: partida abandonada
	rrca			;58df
	ret c			;58e0
	ld a,(07bafh)		;58e1   ; el estado de la nave
	and a			;58e4
	ret			;58e5
juega_megaphoenix:		; El MegaPhoenix
	call prepara_oleada		;58e6   ; clase de oleada 2
	ld a,002h		;58e9
	ld (07b58h),a		;58eb   ; guarda la clase de oleada: 0 pajaros, 1 aguilas, 2 MegaPhoenix, 3 nave
	call pon_megaphoenix		;58ee   ; coloca el MegaPhoenix
juega_megaphoenix_vuelta:
	call borra_lo_pintado		;58f1   ; repone el fondo en los rectangulos de la vuelta anterior
	call tiros_contra_megaphoenix		;58f4   ; los tiros contra el MegaPhoenix y su bomba
	call nave_contra_bomba		;58f7   ; la nave contra la bomba del MegaPhoenix
	call lee_mandos		;58fa   ; mueve la nave y dispara segun los mandos
	call mueve_escudo		;58fd   ; gasta el escudo o lo recarga
	call mueve_megaphoenix		;5900   ; lo mueve hacia la nave o de lado a lado, y suelta la bomba
	call mueve_bomba		;5903   ; baja la bomba del MegaPhoenix y la pinta
	call pinta_megaphoenix		;5906   ; pinta el MegaPhoenix
	call pinta_nave		;5909   ; pinta la nave, con su inclinacion y sus canones, o su explosion
	call mueve_tiros		;590c   ; sube y pinta los tiros
	call mueve_trozos		;590f   ; los trozos que salen a los lados
	call mueve_explosiones		;5912   ; pinta las explosiones
	call puntos_a_letras		;5915   ; los puntos, en cinco cifras
	call escribe_marcador		;5918   ; las vidas y los puntos
	call escribe_escudo		;591b   ; la barra del escudo
	call escribe_energia		;591e   ; la barra de la energia del MegaPhoenix
	call vuelca_cambios		;5921   ; solo los rectangulos tocados
	call pausa_o_abandona		;5924   ; HALT para el juego hasta que se vuelve a pulsar
	call ha_acabado		;5927   ; Z si la oleada ha acabado
	jr nz,juega_megaphoenix_vuelta		;592a
	ld a,(07b57h)		;592c   ; 0xFF: partida abandonada
	rrca			;592f
	ret c			;5930   ; C, se ha dejado
	ld a,(07bafh)		;5931   ; el estado de la nave
	and a			;5934
	ret			;5935
juega_nave:		; La nave nodriza
	call prepara_oleada		;5936   ; doce pajaros
	ld a,00ch		;5939
	ld (07d5bh),a		;593b   ; guarda los pajaros que quedan
	ld a,003h		;593e
	ld (07b58h),a		;5940   ; guarda la clase de oleada: 0 pajaros, 1 aguilas, 2 MegaPhoenix, 3 nave
	call pajaros_todos		;5943   ; los doce pajaros, vivos
	ld hl,07b65h		;5946
	ld b,008h		;5949   ; los cuatro primeros, vivos; los ocho siguientes, no
	xor a			;594b
juega_nave_1:
	ld (hl),a			;594c
	inc hl			;594d
	djnz juega_nave_1		;594e
	call pon_pajaros		;5950   ; coloca los que quedan
	call pon_nave		;5953   ; coloca la nave nodriza con el casco entero
juega_nave_vuelta:
	call borra_lo_pintado		;5956   ; repone el fondo en los rectangulos de la vuelta anterior
	call tiros_contra_pajaros		;5959   ; los tiros contra los pajaros
	call nave_contra_pajaros		;595c   ; la nave contra los pajaros
	call tiros_contra_nave		;595f   ; los tiros contra la nave nodriza
	call lee_mandos		;5962   ; mueve la nave y dispara segun los mandos
	call mueve_escudo		;5965   ; gasta el escudo o lo recarga
	call pajaro_nuevo		;5968   ; en la nave, a veces sale otro pajaro en un sitio vacio
	call lanza_pajaro		;596b   ; elige un pajaro y lo lanza al ataque
	call mueve_bandada		;596e   ; el aleteo y el vaiven de la bandada
	call mueve_nave		;5971   ; tira huevos al azar y baja poco a poco
	call gira_casco		;5974   ; corre el casco dos trozos, dando la vuelta
	call pinta_nave		;5977   ; pinta la nave, con su inclinacion y sus canones, o su explosion
	call mueve_tiros		;597a   ; sube y pinta los tiros
	call mueve_huevos		;597d   ; baja y pinta los huevos que tiran
	call mueve_pajaros		;5980   ; mueve y pinta los pajaros
	call mueve_explosiones		;5983   ; pinta las explosiones
	call pinta_nave_nodriza		;5986   ; la pinta
	call puntos_a_letras		;5989   ; los puntos, en cinco cifras
	call escribe_marcador		;598c   ; las vidas y los puntos
	call escribe_escudo		;598f   ; la barra del escudo
	call junta_rectangulos		;5992   ; cambia los tres ultimos rectangulos por uno que coge toda la nave
	call vuelca_cambios		;5995   ; solo los rectangulos tocados
	call pausa_o_abandona		;5998   ; HALT para el juego hasta que se vuelve a pulsar
	call ha_acabado		;599b   ; Z si la oleada ha acabado
	jr nz,juega_nave_vuelta		;599e
	call presenta		;59a0   ; repone el fondo y el marcador
	ld a,(07b57h)		;59a3   ; C, se ha dejado
	rrca			;59a6
	ret c			;59a7
	ld a,(07bafh)		;59a8   ; el estado de la nave
	and a			;59ab
	ret			;59ac
variables_nuevas:		; Las variables de una partida nueva, para los dos jugadores
	xor a			;59ad   ; todo a cero
	ld (07b56h),a		;59ae   ; guarda el jugador que juega: 0 o 1
	ld (07b57h),a		;59b1   ; guarda 0xFF: partida abandonada
	ld (07b58h),a		;59b4   ; guarda la clase de oleada: 0 pajaros, 1 aguilas, 2 MegaPhoenix, 3 nave
	ld (07b59h),a		;59b7   ; guarda el nivel, contando desde 0
	ld (07b5ah),a		;59ba   ; guarda la oleada: 0 a 5
	ld (07b5ch),a		;59bd   ; guarda la nave ganada: 0 a 3
	ld (07b5dh),a		;59c0   ; guarda los puntos, de diez en diez
	ld (07b5eh),a		;59c3
	ld (07b73h),a		;59c6   ; guarda la energia del MegaPhoenix: 16 al empezar
	ld a,088h		;59c9   ; 5000: la primera vida, a los 50000 puntos
	ld (07b5fh),a		;59cb   ; guarda los puntos de la proxima vida
	ld a,013h		;59ce
	ld (07b60h),a		;59d0
	ld a,002h		;59d3   ; dos vidas de reserva
	ld (07b5bh),a		;59d5   ; guarda las vidas de reserva; negativo, se acabo
	call pajaros_todos		;59d8   ; los doce pajaros, vivos
	ld hl,07b58h		;59db   ; los doce pajaros
	ld de,07b74h		;59de   ; al 1 y al 2
	ld bc,0001ch		;59e1
	ldir		;59e4   ; copia 28 bytes
	ld hl,07b58h		;59e6   ; la clase de oleada: 0 pajaros, 1 aguilas, 2 MegaPhoenix, 3 nave
	ld de,07b90h		;59e9
	ld bc,0001ch		;59ec
	ldir		;59ef   ; copia 28 bytes
	ld a,(0548ch)		;59f1   ; los jugadores menos uno
	and a			;59f4   ; un solo jugador?
	jr nz,variables_nuevas_1		;59f5
	dec a			;59f7
	ld (07b93h),a		;59f8   ; el 2, sin vidas
variables_nuevas_1:
	ret			;59fb
presenta:		; Repone el fondo y el marcador
	ld a,(07b56h)		;59fc   ; quien juega
	ld hl,0060ch		;59ff   ; donde van la cifra de las vidas y los puntos
	add a,031h		;5a02   ; "1" o "2"
	ld (0633fh),a		;5a04   ; guarda el numero de jugador del letrero
	cp 031h		;5a07
	jr z,presenta_1		;5a09   ; el 1
	ld hl,03828h		;5a0b   ; los sitios del 2
presenta_1:
	ld a,h			;5a0e
	ld (0631eh),a		;5a0f   ; guarda el sitio de las vidas en el marcador
	ld a,l			;5a12
	ld (06322h),a		;5a13   ; guarda el sitio de los puntos en el marcador
	call escribe_vidas		;5a16   ; la cifra de las vidas
	call puntos_a_letras		;5a19   ; los puntos, en cinco cifras
	call pinta_fondo		;5a1c   ; el fondo entero en el lienzo
	call escribe_escudo		;5a1f   ; la barra del escudo
	call escribe_energia		;5a22   ; la barra de la energia del MegaPhoenix
	call escribe_marcador		;5a25   ; las vidas y los puntos
	call vuelca_todo		;5a28   ; el lienzo entero a la pantalla
	call marca_jugador		;5a2b   ; ilumina arriba al jugador que juega y repone los colores del fondo
	ret			;5a2e
pon_dificultad:		; Mete los numeros del nivel dentro de las instrucciones
	ld a,(07b59h)		;5a2f   ; el nivel
	cp 008h		;5a32   ; del octavo en adelante
	jr c,pon_dificultad_1		;5a34   ; igual que el octavo
	ld a,007h		;5a36
pon_dificultad_1:
	ld c,a			;5a38
	ld b,000h		;5a39
	ld hl,0667eh		;5a3b   ; la tabla
pon_dificultad_bucle:
	ld e,(hl)			;5a3e   ; la direccion de la instruccion
	inc hl			;5a3f
	ld d,(hl)			;5a40
	inc hl			;5a41
	ld a,d			;5a42   ; un cero la cierra
	or e			;5a43
	ret z			;5a44
	push hl			;5a45
	add hl,bc			;5a46   ; el valor de este nivel
	ld a,(hl)			;5a47
	ld (de),a			;5a48   ; lo mete en el codigo
	pop hl			;5a49   ; la linea siguiente
	ld de,00008h		;5a4a
	add hl,de			;5a4d
	jr pon_dificultad_bucle		;5a4e
prepara_oleada:		; Vacia las listas y pone la nave en su sitio, con el escudo
	ld a,01ch		;5a50   ; el efecto 0x1C
	call pide_efecto		;5a52   ; pide el efecto A
	ld a,0ffh		;5a55   ; queda algo por destruir
	ld (05acah),a		;5a57   ; guarda lo que queda por destruir; 0, oleada acabada
	ld a,014h		;5a5a   ; veinte vueltas para salir cuando se acabe
	ld (05acbh),a		;5a5c   ; guarda las vueltas que faltan para salir
	xor a			;5a5f
	ld (07a05h),a		;5a60   ; guarda las vueltas hasta que la nave baja un paso
	ld a,001h		;5a63
	ld (07d5ah),a		;5a65   ; guarda las vueltas hasta el ataque siguiente
	call pon_dificultad		;5a68   ; mete los numeros del nivel dentro de las instrucciones
	ld hl,07e37h		;5a6b   ; los huevos, fuera
	ld b,005h		;5a6e
	ld de,00004h		;5a70
	xor a			;5a73
prepara_oleada_1:
	ld (hl),a			;5a74   ; el byte que dice si esta
	add hl,de			;5a75
	djnz prepara_oleada_1		;5a76
	ld hl,07c6fh		;5a78   ; los tiros, fuera
	ld b,005h		;5a7b
	inc e			;5a7d
prepara_oleada_2:
	ld (hl),a			;5a7e
	add hl,de			;5a7f
	djnz prepara_oleada_2		;5a80
	ld hl,07e13h		;5a82   ; las explosiones, fuera
	ld de,00006h		;5a85
	xor a			;5a88
	ld b,006h		;5a89
prepara_oleada_3:
	ld (hl),a			;5a8b
	add hl,de			;5a8c
	djnz prepara_oleada_3		;5a8d
	ld hl,07bb6h		;5a8f   ; los cuatro canones, sin disparar
	ld e,007h		;5a92
	ld b,004h		;5a94
prepara_oleada_4:
	ld (hl),a			;5a96
	add hl,de			;5a97
	djnz prepara_oleada_4		;5a98
	ld ix,07bach		;5a9a   ; la x de la nave
	xor a			;5a9e
	ld (ix+002h),a		;5a9f   ; recta
	ld (ix+003h),003h		;5aa2   ; con el escudo puesto
	ld (ix+005h),a		;5aa6   ; hacia donde se inclina
	ld (ix+000h),01ah		;5aa9   ; en el centro
	ld (ix+001h),0aah		;5aad   ; abajo
	ld a,(07b5ch)		;5ab1   ; la nave que tenia
	ld (ix+004h),a		;5ab4   ; que nave es: 0 a 3
	ld a,001h		;5ab7
	ld (06a6ch),a		;5ab9   ; guarda no se ha visto que nadie la lea
	ld a,018h		;5abc   ; 24: el escudo lleno
	ld (083a2h),a		;5abe   ; guarda la carga del escudo: 24 es llena
	ld a,010h		;5ac1   ; 16 pasos de escudo al salir, sin gastar carga
	ld (083a3h),a		;5ac3   ; guarda las vueltas que le quedan al escudo sin carga
	call vacia_rectangulos		;5ac6   ; vacia las dos listas de rectangulos
	ret			;5ac9

; ----------------------------------------------------------------------
; DATOS quedan: Lo que queda por destruir
;   0x5aca..0x5acb  (1 bytes)
DATA_quedan:
	defb 000h	; 5aca

; ----------------------------------------------------------------------
; DATOS para_salir: Las vueltas que faltan para salir de la oleada
;   0x5acb..0x5acc  (1 bytes)
DATA_para_salir:
	defb 000h	; 5acb

; ======================================================================
; CODIGO 0x5acc..0x5ca0  (468 bytes)
; ======================================================================


ha_acabado:		; Z si la oleada ha acabado
	ld a,(07b57h)		;5acc   ; abandonada?
	xor 0ffh		;5acf
	jr z,ha_acabado_2		;5ad1
	ld a,(07bafh)		;5ad3   ; el estado de la nave
	and a			;5ad6
	jr z,ha_acabado_1		;5ad7   ; muerta?
	ld a,(05acah)		;5ad9   ; lo que queda por destruir; 0, oleada acabada
	and a			;5adc
	jr nz,ha_acabado_2		;5add   ; queda algo?
ha_acabado_1:
	ld hl,05acbh		;5adf   ; veinte vueltas de propina
	dec (hl)			;5ae2
ha_acabado_2:
	ret			;5ae3
pausa_o_abandona:		; HALT para el juego hasta que se vuelve a pulsar; ABORT lo deja
	ld a,(0537ah)		;5ae4   ; HALT
	and a			;5ae7
	jr nz,pausa_o_abandona_4		;5ae8
pausa_o_abandona_1:
	ld a,(0537ah)		;5aea   ; espera a que la suelten
	and a			;5aed
	jr z,pausa_o_abandona_1		;5aee
pausa_o_abandona_2:
	ld a,(0537ah)		;5af0   ; a que la vuelvan a pulsar
	and a			;5af3
	jr nz,pausa_o_abandona_2		;5af4
pausa_o_abandona_3:
	ld a,(0537ah)		;5af6   ; y a que la suelten
	and a			;5af9
	jr z,pausa_o_abandona_3		;5afa
	ret			;5afc
pausa_o_abandona_4:
	ld a,(0537bh)		;5afd   ; ABORT
	and a			;5b00
	ret nz			;5b01
	ld a,0ffh		;5b02
	ld (07b57h),a		;5b04   ; guarda 0xFF: partida abandonada
	ret			;5b07
puntos_a_letras:		; Los puntos, en cinco cifras
	ld hl,(07b5dh)		;5b08   ; los puntos, de diez en diez
numero_a_letras:		; HL, en cinco cifras
	ld de,06324h		;5b0b   ; donde van las cifras
	ld bc,02710h		;5b0e   ; 10000
	call una_cifra		;5b11   ; una cifra
	ld bc,003e8h		;5b14   ; 1000
	call una_cifra		;5b17   ; una cifra
	ld bc,00064h		;5b1a   ; 100
	call una_cifra		;5b1d   ; una cifra
	ld bc,0000ah		;5b20   ; 10
	call una_cifra		;5b23   ; una cifra
	ld bc,00001h		;5b26   ; 1
una_cifra:		; Una cifra: las veces que cabe BC
	ld a,030h		;5b29   ; "0"
	and a			;5b2b
una_cifra_1:
	sbc hl,bc		;5b2c   ; cabe otra vez?
	jr c,una_cifra_2		;5b2e
	inc a			;5b30
	jr una_cifra_1		;5b31
una_cifra_2:
	ld (de),a			;5b33   ; la cifra
	inc de			;5b34
	add hl,bc			;5b35   ; deshace la resta que sobra
	ret			;5b36
suma_puntos:		; Suma A a los puntos, y da una vida al llegar al tope
	ld hl,(07b5dh)		;5b37   ; los puntos
	add a,l			;5b3a   ; mas A
	ld l,a			;5b3b
	adc a,h			;5b3c
	sub l			;5b3d
	ld h,a			;5b3e
	ld (07b5dh),hl		;5b3f   ; guarda los puntos, de diez en diez
	ld de,(07b5fh)		;5b42   ; el tope
	and a			;5b46
	sbc hl,de		;5b47   ; se ha llegado?
	ret c			;5b49
	ld hl,01388h		;5b4a   ; no
	add hl,de			;5b4d   ; 5000 mas: otra vida cada 50000 puntos
	ld (07b5fh),hl		;5b4e   ; guarda los puntos de la proxima vida
	jp vida_extra		;5b51   ; una vida
quita_vida:		; Una vida menos
	ld a,(07b5bh)		;5b54   ; las vidas de reserva; negativo, se acabo
	dec a			;5b57
	ld (07b5bh),a		;5b58   ; guarda las vidas de reserva; negativo, se acabo
	ret m			;5b5b   ; con ninguna, negativo
	jp escribe_vidas		;5b5c   ; la cifra de las vidas
escribe_vidas:		; La cifra de las vidas; sin vidas no la cambia
	ld a,(07b5bh)		;5b5f   ; las vidas de reserva; negativo, se acabo
	add a,030h		;5b62   ; "0"; con las vidas en negativo no escribe nada
	ret c			;5b64
	ld (06320h),a		;5b65   ; guarda la cifra de las vidas del marcador
	ret			;5b68
escribe_marcador:		; Las vidas y los puntos
	ld hl,0631dh		;5b69   ; el texto
	xor a			;5b6c   ; sin tocar los colores
	ld (0631ch),a		;5b6d   ; guarda 0: se escribe sin tocar el color
	call escribe		;5b70   ; escribe un texto, directamente en la VRAM
	ld a,0ffh		;5b73
	ld (0631ch),a		;5b75   ; guarda 0: se escribe sin tocar el color
	ret			;5b78
vacia_rectangulos:		; Vacia las dos listas de rectangulos
	xor a			;5b79   ; ninguno
	ld (0b538h),a		;5b7a   ; guarda los rectangulos pintados en esta vuelta
	ld (0b5c7h),a		;5b7d   ; guarda los rectangulos de la vuelta anterior
	ld hl,0b539h		;5b80   ; el sitio del primero
	ld (0b536h),hl		;5b83   ; guarda donde se apunta el siguiente rectangulo
	ld hl,0b5c8h		;5b86
	ld (0b5c5h),hl		;5b89   ; guarda donde acaban los de la vuelta anterior
	ret			;5b8c
escribe_pantalla:		; El lienzo a la pantalla, los colores y un texto
	push hl			;5b8d
	call vuelca_todo		;5b8e   ; el lienzo entero a la pantalla
	call colores_casillas		;5b91   ; un color por casilla, repetido en sus ocho lineas
	pop hl			;5b94
	jp escribe		;5b95   ; escribe un texto, directamente en la VRAM

; ----------------------------------------------------------------------
; ===== COMO SE PINTA =====
; El lienzo son 6 KB en 0xC000: 192 lineas de 32 bytes, un bit por punto. La x va de cuatro en cuatro puntos (0 a 63) y la altura, de uno en uno.
; Cada dibujo empieza con su alto y su ancho en bytes. A la entrada DE lleva la tinta y HL la mascara; 0x60CD las cambia. Los anchos de 6 en adelante se copian sin mascara.
; ----------------------------------------------------------------------
pinta:		; Pinta un dibujo, segun su ancho
	inc de			;5b98   ; el ancho en bytes
	ld a,(de)			;5b99
	dec de			;5b9a
	cp 001h		;5b9b
	jp z,pinta_1		;5b9d   ; uno
	cp 002h		;5ba0
	jp z,pinta_2		;5ba2   ; dos
	cp 003h		;5ba5
	jp z,pinta_3		;5ba7   ; tres
	cp 004h		;5baa
	jp z,pinta_4		;5bac   ; cuatro
	cp 006h		;5baf
	jp z,pinta_6		;5bb1   ; seis
	cp 00eh		;5bb4
	jp z,pinta_14		;5bb6   ; catorce
	cp 014h		;5bb9
	jp z,pinta_20		;5bbb   ; veinte
	cp 016h		;5bbe
	jp z,pinta_22		;5bc0   ; veintidos
	ret			;5bc3
borra_lo_pintado:		; Repone el fondo en los rectangulos de la vuelta anterior
	ld hl,(0b536h)		;5bc4   ; los que se acaban de pintar
	ld de,0008fh		;5bc7   ; 35 rectangulos despues
	add hl,de			;5bca
	ld (0b5c5h),hl		;5bcb   ; guarda donde acaban los de la vuelta anterior
	ld hl,0b538h		;5bce   ; copia la lista entera
	ld de,0b5c7h		;5bd1   ; los rectangulos de la vuelta anterior
	ld bc,0008dh		;5bd4
	ldir		;5bd7   ; copia 141 bytes
	ld de,(0b536h)		;5bd9   ; donde se apunta el siguiente rectangulo
	ld hl,0b538h		;5bdd   ; los rectangulos pintados en esta vuelta
	ld a,(hl)			;5be0
	and a			;5be1   ; ninguno?
	ret z			;5be2
	ex de,hl			;5be3
repone_rectangulo:
	push af			;5be4   ; los que quedan
	ld de,0fffch		;5be5   ; cuatro bytes hacia atras
	add hl,de			;5be8
	push hl			;5be9
	ld c,(hl)			;5bea   ; su x
	inc hl			;5beb
	ld b,(hl)			;5bec   ; su altura
	inc hl			;5bed
	ld a,(hl)			;5bee   ; su ancho
	and 0feh		;5bef
	ld d,a			;5bf1
	rra			;5bf2   ; en casillas
	ld (05c38h),a		;5bf3
	ld e,a			;5bf6
	ld a,b			;5bf7   ; la x de la derecha
	inc a			;5bf8
	add a,(hl)			;5bf9
	rra			;5bfa
	sub e			;5bfb
	ld (05c41h),a		;5bfc   ; a la instruccion de 0x5C40
	inc hl			;5bff
	ld a,(hl)			;5c00
	ld d,a			;5c01   ; su alto
	and 0f8h		;5c02
	ld b,a			;5c04
	ld a,c			;5c05   ; la fila de casillas
	add a,d			;5c06
	add a,007h		;5c07
	sub b			;5c09
	srl a		;5c0a
	srl a		;5c0c
	srl a		;5c0e   ; las filas que toca
	ld (05c3ch),a		;5c10   ; a la instruccion de 0x5C3B
	ld a,b			;5c13   ; la fila, por 64: cada una son 32 direcciones
	and 0f8h		;5c14
	ld h,000h		;5c16
	add a,a			;5c18
	rl h		;5c19
	add a,a			;5c1b
	rl h		;5c1c
	add a,a			;5c1e
	rl h		;5c1f
	ld l,a			;5c21   ; mas la columna, por dos
	ld a,(05c38h)		;5c22
	add a,a			;5c25
	add a,l			;5c26
	ld l,a			;5c27
	adc a,h			;5c28
	sub l			;5c29
	ld h,a			;5c2a
	ld de,04000h		;5c2b   ; el fondo: las direcciones de los dibujos
	add hl,de			;5c2e
	ld a,b			;5c2f   ; y el sitio en el lienzo
	srl a		;5c30
	rra			;5c32
	rra			;5c33
	add a,0c0h		;5c34
	ld d,a			;5c36
	ld e,000h		;5c37
	ld c,020h		;5c39   ; 32 bytes por linea
	ld a,000h		;5c3b   ; las filas; el numero lo pone 0x5C0F
repone_fila:
	ex af,af'			;5c3d
	push hl			;5c3e
	push de			;5c3f
	ld b,000h		;5c40   ; las casillas; el numero lo pone 0x5BFC
repone_casilla:
	ld a,(hl)			;5c42   ; la direccion del dibujo
	inc hl			;5c43
	push hl			;5c44
	ld h,(hl)			;5c45
	ld l,a			;5c46   ; sus ocho lineas
	ld a,(hl)			;5c47
	ld (de),a			;5c48
	inc l			;5c49
	ld a,e			;5c4a
	add a,c			;5c4b
	ld e,a			;5c4c
	ld a,(hl)			;5c4d
	ld (de),a			;5c4e
	inc l			;5c4f
	ld a,e			;5c50
	add a,c			;5c51
	ld e,a			;5c52
	ld a,(hl)			;5c53
	ld (de),a			;5c54
	inc l			;5c55
	ld a,e			;5c56
	add a,c			;5c57
	ld e,a			;5c58
	ld a,(hl)			;5c59
	ld (de),a			;5c5a
	inc l			;5c5b
	ld a,e			;5c5c
	add a,c			;5c5d
	ld e,a			;5c5e
	ld a,(hl)			;5c5f
	ld (de),a			;5c60
	inc l			;5c61
	ld a,e			;5c62
	add a,c			;5c63
	ld e,a			;5c64
	ld a,(hl)			;5c65
	ld (de),a			;5c66
	inc l			;5c67
	ld a,e			;5c68
	add a,c			;5c69
	ld e,a			;5c6a
	ld a,(hl)			;5c6b
	ld (de),a			;5c6c
	inc l			;5c6d
	ld a,e			;5c6e
	add a,c			;5c6f
	ld e,a			;5c70
	ld a,(hl)			;5c71   ; la casilla siguiente
	ld (de),a			;5c72
	ld a,e			;5c73
	add a,c			;5c74
	ld e,a			;5c75
	inc de			;5c76
	pop hl			;5c77
	inc hl			;5c78
	djnz repone_casilla		;5c79
	pop de			;5c7b
	pop hl			;5c7c
	inc d			;5c7d
	ld a,l			;5c7e   ; la fila de abajo
	add a,040h		;5c7f   ; 64 bytes
	ld l,a			;5c81
	adc a,h			;5c82
	sub l			;5c83
	ld h,a			;5c84
	ex af,af'			;5c85
	dec a			;5c86
	jr nz,repone_fila		;5c87
	pop hl			;5c89
	pop af			;5c8a   ; quedan rectangulos?
	dec a			;5c8b
	jp nz,repone_rectangulo		;5c8c
	ld iy,0b536h		;5c8f   ; la lista nueva, vacia
	ld hl,0b538h		;5c93   ; los rectangulos pintados en esta vuelta
	xor a			;5c96
	ld (hl),a			;5c97
	inc hl			;5c98
	ld (iy+000h),l		;5c99
	ld (iy+001h),h		;5c9c
	ret			;5c9f

; ----------------------------------------------------------------------
; DATOS sin_uso_1: Dos ceros
;   0x5ca0..0x5ca2  (2 bytes)
DATA_sin_uso_1:
	defb 000h,000h	; 5ca0

; ======================================================================
; CODIGO 0x5ca2..0x631c  (1658 bytes)
; ======================================================================


fondo_a_direcciones:		; Cambia cada numero de casilla por la direccion de su dibujo
	ld de,045ffh		;5ca2   ; donde acaba la lista de direcciones
	ld hl,042ffh		;5ca5   ; el ultimo numero
	ld bc,00300h		;5ca8   ; 768
fondo_a_direcciones_1:
	push hl			;5cab
	push de			;5cac
	ld a,(hl)			;5cad
	ld l,a			;5cae   ; por ocho
	ld h,000h		;5caf
	add hl,hl			;5cb1
	add hl,hl			;5cb2
	add hl,hl			;5cb3   ; los dibujos
	ld de,04600h		;5cb4
	add hl,de			;5cb7
	pop de			;5cb8
	ld a,h			;5cb9   ; la direccion, byte alto
	ld (de),a			;5cba
	dec de			;5cbb   ; y byte bajo
	ld a,l			;5cbc
	ld (de),a			;5cbd
	dec de			;5cbe   ; el numero anterior
	pop hl			;5cbf
	dec hl			;5cc0
	dec bc			;5cc1
	ld a,b			;5cc2
	or c			;5cc3
	jr nz,fondo_a_direcciones_1		;5cc4
	ret			;5cc6
pinta_22:		; Copia un dibujo de 22 bytes de ancho
	call prepara_copia		;5cc7   ; el alto del dibujo y su sitio en el lienzo
	defb 0ddh,054h	;ld d,ixh		;5cca   ; el lienzo
	defb 0ddh,05dh	;ld e,ixl		;5ccc
	ld bc,011ffh		;5cce
pinta_22_1:
	ldi		;5cd1   ; 22 bytes
	ldi		;5cd3
	ldi		;5cd5
	ldi		;5cd7
	ldi		;5cd9
	ldi		;5cdb
	ldi		;5cdd
	ldi		;5cdf
	ldi		;5ce1
	ldi		;5ce3
	ldi		;5ce5
	ldi		;5ce7
	ldi		;5ce9
	ldi		;5ceb
	ldi		;5ced
	ldi		;5cef
	ldi		;5cf1
	ldi		;5cf3
	ldi		;5cf5
	ldi		;5cf7
	ldi		;5cf9
	ldi		;5cfb
	ld a,e			;5cfd   ; hasta la linea de abajo
	add a,00ah		;5cfe
	ld e,a			;5d00
	jr c,pinta_22_2		;5d01
	djnz pinta_22_1		;5d03
	ret			;5d05
pinta_22_2:
	inc d			;5d06
	djnz pinta_22_1		;5d07
	ret			;5d09
pinta_20:		; Copia un dibujo de 20 bytes de ancho
	call prepara_copia		;5d0a   ; el alto del dibujo y su sitio en el lienzo
	defb 0ddh,054h	;ld d,ixh		;5d0d   ; el lienzo
	defb 0ddh,05dh	;ld e,ixl		;5d0f
	ld bc,008ffh		;5d11
pinta_20_1:
	ldi		;5d14   ; 20 bytes
	ldi		;5d16
	ldi		;5d18
	ldi		;5d1a
	ldi		;5d1c
	ldi		;5d1e
	ldi		;5d20
	ldi		;5d22
	ldi		;5d24
	ldi		;5d26
	ldi		;5d28
	ldi		;5d2a
	ldi		;5d2c
	ldi		;5d2e
	ldi		;5d30
	ldi		;5d32
	ldi		;5d34
	ldi		;5d36
	ldi		;5d38
	ldi		;5d3a
	ld a,e			;5d3c   ; a la linea de abajo
	add a,00ch		;5d3d
	ld e,a			;5d3f
	jr c,pinta_20_2		;5d40
	djnz pinta_20_1		;5d42
	ret			;5d44
pinta_20_2:
	inc d			;5d45
	djnz pinta_20_1		;5d46
	ret			;5d48
pinta_14:		; Copia el de 14, y apunta tres rectangulos: el de la nave por el centro y los de sus lados
	ld iy,(0b536h)		;5d49   ; la lista de rectangulos
	ld (iy+000h),001h		;5d4d   ; una linea de alto, 28 de ancho
	ld (iy+001h),01ch		;5d51
	ld (iy+002h),c		;5d55
	ld (iy+003h),b		;5d58
	ld (iy+004h),001h		;5d5b   ; otra, de ocho puntos
	ld (iy+005h),008h		;5d5f
	ld a,c			;5d63   ; ocho a la izquierda
	sub 008h		;5d64
	ld (iy+006h),a		;5d66
	ld a,b			;5d69
	add a,008h		;5d6a
	ld (iy+007h),a		;5d6c
	ld (iy+008h),001h		;5d6f   ; la tercera, ocho a la derecha
	ld (iy+009h),008h		;5d73
	ld a,c			;5d77
	add a,01ch		;5d78
	ld (iy+00ah),a		;5d7a
	ld a,b			;5d7d
	add a,008h		;5d7e
	ld (iy+00bh),a		;5d80
	ld a,(0b538h)		;5d83   ; los rectangulos pintados en esta vuelta
	inc a			;5d86   ; son tres mas
	inc a			;5d87
	inc a			;5d88
	ld (0b538h),a		;5d89   ; guarda los rectangulos pintados en esta vuelta
	inc iy		;5d8c
	inc iy		;5d8e
	inc iy		;5d90
	inc iy		;5d92
	inc iy		;5d94
	inc iy		;5d96
	inc iy		;5d98
	inc iy		;5d9a
	inc iy		;5d9c
	inc iy		;5d9e
	inc iy		;5da0
	inc iy		;5da2
	ld (0b536h),iy		;5da4   ; donde ira el siguiente
	call prepara_copia		;5da8   ; el alto del dibujo y su sitio en el lienzo
	defb 0ddh,054h	;ld d,ixh		;5dab
	defb 0ddh,05dh	;ld e,ixl		;5dad
	ld bc,008ffh		;5daf
pinta_14_1:
	ldi		;5db2   ; catorce bytes
	ldi		;5db4
	ldi		;5db6
	ldi		;5db8
	ldi		;5dba
	ldi		;5dbc
	ldi		;5dbe
	ldi		;5dc0
	ldi		;5dc2
	ldi		;5dc4
	ldi		;5dc6
	ldi		;5dc8
	ldi		;5dca
	ldi		;5dcc
	ld a,e			;5dce   ; a la linea de abajo
	add a,012h		;5dcf
	ld e,a			;5dd1
	jr c,pinta_14_2		;5dd2
	djnz pinta_14_1		;5dd4
	ret			;5dd6
pinta_14_2:
	inc d			;5dd7
	djnz pinta_14_1		;5dd8
	ret			;5dda
pinta_6:		; Copia un dibujo de 6 bytes de ancho
	call prepara_copia		;5ddb   ; el alto del dibujo y su sitio en el lienzo
	defb 0ddh,054h	;ld d,ixh		;5dde
	defb 0ddh,05dh	;ld e,ixl		;5de0
	ld b,a			;5de2
	ld c,0ffh		;5de3
pinta_6_1:
	ldi		;5de5   ; seis bytes
	ldi		;5de7
	ldi		;5de9
	ldi		;5deb
	ldi		;5ded
	ldi		;5def
	ld a,e			;5df1   ; a la linea de abajo
	add a,01ah		;5df2
	ld e,a			;5df4
	jr c,pinta_6_2		;5df5
	djnz pinta_6_1		;5df7
	ret			;5df9
pinta_6_2:
	inc d			;5dfa
	djnz pinta_6_1		;5dfb
	ret			;5dfd
pinta_4:		; Pinta uno de 4 bytes con su mascara
	call apunta_y_prepara		;5dfe   ; apunta el rectangulo que ocupa y calcula su sitio
	jr nz,pinta_4_2		;5e01   ; a medias?
	ld bc,00020h		;5e03   ; 32 bytes por linea
pinta_4_1:
	ex af,af'			;5e06
	ld a,(de)			;5e07   ; la mascara deja el fondo
	and (ix+000h)		;5e08
	or (hl)			;5e0b   ; la tinta
	ld (ix+000h),a		;5e0c
	inc hl			;5e0f
	inc de			;5e10
	ld a,(de)			;5e11
	and (ix+001h)		;5e12
	or (hl)			;5e15
	ld (ix+001h),a		;5e16
	inc hl			;5e19
	inc de			;5e1a
	ld a,(de)			;5e1b
	and (ix+002h)		;5e1c
	or (hl)			;5e1f
	ld (ix+002h),a		;5e20
	inc hl			;5e23
	inc de			;5e24
	ld a,(de)			;5e25
	and (ix+003h)		;5e26
	or (hl)			;5e29
	ld (ix+003h),a		;5e2a
	inc hl			;5e2d
	inc de			;5e2e
	add ix,bc		;5e2f   ; la linea de abajo
	ex af,af'			;5e31
	dec a			;5e32
	jp nz,pinta_4_1		;5e33
	ret			;5e36
pinta_4_2:
	defb 0fdh,062h	;ld iyh,d		;5e37   ; la mascara, en IY
	defb 0fdh,06bh	;ld iyl,e		;5e39
	exx			;5e3b
	ld l,a			;5e3c
pinta_4_3:
	ld a,(iy+000h)		;5e3d   ; los cuatro bytes de la mascara
	inc iy		;5e40
	ld b,(iy+000h)		;5e42
	inc iy		;5e45
	ld c,(iy+000h)		;5e47
	inc iy		;5e4a
	ld e,(iy+000h)		;5e4c
	inc iy		;5e4f
	ld d,0ffh		;5e51
	scf			;5e53   ; unos por la izquierda, para no borrar de mas
	rra			;5e54
	rr b		;5e55
	rr c		;5e57   ; cuatro puntos a la derecha
	rr e		;5e59
	rr d		;5e5b
	rra			;5e5d
	rr b		;5e5e
	rr c		;5e60
	rr e		;5e62
	rr d		;5e64
	rra			;5e66
	rr b		;5e67
	rr c		;5e69
	rr e		;5e6b
	rr d		;5e6d
	rra			;5e6f   ; lo que se deja del fondo
	rr b		;5e70
	rr c		;5e72
	rr e		;5e74
	rr d		;5e76
	and (ix+000h)		;5e78
	ld h,a			;5e7b
	ld a,b			;5e7c
	and (ix+001h)		;5e7d
	ld b,a			;5e80
	ld a,c			;5e81
	and (ix+002h)		;5e82
	ld c,a			;5e85
	ld a,e			;5e86
	and (ix+003h)		;5e87
	ld e,a			;5e8a
	ld a,d			;5e8b
	and (ix+004h)		;5e8c
	ld d,a			;5e8f
	exx			;5e90
	ld de,00020h		;5e91   ; la linea siguiente
	add ix,de		;5e94
	ld a,(hl)			;5e96   ; y ahora la tinta
	inc hl			;5e97
	ld b,(hl)			;5e98
	inc hl			;5e99
	ld c,(hl)			;5e9a
	inc hl			;5e9b
	ld e,(hl)			;5e9c
	inc hl			;5e9d   ; cuatro puntos a la derecha
	rra			;5e9e
	rr b		;5e9f
	rr c		;5ea1
	rr e		;5ea3
	rr d		;5ea5
	rra			;5ea7
	rr b		;5ea8
	rr c		;5eaa
	rr e		;5eac
	rr d		;5eae
	rra			;5eb0
	rr b		;5eb1
	rr c		;5eb3
	rr e		;5eb5
	rr d		;5eb7
	rra			;5eb9
	rr b		;5eba
	rr c		;5ebc
	rr e		;5ebe
	rr d		;5ec0
	exx			;5ec2
	or h			;5ec3   ; fondo y tinta juntos
	ld (ix-020h),a		;5ec4
	ld a,b			;5ec7
	exx			;5ec8
	or b			;5ec9
	ld (ix-01fh),a		;5eca
	ld a,c			;5ecd
	exx			;5ece
	or c			;5ecf
	ld (ix-01eh),a		;5ed0
	ld a,e			;5ed3
	exx			;5ed4
	or e			;5ed5
	ld (ix-01dh),a		;5ed6
	ld a,d			;5ed9
	exx			;5eda
	or d			;5edb
	ld (ix-01ch),a		;5edc
	dec l			;5edf
	jp nz,pinta_4_3		;5ee0   ; quedan lineas?
	ret			;5ee3
pinta_3:		; Pinta uno de 3 bytes con su mascara
	call apunta_y_prepara		;5ee4   ; apunta el rectangulo que ocupa y calcula su sitio
	jr nz,pinta_3_2		;5ee7   ; a medias?
	ld bc,00020h		;5ee9   ; 32 bytes por linea
pinta_3_1:
	ex af,af'			;5eec
	ld a,(de)			;5eed   ; la mascara deja el fondo
	and (ix+000h)		;5eee
	or (hl)			;5ef1   ; la tinta
	ld (ix+000h),a		;5ef2
	inc hl			;5ef5
	inc de			;5ef6
	ld a,(de)			;5ef7
	and (ix+001h)		;5ef8
	or (hl)			;5efb
	ld (ix+001h),a		;5efc
	inc hl			;5eff
	inc de			;5f00
	ld a,(de)			;5f01
	and (ix+002h)		;5f02
	or (hl)			;5f05
	ld (ix+002h),a		;5f06
	inc hl			;5f09
	inc de			;5f0a
	add ix,bc		;5f0b
	ex af,af'			;5f0d   ; la linea de abajo
	dec a			;5f0e
	jp nz,pinta_3_1		;5f0f
	ret			;5f12
pinta_3_2:
	defb 0fdh,062h	;ld iyh,d		;5f13   ; la mascara, en IY
	defb 0fdh,06bh	;ld iyl,e		;5f15
	ld de,00020h		;5f17
	exx			;5f1a
pinta_3_3:
	ex af,af'			;5f1b   ; los tres bytes de la mascara
	ld a,(iy+000h)		;5f1c
	inc iy		;5f1f
	ld b,(iy+000h)		;5f21
	inc iy		;5f24
	ld c,(iy+000h)		;5f26
	inc iy		;5f29
	ld d,0ffh		;5f2b
	scf			;5f2d   ; unos por la izquierda
	rra			;5f2e   ; cuatro puntos a la derecha
	rr b		;5f2f
	rr c		;5f31
	rr d		;5f33
	rra			;5f35
	rr b		;5f36
	rr c		;5f38
	rr d		;5f3a
	rra			;5f3c
	rr b		;5f3d
	rr c		;5f3f
	rr d		;5f41
	rra			;5f43
	rr b		;5f44
	rr c		;5f46
	rr d		;5f48
	and (ix+000h)		;5f4a   ; lo que se deja del fondo
	ld e,a			;5f4d
	ld a,b			;5f4e
	and (ix+001h)		;5f4f
	ld b,a			;5f52
	ld a,c			;5f53
	and (ix+002h)		;5f54
	ld c,a			;5f57
	ld a,d			;5f58
	and (ix+003h)		;5f59
	ld d,a			;5f5c
	exx			;5f5d
	ld d,000h		;5f5e   ; la linea siguiente
	add ix,de		;5f60
	ld a,(hl)			;5f62   ; y ahora la tinta
	inc hl			;5f63
	ld b,(hl)			;5f64
	inc hl			;5f65
	ld c,(hl)			;5f66
	inc hl			;5f67
	rra			;5f68   ; cuatro puntos a la derecha
	rr b		;5f69
	rr c		;5f6b
	rr d		;5f6d
	rra			;5f6f
	rr b		;5f70
	rr c		;5f72
	rr d		;5f74
	rra			;5f76
	rr b		;5f77
	rr c		;5f79
	rr d		;5f7b
	rra			;5f7d
	rr b		;5f7e
	rr c		;5f80
	rr d		;5f82   ; fondo y tinta juntos
	exx			;5f84
	or e			;5f85
	ld (ix-020h),a		;5f86
	ld a,b			;5f89
	exx			;5f8a
	or b			;5f8b
	ld (ix-01fh),a		;5f8c
	ld a,c			;5f8f
	exx			;5f90
	or c			;5f91
	ld (ix-01eh),a		;5f92
	ld a,d			;5f95
	exx			;5f96
	or d			;5f97
	ld (ix-01dh),a		;5f98
	exx			;5f9b
	ex af,af'			;5f9c
	dec a			;5f9d
	jp nz,pinta_3_3		;5f9e
	ret			;5fa1
pinta_2:		; Pinta uno de 2 bytes con su mascara
	call apunta_y_prepara		;5fa2   ; apunta el rectangulo que ocupa y calcula su sitio
	jr nz,pinta_2_2		;5fa5   ; a medias?
	ld bc,00020h		;5fa7   ; 32 bytes por linea
pinta_2_1:
	ex af,af'			;5faa
	ld a,(de)			;5fab   ; la mascara deja el fondo
	and (ix+000h)		;5fac
	or (hl)			;5faf   ; la tinta
	ld (ix+000h),a		;5fb0
	inc hl			;5fb3
	inc de			;5fb4
	ld a,(de)			;5fb5
	and (ix+001h)		;5fb6
	or (hl)			;5fb9
	ld (ix+001h),a		;5fba
	inc hl			;5fbd
	inc de			;5fbe
	add ix,bc		;5fbf   ; la linea de abajo
	ex af,af'			;5fc1
	dec a			;5fc2
	jp nz,pinta_2_1		;5fc3
	ret			;5fc6
pinta_2_2:
	defb 0fdh,062h	;ld iyh,d		;5fc7   ; la mascara, en IY
	defb 0fdh,06bh	;ld iyl,e		;5fc9
	ld de,00020h		;5fcb
	exx			;5fce
	ld e,a			;5fcf
pinta_2_3:
	ld a,(iy+000h)		;5fd0   ; los dos bytes de la mascara
	inc iy		;5fd3
	ld b,(iy+000h)		;5fd5
	inc iy		;5fd8
	ld c,0ffh		;5fda
	scf			;5fdc
	rra			;5fdd   ; cuatro puntos a la derecha
	rr b		;5fde
	rr c		;5fe0
	rra			;5fe2
	rr b		;5fe3
	rr c		;5fe5
	rra			;5fe7
	rr b		;5fe8
	rr c		;5fea
	rra			;5fec
	rr b		;5fed
	rr c		;5fef   ; lo que se deja del fondo
	and (ix+000h)		;5ff1
	ld d,a			;5ff4
	ld a,b			;5ff5
	and (ix+001h)		;5ff6
	ld b,a			;5ff9
	ld a,c			;5ffa
	and (ix+002h)		;5ffb
	ld c,a			;5ffe   ; la linea siguiente
	exx			;5fff
	add ix,de		;6000   ; y ahora la tinta
	ld a,(hl)			;6002
	inc hl			;6003
	ld b,(hl)			;6004
	inc hl			;6005
	ld c,000h		;6006
	rra			;6008   ; cuatro puntos a la derecha
	rr b		;6009
	rr c		;600b
	rra			;600d
	rr b		;600e
	rr c		;6010
	rra			;6012
	rr b		;6013
	rr c		;6015
	rra			;6017
	rr b		;6018
	rr c		;601a
	exx			;601c   ; fondo y tinta juntos
	or d			;601d
	ld (ix-020h),a		;601e
	ld a,b			;6021
	exx			;6022
	or b			;6023
	ld (ix-01fh),a		;6024
	ld a,c			;6027
	exx			;6028
	or c			;6029
	ld (ix-01eh),a		;602a
	dec e			;602d
	jp nz,pinta_2_3		;602e
	ret			;6031
pinta_1:		; Pinta uno de 1 byte con su mascara
	call apunta_y_prepara		;6032   ; apunta el rectangulo que ocupa y calcula su sitio
	jr nz,pinta_1_2		;6035   ; a medias?
	ld bc,00020h		;6037   ; 32 bytes por linea
pinta_1_1:
	ex af,af'			;603a
	ld a,(de)			;603b   ; la mascara deja el fondo
	and (ix+000h)		;603c
	or (hl)			;603f   ; la tinta
	ld (ix+000h),a		;6040
	inc hl			;6043
	inc de			;6044
	add ix,bc		;6045   ; la linea de abajo
	ex af,af'			;6047
	dec a			;6048
	jp nz,pinta_1_1		;6049
	ret			;604c
pinta_1_2:
	defb 0fdh,062h	;ld iyh,d		;604d   ; la mascara, en IY
	defb 0fdh,06bh	;ld iyl,e		;604f
	ld de,00020h		;6051
	exx			;6054
	ld d,a			;6055
pinta_1_3:
	ld a,(iy+000h)		;6056   ; el byte de la mascara
	inc iy		;6059
	ld c,0ffh		;605b
	scf			;605d
	rra			;605e   ; cuatro puntos a la derecha
	rr c		;605f
	rra			;6061
	rr c		;6062
	rra			;6064
	rr c		;6065
	rra			;6067
	rr c		;6068   ; lo que se deja del fondo
	and (ix+000h)		;606a
	ld b,a			;606d
	ld a,c			;606e
	and (ix+001h)		;606f
	ld c,a			;6072
	exx			;6073
	add ix,de		;6074
	ld a,(hl)			;6076   ; y ahora la tinta
	inc hl			;6077
	exx			;6078
	ld e,000h		;6079
	rra			;607b   ; cuatro puntos a la derecha
	rr e		;607c
	rra			;607e
	rr e		;607f
	rra			;6081
	rr e		;6082
	rra			;6084
	rr e		;6085   ; fondo y tinta juntos
	or b			;6087
	ld (ix-020h),a		;6088
	ld a,c			;608b
	or e			;608c
	ld (ix-01fh),a		;608d
	dec d			;6090
	jp nz,pinta_1_3		;6091
	ret			;6094
prepara_copia:		; El alto del dibujo y su sitio en el lienzo
	ld a,(de)			;6095   ; el alto
	ld (060ech),a		;6096
	inc de			;6099
	inc de			;609a
	inc hl			;609b
	inc hl			;609c   ; salta alto y ancho
	jp sitio_en_lienzo		;609d   ; la direccion de
apunta_y_prepara:		; Apunta el rectangulo que ocupa y calcula su sitio; NZ, hay que correrlo cuatro puntos
	ld iy,(0b536h)		;60a0   ; donde se apunta el siguiente rectangulo
	ld a,(de)			;60a4
	ld (iy+000h),a		;60a5   ; su alto
	ld (060ech),a		;60a8
	inc de			;60ab
	ld a,(de)			;60ac   ; su ancho
	add a,a			;60ad
	ld (iy+001h),a		;60ae   ; por dos: va en medias casillas
	inc de			;60b1
	inc hl			;60b2
	inc hl			;60b3
	ld (iy+002h),c		;60b4   ; x
	ld (iy+003h),b		;60b7   ; altura
	ld a,(0b538h)		;60ba   ; uno mas
	inc a			;60bd
	ld (0b538h),a		;60be   ; guarda los rectangulos pintados en esta vuelta
	inc iy		;60c1   ; el sitio del siguiente
	inc iy		;60c3
	inc iy		;60c5
	inc iy		;60c7
	ld (0b536h),iy		;60c9   ; guarda donde se apunta el siguiente rectangulo
sitio_en_lienzo:		; La direccion de (C, B) en el lienzo, en IX
	ld a,c			;60cd
	push hl			;60ce
	ld a,b			;60cf
	ld l,000h		;60d0   ; la altura por 32
	srl a		;60d2
	rr l		;60d4
	rra			;60d6
	rr l		;60d7
	rra			;60d9
	rr l		;60da
	add a,0c0h		;60dc   ; el lienzo
	ld h,a			;60de   ; la x entre dos
	ld a,c			;60df
	srl a		;60e0
	add a,l			;60e2
	ld l,a			;60e3
	push hl			;60e4
	pop ix		;60e5
	pop hl			;60e7
	ex de,hl			;60e8   ; en IX, el lienzo; DE, la mascara
	bit 0,c		;60e9   ; x impar: a medias
	ld a,000h		;60eb
	ret			;60ed
pinta_tiro:		; Pinta un tiro o un huevo: el mismo byte en todas las lineas
	ld a,b			;60ee   ; la altura, de ocho en ocho
	and 0f8h		;60ef
	ld b,a			;60f1
	ld iy,(0b536h)		;60f2   ; donde se apunta el siguiente rectangulo
	ld a,(de)			;60f6
	ld (iy+000h),a		;60f7   ; su alto
	srl a		;60fa
	srl a		;60fc   ; en filas de casillas
	srl a		;60fe
	ld (0612ch),a		;6100
	inc de			;6103
	ld a,(de)			;6104
	ld (iy+001h),a		;6105   ; ancho
	inc de			;6108
	ex de,hl			;6109
	ld d,(hl)			;610a
	inc hl			;610b
	ld e,(hl)			;610c
	ld (iy+002h),c		;610d   ; lo que se pinta
	ld (iy+003h),b		;6110   ; altura
	ld a,b			;6113   ; lo que se deja
	ld l,000h		;6114
	srl a		;6116   ; la altura por 32
	rr l		;6118
	rra			;611a
	rr l		;611b
	rra			;611d
	rr l		;611e
	add a,0c0h		;6120
	ld h,a			;6122   ; el lienzo
	ld a,c			;6123
	srl a		;6124   ; la x entre dos
	jr c,pinta_tiro_corrido		;6126   ; el mismo, a caballo entre dos bytes
	add a,l			;6128   ; impar: a caballo entre dos bytes
	ld l,a			;6129
	ld bc,00020h		;612a   ; la linea siguiente
pinta_tiro_bucle:
	ld a,(hl)			;612d   ; se deja, se pinta
	and e			;612e
	or d			;612f
	ld (hl),a			;6130
	ld a,l			;6131
	add a,c			;6132
	ld l,a			;6133
	ld a,(hl)			;6134
	and e			;6135
	or d			;6136
	ld (hl),a			;6137
	ld a,l			;6138
	add a,c			;6139
	ld l,a			;613a
	ld a,(hl)			;613b
	and e			;613c
	or d			;613d
	ld (hl),a			;613e
	ld a,l			;613f
	add a,c			;6140
	ld l,a			;6141
	ld a,(hl)			;6142
	and e			;6143
	or d			;6144
	ld (hl),a			;6145
	ld a,l			;6146
	add a,c			;6147
	ld l,a			;6148
	ld a,(hl)			;6149
	and e			;614a
	or d			;614b
	ld (hl),a			;614c
	ld a,l			;614d
	add a,c			;614e
	ld l,a			;614f
	ld a,(hl)			;6150
	and e			;6151
	or d			;6152
	ld (hl),a			;6153
	ld a,l			;6154
	add a,c			;6155
	ld l,a			;6156
	ld a,(hl)			;6157
	and e			;6158
	or d			;6159
	ld (hl),a			;615a
	ld a,l			;615b
	add a,c			;615c
	ld l,a			;615d
	ld a,(hl)			;615e
	and e			;615f
	or d			;6160
	ld (hl),a			;6161
	ld a,l			;6162
	add a,c			;6163
	ld l,a			;6164
	inc h			;6165   ; las ocho lineas de la fila de casillas
	djnz pinta_tiro_bucle		;6166
pinta_tiro_apunta:
	ld hl,0b538h		;6168   ; los rectangulos
	ld ix,0b536h		;616b   ; donde se apunta el siguiente rectangulo
	push iy		;616f
	pop de			;6171
	inc de			;6172
	inc de			;6173
	inc de			;6174
	inc de			;6175
	ld (ix+000h),e		;6176
	ld (ix+001h),d		;6179
	inc (hl)			;617c
	ret			;617d   ; uno mas
pinta_tiro_corrido:		; El mismo, a caballo entre dos bytes
	add a,l			;617e
	ld l,a			;617f
	ld a,d			;6180   ; lo que se pinta
	ld bc,008ffh		;6181
	rra			;6184
	rr b		;6185   ; cuatro puntos a la derecha
	rra			;6187
	rr b		;6188
	rra			;618a
	rr b		;618b
	rra			;618d
	rr b		;618e
	ld d,a			;6190
	ld a,e			;6191   ; y lo que se deja, con unos por la izquierda
	rra			;6192
	rr c		;6193
	rra			;6195
	rr c		;6196
	rra			;6198
	rr c		;6199
	rra			;619b
	rr c		;619c
	ld e,a			;619e   ; las filas de casillas
	ld a,(0612ch)		;619f
pinta_tiro_corrido_1:
	ex af,af'			;61a2   ; el byte de la izquierda
	ld a,(hl)			;61a3
	and e			;61a4
	or d			;61a5
	ld (hl),a			;61a6
	inc l			;61a7   ; y el de la derecha
	ld a,(hl)			;61a8
	and c			;61a9
	or b			;61aa
	ld (hl),a			;61ab   ; la linea de abajo, empezando por la derecha
	ld a,l			;61ac
	add a,020h		;61ad
	ld l,a			;61af
	ld a,(hl)			;61b0
	and c			;61b1
	or b			;61b2
	ld (hl),a			;61b3
	dec l			;61b4
	ld a,(hl)			;61b5
	and e			;61b6
	or d			;61b7
	ld (hl),a			;61b8
	ld a,l			;61b9
	add a,020h		;61ba
	ld l,a			;61bc
	ld a,(hl)			;61bd
	and e			;61be
	or d			;61bf
	ld (hl),a			;61c0
	inc l			;61c1
	ld a,(hl)			;61c2
	and c			;61c3
	or b			;61c4
	ld (hl),a			;61c5
	ld a,l			;61c6
	add a,020h		;61c7
	ld l,a			;61c9
	ld a,(hl)			;61ca
	and c			;61cb
	or b			;61cc
	ld (hl),a			;61cd
	dec l			;61ce
	ld a,(hl)			;61cf
	and e			;61d0
	or d			;61d1
	ld (hl),a			;61d2
	ld a,l			;61d3
	add a,020h		;61d4
	ld l,a			;61d6
	ld a,(hl)			;61d7
	and e			;61d8
	or d			;61d9
	ld (hl),a			;61da
	inc l			;61db
	ld a,(hl)			;61dc
	and c			;61dd
	or b			;61de
	ld (hl),a			;61df
	ld a,l			;61e0
	add a,020h		;61e1
	ld l,a			;61e3
	ld a,(hl)			;61e4
	and c			;61e5
	or b			;61e6
	ld (hl),a			;61e7
	dec l			;61e8
	ld a,(hl)			;61e9
	and e			;61ea
	or d			;61eb
	ld (hl),a			;61ec
	ld a,l			;61ed
	add a,020h		;61ee
	ld l,a			;61f0
	ld a,(hl)			;61f1
	and e			;61f2
	or d			;61f3
	ld (hl),a			;61f4
	inc l			;61f5
	ld a,(hl)			;61f6
	and c			;61f7
	or b			;61f8
	ld (hl),a			;61f9
	ld a,l			;61fa
	add a,020h		;61fb
	ld l,a			;61fd
	ld a,(hl)			;61fe
	and c			;61ff
	or b			;6200
	ld (hl),a			;6201
	dec l			;6202
	ld a,(hl)			;6203
	and e			;6204
	or d			;6205
	ld (hl),a			;6206
	ld a,l			;6207
	add a,020h		;6208
	ld l,a			;620a
	inc h			;620b
	ex af,af'			;620c
	dec a			;620d   ; quedan filas?
	jp nz,pinta_tiro_corrido_1		;620e
	jp pinta_tiro_apunta		;6211
pinta_fondo:		; El fondo entero en el lienzo
	ld hl,0c000h		;6214   ; el lienzo
	ld ix,04000h		;6217   ; el fondo
	ld c,018h		;621b   ; 24 filas
pinta_fondo_1:
	ld b,020h		;621d   ; 32 casillas
pinta_fondo_2:
	ld e,(ix+000h)		;621f   ; donde esta su dibujo
	ld d,(ix+001h)		;6222
	inc ix		;6225
	inc ix		;6227
	ld a,(de)			;6229   ; sus ocho lineas
	inc de			;622a
	ld (hl),a			;622b
	ld a,l			;622c
	add a,020h		;622d
	ld l,a			;622f
	ld a,(de)			;6230
	inc de			;6231
	ld (hl),a			;6232
	ld a,l			;6233
	add a,020h		;6234
	ld l,a			;6236
	ld a,(de)			;6237
	inc de			;6238
	ld (hl),a			;6239
	ld a,l			;623a
	add a,020h		;623b
	ld l,a			;623d
	ld a,(de)			;623e
	inc de			;623f
	ld (hl),a			;6240
	ld a,l			;6241
	add a,020h		;6242
	ld l,a			;6244
	ld a,(de)			;6245
	inc de			;6246
	ld (hl),a			;6247
	ld a,l			;6248
	add a,020h		;6249
	ld l,a			;624b
	ld a,(de)			;624c
	inc de			;624d
	ld (hl),a			;624e
	ld a,l			;624f
	add a,020h		;6250
	ld l,a			;6252
	ld a,(de)			;6253
	inc de			;6254
	ld (hl),a			;6255
	ld a,l			;6256
	add a,020h		;6257
	ld l,a			;6259
	ld a,(de)			;625a
	inc de			;625b
	ld (hl),a			;625c
	ld a,l			;625d
	add a,020h		;625e   ; la casilla siguiente
	ld l,a			;6260
	inc l			;6261
	djnz pinta_fondo_2		;6262
	ld l,b			;6264   ; la fila de abajo
	inc h			;6265
	dec c			;6266
	jp nz,pinta_fondo_1		;6267
	ret			;626a
escribe:		; Escribe un texto, directamente en la VRAM
	ld a,(hl)			;626b   ; el caracter
	inc hl			;626c
	cp 020h		;626d   ; espacio
	jp z,escribe_espacio		;626f
	cp 016h		;6272   ; 0x16: situarse
	jp z,escribe_situa		;6274
	ret c			;6277   ; menos de eso: acaba
	push hl			;6278
	ld d,091h		;6279   ; blanco sobre negro
	sub 041h		;627b   ; desde la A
	jr nc,escribe_1		;627d
	add a,02bh		;627f   ; los de antes de la A, detras
	ld d,0b1h		;6281   ; y en azul
escribe_1:
	ld l,a			;6283   ; su sitio en la letra
	ld h,000h		;6284
	ld a,d			;6286
	ld (062d6h),a		;6287   ; a la instruccion de 0x62D5
	add hl,hl			;628a
	add hl,hl			;628b
	add hl,hl			;628c
	ld de,0b3c8h		;628d   ; la letra
	add hl,de			;6290
	ex de,hl			;6291
	ld a,(0548bh)		;6292   ; la fila es el byte alto
	ld h,a			;6295
	ld a,(0548ah)		;6296   ; la columna donde se escribe
	and 0feh		;6299   ; sin la media casilla
	add a,a			;629b
	add a,a			;629c
	ld l,a			;629d   ; la columna, por ocho
	ld a,l			;629e   ; la direccion en la VRAM
	di			;629f
	out (000h),a		;62a0   ; el puerto lo pone el arranque
	ld a,h			;62a2
	or 040h		;62a3
	out (000h),a		;62a5   ; el puerto lo pone el arranque
	ld a,(de)			;62a7   ; las ocho lineas
	inc e			;62a8
	out (000h),a		;62a9   ; el puerto lo pone el arranque
	ld a,(de)			;62ab
	inc e			;62ac
	out (000h),a		;62ad   ; el puerto lo pone el arranque
	ld a,(de)			;62af
	inc e			;62b0
	out (000h),a		;62b1   ; el puerto lo pone el arranque
	ld a,(de)			;62b3
	inc e			;62b4
	out (000h),a		;62b5   ; el puerto lo pone el arranque
	ld a,(de)			;62b7
	inc e			;62b8
	out (000h),a		;62b9   ; el puerto lo pone el arranque
	ld a,(de)			;62bb
	inc e			;62bc
	out (000h),a		;62bd   ; el puerto lo pone el arranque
	ld a,(de)			;62bf
	inc e			;62c0
	out (000h),a		;62c1   ; el puerto lo pone el arranque
	ld a,(de)			;62c3
	inc e			;62c4
	out (000h),a		;62c5   ; el puerto lo pone el arranque
	ld a,(0631ch)		;62c7   ; con color?
	and a			;62ca
	jr z,escribe_2		;62cb
	ld a,l			;62cd
	out (000h),a		;62ce   ; el puerto lo pone el arranque
	ld a,h			;62d0
	or 060h		;62d1   ; la tabla de colores
	out (000h),a		;62d3   ; el puerto lo pone el arranque
	ld a,043h		;62d5   ; el color lo pone 0x6288
	out (098h),a		;62d7   ; ocho lineas del mismo color
	nop			;62d9
	nop			;62da
	out (000h),a		;62db   ; el puerto lo pone el arranque
	nop			;62dd
	nop			;62de
	out (000h),a		;62df   ; el puerto lo pone el arranque
	nop			;62e1
	nop			;62e2
	out (000h),a		;62e3   ; el puerto lo pone el arranque
	nop			;62e5
	nop			;62e6
	out (000h),a		;62e7   ; el puerto lo pone el arranque
	nop			;62e9
	nop			;62ea
	out (000h),a		;62eb   ; el puerto lo pone el arranque
	nop			;62ed
	nop			;62ee
	out (000h),a		;62ef   ; el puerto lo pone el arranque
	nop			;62f1
	nop			;62f2
	out (000h),a		;62f3   ; el puerto lo pone el arranque
	nop			;62f5
	nop			;62f6
escribe_2:
	ei			;62f7
	pop hl			;62f8
	ld a,(0548ah)		;62f9   ; la columna siguiente
	inc a			;62fc
	inc a			;62fd
	ld (0548ah),a		;62fe   ; guarda la columna donde se escribe
	jp escribe		;6301   ; escribe un texto, directamente en la VRAM
escribe_situa:		; El codigo 0x16: columna y fila
	ld a,(hl)			;6304   ; la columna
	ld (0548ah),a		;6305   ; guarda la columna donde se escribe
	inc hl			;6308
	ld a,(hl)			;6309   ; la fila
	ld (0548bh),a		;630a   ; guarda la fila donde se escribe
	inc hl			;630d
	jp escribe		;630e   ; escribe un texto, directamente en la VRAM
escribe_espacio:
	ld a,(0548ah)		;6311   ; una casilla mas
	add a,002h		;6314
	ld (0548ah),a		;6316   ; guarda la columna donde se escribe
	jp escribe		;6319   ; escribe un texto, directamente en la VRAM

; ----------------------------------------------------------------------
; DATOS escribe_color: 0: escribir sin tocar el color
;   0x631c..0x631d  (1 bytes)

; ----------------------------------------------------------------------
; ===== LOS TEXTOS =====
; Un 0x16 lleva detras la columna, en medias casillas, y la fila. Un 0 acaba el texto. El ":" se dibuja como un hueco.
; ----------------------------------------------------------------------
DATA_escribe_color:
	defb 0ffh	; 631c

; ----------------------------------------------------------------------
; DATOS txt_marcador: El marcador: la cifra de las vidas y los puntos, cada
;   uno en su sitio
;   0x631d..0x632b  (14 bytes)
DATA_txt_marcador:
	defb 016h,006h,001h,030h,016h,00ch,001h,030h,030h,030h,030h,030h,030h,000h	; 631d  ...0...000000.

; ----------------------------------------------------------------------
; DATOS txt_preparate: "GET READY PLAYER 1"
;   0x632b..0x6341  (22 bytes)
DATA_txt_preparate:
	defb 016h,00eh,00ch,047h,045h,054h,020h,052h,045h,041h,044h,059h,020h,050h,04ch,041h	; 632b  ...GET READY PLA
	defb 059h,045h,052h,020h,031h,000h	; 633b

; ----------------------------------------------------------------------
; DATOS txt_oleada_2: "WELL DONE  WAVE TWO"
;   0x6341..0x6358  (23 bytes)
DATA_txt_oleada_2:
	defb 016h,00dh,00ch,057h,045h,04ch,04ch,020h,044h,04fh,04eh,045h,020h,020h,057h,041h	; 6341  ...WELL DONE  WA
	defb 056h,045h,020h,054h,057h,04fh,000h	; 6351

; ----------------------------------------------------------------------
; DATOS txt_bien: "ALL RIGHT"
;   0x6358..0x6365  (13 bytes)
DATA_txt_bien:
	defb 016h,017h,00ch,041h,04ch,04ch,020h,052h,049h,047h,048h,054h,000h	; 6358  ...ALL RIGHT.

; ----------------------------------------------------------------------
; DATOS txt_huevos: "BEWARE OF KILLING EGGS"
;   0x6365..0x637f  (26 bytes)
DATA_txt_huevos:
	defb 016h,00ah,00ch,042h,045h,057h,041h,052h,045h,020h,04fh,046h,020h,04bh,049h,04ch	; 6365  ...BEWARE OF KIL
	defb 04ch,049h,04eh,047h,020h,045h,047h,047h,053h,000h	; 6375  LING EGGS.

; ----------------------------------------------------------------------
; DATOS txt_megaphoenix: "BEWARE OF MEGAPHOENIX"
;   0x637f..0x6398  (25 bytes)
DATA_txt_megaphoenix:
	defb 016h,00bh,00ch,042h,045h,057h,041h,052h,045h,020h,04fh,046h,020h,04dh,045h,047h	; 637f  ...BEWARE OF MEG
	defb 041h,050h,048h,04fh,045h,04eh,049h,058h,000h	; 638f  APHOENIX.

; ----------------------------------------------------------------------
; DATOS txt_bien_hecho: "WELL DONE"
;   0x6398..0x63a5  (13 bytes)
DATA_txt_bien_hecho:
	defb 016h,017h,00ch,057h,045h,04ch,04ch,020h,044h,04fh,04eh,045h,000h	; 6398  ...WELL DONE.

; ----------------------------------------------------------------------
; DATOS txt_nave: "DESTROY THE PHOENIXSHIP"
;   0x63a5..0x63c0  (27 bytes)
DATA_txt_nave:
	defb 016h,009h,00ch,044h,045h,053h,054h,052h,04fh,059h,020h,054h,048h,045h,020h,050h	; 63a5  ...DESTROY THE P
	defb 048h,04fh,045h,04eh,049h,058h,053h,048h,049h,050h,000h	; 63b5  HOENIXSHIP.

; ----------------------------------------------------------------------
; DATOS txt_mala_suerte: "BAD LUCK"
;   0x63c0..0x63cc  (12 bytes)
DATA_txt_mala_suerte:
	defb 016h,018h,00ch,042h,041h,044h,020h,04ch,055h,043h,04bh,000h	; 63c0  ...BAD LUCK.

; ----------------------------------------------------------------------
; DATOS txt_acabado: "YOU ARE FINISHED"
;   0x63cc..0x63e0  (20 bytes)
DATA_txt_acabado:
	defb 016h,010h,00ch,059h,04fh,055h,020h,041h,052h,045h,020h,046h,049h,04eh,049h,053h	; 63cc  ...YOU ARE FINIS
	defb 048h,045h,044h,000h	; 63dc

; ----------------------------------------------------------------------
; DATOS txt_premio: "BONUS  0000"
;   0x63e0..0x63ef  (15 bytes)
DATA_txt_premio:
	defb 016h,015h,00ch,042h,04fh,04eh,055h,053h,020h,020h,030h,030h,030h,030h,000h	; 63e0  ...BONUS  0000.

; ----------------------------------------------------------------------
; DATOS txt_nivel: "PREPARE FOR LEVEL 02"
;   0x63ef..0x6407  (24 bytes)
DATA_txt_nivel:
	defb 016h,00ch,00ch,050h,052h,045h,050h,041h,052h,045h,020h,046h,04fh,052h,020h,04ch	; 63ef  ...PREPARE FOR L
	defb 045h,056h,045h,04ch,020h,030h,032h,000h	; 63ff  EVEL 02.

; ----------------------------------------------------------------------
; DATOS txt_menu: El menu: las cinco opciones y el copyright. Tres de ellas se
;   reescriben al cambiarlas
;   0x6407..0x647e  (119 bytes)
DATA_txt_menu:
	defb 016h,012h,002h,04dh,045h,047h,041h,050h,048h,04fh,045h,04eh,049h,058h,016h,012h	; 6407  ...MEGAPHOENIX..
	defb 008h,031h,020h,053h,054h,041h,052h,054h,016h,012h,00ah,032h,020h,04fh,04eh,045h	; 6417  .1 START...2 ONE
	defb 020h,050h,04ch,041h,059h,045h,052h,016h,012h,00ch,033h,020h,04bh,045h,059h,042h	; 6427   PLAYER...3 KEYB
	defb 04fh,041h,052h,044h,016h,012h,00eh,034h,020h,052h,045h,044h,045h,046h,049h,04eh	; 6437  OARD...4 REDEFIN
	defb 045h,016h,012h,010h,035h,020h,04dh,055h,053h,049h,043h,020h,04fh,046h,046h,020h	; 6447  E...5 MUSIC OFF 
	defb 020h,020h,020h,020h,016h,000h,017h,043h,04fh,050h,059h,052h,049h,047h,048h,054h	; 6457      ...COPYRIGHT
	defb 020h,031h,039h,039h,031h,020h,044h,049h,04eh,041h,04dh,049h,043h,020h,053h,04fh	; 6467   1991 DINAMIC SO
	defb 046h,054h,057h,041h,052h,045h,000h	; 6477

; ----------------------------------------------------------------------
; DATOS txt_autores: Los autores, que salen si no se toca nada
;   0x647e..0x6541  (195 bytes)
DATA_txt_autores:
	defb 016h,006h,007h,020h,020h,020h,020h,050h,052h,04fh,047h,052h,041h,04dh,020h,020h	; 647e  ...    PROGRAM  
	defb 050h,041h,042h,04ch,04fh,020h,041h,052h,049h,05ah,041h,016h,006h,008h,020h,020h	; 648e  PABLO ARIZA...  
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,04dh,041h,052h,043h,04fh	; 649e             MARCO
	defb 053h,020h,04ah,04fh,055h,052h,04fh,04eh,016h,006h,00ah,020h,020h,020h,047h,052h	; 64ae  S JOURON...   GR
	defb 041h,050h,048h,049h,043h,053h,020h,020h,053h,04eh,041h,054h,043h,048h,04fh,016h	; 64be  APHICS  SNATCHO.
	defb 006h,00bh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,052h	; 64ce  ..             R
	defb 055h,042h,045h,04eh,020h,052h,055h,042h,049h,04fh,016h,006h,00dh,020h,020h,020h	; 64de  UBEN RUBIO...   
	defb 020h,020h,020h,04dh,055h,053h,049h,043h,020h,020h,04ah,04fh,053h,045h,020h,041h	; 64ee     MUSIC  JOSE A
	defb 020h,04dh,041h,052h,054h,049h,04eh,016h,006h,00fh,050h,052h,04fh,044h,055h,043h	; 64fe   MARTIN...PRODUC
	defb 045h,044h,020h,042h,059h,020h,020h,056h,049h,043h,054h,04fh,052h,020h,052h,055h	; 650e  ED BY  VICTOR RU
	defb 049h,05ah,016h,006h,011h,020h,020h,054h,048h,041h,04eh,04bh,053h,020h,054h,04fh	; 651e  IZ...  THANKS TO
	defb 020h,020h,046h,045h,052h,04eh,041h,04eh,044h,04fh,020h,04ah,049h,04dh,045h,04eh	; 652e    FERNANDO JIMEN
	defb 045h,05ah,000h	; 653e

; ----------------------------------------------------------------------
; DATOS opcion_jugadores: 1, dos jugadores; detras, los dos textos
;   0x6541..0x6552  (17 bytes)
DATA_opcion_jugadores:
	defb 000h,04fh,04eh,045h,020h,050h,04ch,041h,059h,054h,057h,04fh,020h,050h,04ch,041h	; 6541  .ONE PLAYTWO PLA
	defb 059h	; 6551

; ----------------------------------------------------------------------
; DATOS opcion_mandos: El mando elegido y los cuatro textos
;   0x6552..0x6573  (33 bytes)
DATA_opcion_mandos:
	defb 000h,04bh,045h,059h,042h,04fh,041h,052h,044h,04ah,04fh,059h,053h,054h,049h,043h	; 6552  .KEYBOARDJOYSTIC
	defb 04bh,04bh,045h,059h,053h,03ah,04ah,04fh,059h,04ah,04fh,059h,053h,03ah,04bh,045h	; 6562  KKEYS:JOYJOYS:KE
	defb 059h	; 6572

; ----------------------------------------------------------------------
; DATOS opcion_musica: 0, la partida sin musica; 1, con ella. Detras, los dos
;   textos
;   0x6573..0x6584  (17 bytes)
DATA_opcion_musica:
	defb 000h,04fh,046h,046h,020h,020h,020h,020h,020h,04fh,04eh,03ah,020h,020h,020h,020h	; 6573  .OFF     ON:    
	defb 020h	; 6583

; ----------------------------------------------------------------------
; DATOS txt_teclas: "HALT", "ABORT", "LEFT", "RIGHT", "SHIELD" y "FIRE"
;   0x6584..0x65b8  (52 bytes)
DATA_txt_teclas:
	defb 016h,01ch,00ch,048h,041h,04ch,054h,000h,016h,01bh,00ch,041h,042h,04fh,052h,054h	; 6584  ...HALT....ABORT
	defb 000h,016h,01ch,00ch,04ch,045h,046h,054h,000h,016h,01bh,00ch,052h,049h,047h,048h	; 6594  ....LEFT....RIGH
	defb 054h,000h,016h,01ah,00ch,053h,048h,049h,045h,04ch,044h,000h,016h,01ch,00ch,046h	; 65a4  T....SHIELD....F
	defb 049h,052h,045h,000h	; 65b4

; ----------------------------------------------------------------------
; DATOS txt_records: "BEST SCORES"
;   0x65b8..0x65c7  (15 bytes)
DATA_txt_records:
	defb 016h,015h,002h,042h,045h,053h,054h,020h,053h,043h,04fh,052h,045h,053h,000h	; 65b8  ...BEST SCORES.

; ----------------------------------------------------------------------
; DATOS txt_nombre: "ENTER NAME PLAYER 1"
;   0x65c7..0x65dd  (22 bytes)
DATA_txt_nombre:
	defb 016h,00dh,002h,045h,04eh,054h,045h,052h,020h,04eh,041h,04dh,045h,020h,050h,04ch	; 65c7  ...ENTER NAME PL
	defb 041h,059h,045h,052h,020h,031h	; 65d7

; ----------------------------------------------------------------------
; DATOS tabla_records: Los diez records: situacion, seis letras, un espacio y
;   seis cifras
;   0x65dd..0x667e  (161 bytes)
DATA_tabla_records:
	defb 016h,013h,005h,04dh,041h,052h,043h,04fh,053h,020h,030h,036h,030h,030h,030h,030h	; 65dd  ...MARCOS 060000
	defb 016h,013h,007h,050h,041h,042h,04ch,04fh,03ah,020h,030h,034h,034h,030h,030h,030h	; 65ed  ...PABLO: 044000
	defb 016h,013h,009h,056h,049h,043h,054h,04fh,052h,020h,030h,034h,030h,030h,030h,030h	; 65fd  ...VICTOR 040000
	defb 016h,013h,00bh,04eh,041h,043h,048h,04fh,03ah,020h,030h,033h,030h,030h,030h,030h	; 660d  ...NACHO: 030000
	defb 016h,013h,00dh,050h,04fh,04ch,04fh,04ch,04fh,020h,030h,032h,036h,030h,030h,030h	; 661d  ...POLOLO 026000
	defb 016h,013h,00fh,044h,041h,04eh,049h,045h,04ch,020h,030h,032h,030h,030h,030h,030h	; 662d  ...DANIEL 020000
	defb 016h,013h,011h,04ah,04fh,053h,045h,03ah,03ah,020h,030h,031h,030h,030h,030h,030h	; 663d  ...JOSE:: 010000
	defb 016h,013h,013h,059h,04fh,04ch,041h,04eh,044h,020h,030h,030h,036h,030h,030h,030h	; 664d  ...YOLAND 006000
	defb 016h,013h,015h,044h,041h,04ch,045h,03ah,03ah,020h,030h,030h,034h,030h,030h,030h	; 665d  ...DALE:: 004000
	defb 016h,013h,017h,043h,04fh,04fh,050h,045h,052h,020h,030h,030h,032h,030h,030h,030h	; 666d  ...COOPER 002000
	defb 000h	; 667d

; ----------------------------------------------------------------------
; DATOS dificultad: Lo que cambia con el nivel: donde y los ocho valores. Un
;   0x0000 lo cierra
;   0x667e..0x66ee  (112 bytes)

; ----------------------------------------------------------------------
; Cada linea lleva la direccion de un numero metido en una instruccion y lo que vale en los niveles 1 a 8. Del 8 en adelante no cambia nada.
; ----------------------------------------------------------------------
DATA_dificultad:
	defb 092h,084h,002h,003h,004h,005h,006h,007h,008h,00ah	; 667e  ..........
	defb 0a1h,084h,006h,005h,005h,004h,003h,003h,002h,001h	; 6688  ..........
	defb 0bch,084h,0b8h,0b0h,0a8h,0a0h,098h,090h,088h,080h	; 6692  ..........
	defb 0c0h,076h,01fh,01fh,00fh,00fh,007h,003h,003h,001h	; 669c  .v........
	defb 0cbh,076h,00fh,00fh,007h,007h,007h,003h,003h,001h	; 66a6  .v........
	defb 0fah,082h,01eh,01ah,016h,012h,00eh,00ah,006h,004h	; 66b0  ..........
	defb 0c6h,079h,03fh,01fh,00fh,00fh,007h,007h,003h,001h	; 66ba  .y?.......
	defb 0dah,079h,00bh,00ah,009h,008h,007h,006h,005h,004h	; 66c4  .y........
	defb 052h,074h,01fh,00fh,00fh,007h,003h,003h,003h,001h	; 66ce  Rt........
	defb 05eh,075h,01fh,00fh,00fh,007h,007h,003h,003h,001h	; 66d8  ^u........
	defb 095h,085h,000h,005h,00ah,00fh,017h,01eh,023h,028h	; 66e2  ........#(
	defb 000h,000h	; 66ec

; ----------------------------------------------------------------------
; DATOS colores_pantalla: El color de cada una de las 768 casillas: tinta y
;   papel
;   0x66ee..0x69ee  (768 bytes)
DATA_colores_pantalla:
	defb 051h,071h,071h,0b1h,0b1h,0b1h,041h,051h,051h,051h,051h,051h,0d1h,081h,081h,081h,081h,081h,081h,0d1h,051h,051h,051h,051h,051h,041h,0b1h,0b1h,0b1h,051h,071h,071h	; 66ee  Qqq...AQQQQQ........QQQQQA...Qqq
	defb 051h,051h,071h,081h,041h,041h,031h,031h,031h,031h,031h,031h,0d1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0d1h,031h,031h,031h,031h,031h,031h,041h,041h,081h,051h,051h,071h	; 670e  QQq.AA111111........111111AA.QQq
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; 672e  ................................
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; 674e  ................................
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0f1h,0f1h,0f1h	; 676e  ................................
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0f1h,0f1h,0e1h,0e1h,0e1h	; 678e  ................................
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0f1h,0f1h,0f1h,0f1h,0e1h,0e1h,0e1h,0e1h	; 67ae  ................................
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0f1h,0f1h,0e1h,0e1h,0a1h,0a1h,031h,031h	; 67ce  ..............................11
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0f1h,0e1h,0e1h,0a1h,0a1h,031h,031h,031h	; 67ee  .............................111
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0f1h,0e1h,0a1h,0a1h,0a1h,031h,0c1h,0c1h	; 680e  .............................1..
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0e1h,0e1h,0a1h,0a1h,0a1h,0c1h,0c1h,0c1h	; 682e  ................................
	defb 0e1h,0e1h,0e1h,0f1h,071h,071h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0e1h,0e1h,0a1h,0a1h,031h,0c1h,0c1h,0c1h	; 684e  ....qq......................1...
	defb 0e1h,0e1h,0f1h,0f1h,071h,051h,051h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0e1h,0e1h,0a1h,031h,031h,0c1h,0c1h,0c1h	; 686e  ....qQQ....................11...
	defb 0e1h,0f1h,0f1h,071h,071h,051h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0a1h,0a1h,0a1h,031h,031h,0c1h,0c1h,0c1h	; 688e  ...qqQ.....................11...
	defb 0e1h,0f1h,071h,071h,071h,051h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0e1h,0a1h,031h,031h,031h,0e1h,0c1h,0c1h	; 68ae  ..qqqQ....................111...
	defb 0e1h,0f1h,071h,071h,051h,051h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,031h,031h,031h,031h,0a1h,0c1h,0c1h	; 68ce  ..qqQQ...................1111...
	defb 0e1h,071h,071h,051h,051h,051h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,031h,031h,031h,031h,031h,031h,0c1h	; 68ee  .qqQQQ...................111111.
	defb 0e1h,0e1h,071h,051h,051h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,031h,031h,031h,031h,031h,0c1h	; 690e  ..qQQ.....................11111.
	defb 0e1h,0e1h,0e1h,051h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,031h,031h,031h,031h,0e1h	; 692e  ...Q.......................1111.
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; 694e  ................................
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; 696e  ................................
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; 698e  ................................
	defb 071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 69ae  qqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqq
	defb 071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 69ce  qqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqq

; ======================================================================
; CODIGO 0x69ee..0x6a6c  (126 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA NAVE DEL JUGADOR =====
; ----------------------------------------------------------------------
mueve_escudo:		; Gasta el escudo o lo recarga
	ld a,(083a7h)		;69ee   ; recargando?
	and a			;69f1
	jr nz,recarga_escudo		;69f2
	ld a,(07bafh)		;69f4   ; la nave lleva escudo?
	cp 003h		;69f7
	jr nz,mueve_escudo_1		;69f9
	ld a,(083a8h)		;69fb   ; parpadea
	cpl			;69fe
	ld (083a8h),a		;69ff   ; guarda 0xFF: en esta vuelta no se pinta la nave
	ld a,(083a6h)		;6a02   ; las vueltas hasta el paso siguiente del escudo
	dec a			;6a05   ; cada dos vueltas
	jr z,mueve_escudo_paso		;6a06
	ld (083a6h),a		;6a08   ; guarda las vueltas hasta el paso siguiente del escudo
mueve_escudo_1:
	ret			;6a0b
mueve_escudo_paso:
	ld a,002h		;6a0c   ; dos vueltas mas
	ld (083a6h),a		;6a0e   ; guarda las vueltas hasta el paso siguiente del escudo
	ld a,(083a3h)		;6a11   ; las vueltas que le quedan al escudo sin carga
	and a			;6a14   ; con el escudo de regalo?
	jr z,mueve_escudo_gasta		;6a15
	dec a			;6a17
	ld (083a3h),a		;6a18   ; guarda las vueltas que le quedan al escudo sin carga
	jr z,mueve_escudo_acaba		;6a1b   ; se acabo
	ret			;6a1d   ; se acabo
mueve_escudo_gasta:
	ld a,009h		;6a1e   ; el efecto 9
	call pide_efecto		;6a20   ; pide el efecto A
	ld a,(083a2h)		;6a23   ; la carga
	dec a			;6a26   ; dos menos
	dec a			;6a27
	ld (083a2h),a		;6a28   ; guarda la carga del escudo: 24 es llena
	jr nz,mueve_escudo_1		;6a2b
	ld a,003h		;6a2d   ; sin carga: tres pasos mas
	ld (083a3h),a		;6a2f   ; guarda las vueltas que le quedan al escudo sin carga
	jr mueve_escudo_1		;6a32
mueve_escudo_acaba:		; Se acabo: a recargar
	ld a,001h		;6a34   ; a recargar
	ld (083a7h),a		;6a36   ; guarda 1: el escudo se esta recargando
	ld a,004h		;6a39
	ld (083a6h),a		;6a3b   ; guarda las vueltas hasta el paso siguiente del escudo
	ld a,001h		;6a3e   ; la nave, sin escudo
	ld (07bafh),a		;6a40   ; guarda el estado de la nave
	ret			;6a43
recarga_escudo:
	ld a,(083a6h)		;6a44   ; las vueltas hasta el paso siguiente del escudo
	dec a			;6a47
	jr z,recarga_escudo_1		;6a48
	ld (083a6h),a		;6a4a   ; guarda las vueltas hasta el paso siguiente del escudo
	ret			;6a4d
recarga_escudo_1:
	ld a,002h		;6a4e   ; cada dos vueltas
	ld (083a6h),a		;6a50   ; guarda las vueltas hasta el paso siguiente del escudo
	ld a,(083a2h)		;6a53   ; la carga del escudo: 24 es llena
	inc a			;6a56
	ld (083a2h),a		;6a57   ; uno mas
	cp 018h		;6a5a
	jr c,mueve_escudo_1		;6a5c   ; 24: llena
	ld a,018h		;6a5e   ; llena
	ld (083a2h),a		;6a60   ; guarda la carga del escudo: 24 es llena
	xor a			;6a63   ; ya se puede volver a usar
	ld (083a7h),a		;6a64   ; guarda 1: el escudo se esta recargando
	xor a			;6a67
	ld (06a6ch),a		;6a68   ; guarda no se ha visto que nadie la lea
	ret			;6a6b

; ----------------------------------------------------------------------
; DATOS var_escudo: Se escribe al empezar y al recargar; no se ha visto que
;   nadie la lea
;   0x6a6c..0x6a6d  (1 bytes)
DATA_var_escudo:
	defb 000h	; 6a6c

; ======================================================================
; CODIGO 0x6a6d..0x6d94  (807 bytes)
; ======================================================================


pinta_nave:		; Pinta la nave, con su inclinacion y sus canones, o su explosion
	ld ix,07bach		;6a6d   ; la x de la nave
	ld a,(ix+003h)		;6a71   ; el estado: 0 nada, 1 viva, 2 estalla, 3 con escudo
	and a			;6a74
	ret z			;6a75
	cp 002h		;6a76   ; no hay nave
	jr z,pinta_explosion		;6a78   ; estalla
	ld a,(ix+005h)		;6a7a   ; hacia donde se inclina
	and a			;6a7d
	jr z,pinta_nave_4		;6a7e
	cp 001h		;6a80   ; recta?
	jr nz,pinta_nave_1		;6a82
	ld a,(ix+002h)		;6a84   ; mas inclinada
	inc a			;6a87   ; hasta 7
	cp 008h		;6a88
	jr nz,pinta_nave_3		;6a8a
	jr pinta_nave_2		;6a8c
pinta_nave_1:
	ld a,(ix+002h)		;6a8e   ; se va poniendo recta
	dec a			;6a91
	cp 0ffh		;6a92
	jr nz,pinta_nave_3		;6a94
pinta_nave_2:
	xor a			;6a96   ; ya
	ld (ix+005h),a		;6a97   ; hacia donde se inclina
pinta_nave_3:
	ld (ix+002h),a		;6a9a   ; la inclinacion: 0 a 7
pinta_nave_4:
	ld hl,07bdfh		;6a9d   ; los dibujos
	sla a		;6aa0   ; por cuatro: tinta y mascara
	sla a		;6aa2
	ld b,000h		;6aa4
	ld c,a			;6aa6
	add hl,bc			;6aa7
	ld e,(hl)			;6aa8
	inc hl			;6aa9
	ld d,(hl)			;6aaa
	inc hl			;6aab
	ld a,(hl)			;6aac
	inc hl			;6aad
	ld h,(hl)			;6aae
	ld l,a			;6aaf
	ld c,(ix+000h)		;6ab0   ; su x
	ld b,(ix+001h)		;6ab3   ; en el parpadeo no se pinta
	ld a,(083a8h)		;6ab6   ; 0xFF: en esta vuelta no se pinta la nave
	and a			;6ab9
	jr nz,pinta_nave_5		;6aba
	push ix		;6abc
	call pinta_3		;6abe   ; la pinta
	pop ix		;6ac1
pinta_nave_5:
	ld a,(ix+004h)		;6ac3   ; que nave es
	add a,a			;6ac6
	ld l,a			;6ac7
	ld h,000h		;6ac8
	ld de,07bcfh		;6aca   ; las rutinas del canon
	add hl,de			;6acd
	ld a,(hl)			;6ace
	inc hl			;6acf
	ld h,(hl)			;6ad0
	ld l,a			;6ad1   ; la que toca
	jp (hl)			;6ad2
pinta_explosion:		; Un dibujo de los ocho de la explosion
	ld a,(ix+000h)		;6ad3   ; sin salirse por la derecha
	cp 036h		;6ad6
	jr c,pinta_explosion_1		;6ad8
	ld a,036h		;6ada
	ld (ix+000h),a		;6adc   ; su x
pinta_explosion_1:
	ld hl,07c90h		;6adf   ; los dibujos de la explosion
	ld a,(07c8eh)		;6ae2   ; cada uno, dos vueltas
	dec a			;6ae5
	jr z,pinta_explosion_2		;6ae6
	ld (07c8eh),a		;6ae8   ; guarda 1 o 2: cada dibujo dura dos vueltas
	ld a,(07c8dh)		;6aeb   ; el dibujo de la explosion de la nave
	jr pinta_explosion_3		;6aee
pinta_explosion_2:
	ld a,002h		;6af0
	ld (07c8eh),a		;6af2   ; guarda 1 o 2: cada dibujo dura dos vueltas
	ld a,(07c8dh)		;6af5   ; el dibujo de la explosion de la nave
	inc a			;6af8   ; el siguiente
	cp (hl)			;6af9   ; era el ultimo
	jr z,acaba_explosion		;6afa   ; una vida menos
	ld (07c8dh),a		;6afc   ; guarda el dibujo de la explosion de la nave
pinta_explosion_3:
	inc hl			;6aff
	add a,a			;6b00   ; por seis
	ld c,a			;6b01
	add a,a			;6b02
	add a,c			;6b03
	add a,l			;6b04
	ld l,a			;6b05
	ld a,h			;6b06
	adc a,000h		;6b07
	ld h,a			;6b09
	ld a,(hl)			;6b0a   ; el corrimiento, dentro de la pantalla
	ld c,(ix+000h)		;6b0b   ; su x
	add a,c			;6b0e
	cp 038h		;6b0f
	jr nc,pinta_explosion_4		;6b11
	ld c,a			;6b13
pinta_explosion_4:
	inc hl			;6b14
	ld a,(hl)			;6b15
	ld b,(ix+001h)		;6b16   ; su altura
	add a,b			;6b19
	cp 0beh		;6b1a
	jr nc,pinta_explosion_5		;6b1c
	ld b,a			;6b1e
pinta_explosion_5:
	inc hl			;6b1f   ; la tinta
	ld e,(hl)			;6b20
	inc hl			;6b21
	ld d,(hl)			;6b22   ; la mascara
	inc hl			;6b23
	ld a,(hl)			;6b24
	inc hl			;6b25
	ld h,(hl)			;6b26
	ld l,a			;6b27
	call pinta		;6b28   ; pinta un dibujo, segun su ancho
	ret			;6b2b
acaba_explosion:		; Una vida menos
	xor a			;6b2c   ; ya no hay nave
	ld (07bafh),a		;6b2d   ; guarda el estado de la nave
	call quita_vida		;6b30   ; una vida menos
	ret			;6b33
lee_mandos:		; Mueve la nave y dispara segun los mandos
	call enfria_canones		;6b34   ; una vuelta menos hasta que cada canon pueda disparar
	ld ix,07bach		;6b37   ; la x de la nave
	ld a,(ix+003h)		;6b3b   ; el estado: 0 nada, 1 viva, 2 estalla, 3 con escudo
	and a			;6b3e   ; o esta estallando
	ret z			;6b3f   ; no hay nave
	cp 002h		;6b40
	ret z			;6b42
	ld a,(083a7h)		;6b43   ; recargando: sin escudo
	and a			;6b46
	jr nz,lee_derecha		;6b47
	ld a,(083a3h)		;6b49   ; escudo de regalo: se puede mover y disparar
	and a			;6b4c
	jr nz,lee_derecha		;6b4d
	ld a,(ix+003h)		;6b4f   ; el estado: 0 nada, 1 viva, 2 estalla, 3 con escudo
	cp 003h		;6b52
	jp z,lee_disparo		;6b54   ; con el escudo puesto no se mueve
	ld a,(0537eh)		;6b57   ; el escudo?
	and a			;6b5a
	jr nz,lee_derecha		;6b5b
	ld a,(ix+003h)		;6b5d   ; el estado: 0 nada, 1 viva, 2 estalla, 3 con escudo
	cp 003h		;6b60
	jr z,lee_disparo		;6b62
	ld (ix+003h),003h		;6b64   ; si: se lo pone
	jr lee_disparo		;6b68
lee_derecha:
	ld a,(0537dh)		;6b6a   ; derecha?
	and a			;6b6d
	jr nz,lee_izquierda		;6b6e
	ld a,(ix+004h)		;6b70   ; hasta donde llega, segun la nave
	cp 002h		;6b73
	jr z,lee_derecha_1		;6b75
	cp 003h		;6b77
	jr z,lee_derecha_3		;6b79
	ld a,(ix+000h)		;6b7b   ; su x
	cp 03ah		;6b7e
	jr lee_derecha_2		;6b80
lee_derecha_1:
	ld a,(ix+000h)		;6b82   ; su x
	cp 037h		;6b85
lee_derecha_2:
	ret nc			;6b87   ; ya esta en el borde
	ld a,001h		;6b88
	ld (ix+005h),a		;6b8a   ; se inclina
	inc (ix+000h)		;6b8d   ; cuatro puntos a la derecha
	jr lee_disparo		;6b90
lee_derecha_3:
	ld a,(ix+000h)		;6b92   ; su x
	cp 036h		;6b95
	jr lee_derecha_2		;6b97
lee_izquierda:
	ld a,(0537ch)		;6b99   ; izquierda?
	and a			;6b9c
	jr nz,lee_disparo		;6b9d
	ld a,(ix+004h)		;6b9f   ; hasta donde llega, segun la nave
	cp 002h		;6ba2
	jr z,lee_izquierda_1		;6ba4
	cp 003h		;6ba6
	jr z,lee_izquierda_4		;6ba8
	ld a,(ix+000h)		;6baa   ; su x
	and a			;6bad
	jr lee_izquierda_2		;6bae
lee_izquierda_1:
	ld a,(ix+000h)		;6bb0   ; su x
	cp 003h		;6bb3
lee_izquierda_2:
	ret z			;6bb5   ; ya esta en el borde
	ld a,(ix+002h)		;6bb6   ; la inclinacion: 0 a 7
	and a			;6bb9
	jr nz,lee_izquierda_3		;6bba
	ld a,008h		;6bbc   ; inclinada del todo
	ld (ix+002h),a		;6bbe   ; la inclinacion: 0 a 7
	ld a,002h		;6bc1
	ld (ix+005h),a		;6bc3   ; hacia donde se inclina
lee_izquierda_3:
	dec (ix+000h)		;6bc6   ; cuatro puntos a la izquierda
	jr lee_disparo		;6bc9
lee_izquierda_4:
	ld a,(ix+000h)		;6bcb   ; su x
	cp 004h		;6bce
	jr lee_izquierda_2		;6bd0
lee_disparo:
	ld a,(0537fh)		;6bd2   ; disparo?
	and a			;6bd5
	jr nz,lee_disparo_1		;6bd6
	ld h,000h		;6bd8
	ld a,(ix+004h)		;6bda   ; que nave es
	ld b,a			;6bdd
	add a,a			;6bde
	ld l,a			;6bdf
	ld de,07bd7h		;6be0   ; la ficha de su canon
	add hl,de			;6be3
	ld a,(hl)			;6be4
	inc hl			;6be5
	ld h,(hl)			;6be6
	ld l,a			;6be7
	inc hl			;6be8   ; tiene un tiro a medias?
	inc hl			;6be9
	inc hl			;6bea
	ld a,(hl)			;6beb
	and a			;6bec
	jr nz,lee_disparo_1		;6bed
	inc hl			;6bef
	inc hl			;6bf0   ; esta esperando?
	ld a,(hl)			;6bf1
	and a			;6bf2
	jr nz,lee_disparo_1		;6bf3
	inc hl			;6bf5   ; cuanto espera
	ld a,(hl)			;6bf6
	dec hl			;6bf7
	ld (hl),a			;6bf8
	dec hl			;6bf9   ; a disparar
	dec hl			;6bfa
	ld a,001h		;6bfb
	ld (hl),a			;6bfd
	ld a,b			;6bfe   ; las naves 3 y 4 disparan tambien el canon de la 2
	cp 002h		;6bff
	jr c,lee_disparo_1		;6c01
	ld hl,07bbdh		;6c03   ; si no espera
	ld a,(hl)			;6c06
	and a			;6c07
	jr nz,lee_disparo_1		;6c08
	ld a,(07bbfh)		;6c0a
	and a			;6c0d
	jr nz,lee_disparo_1		;6c0e
	inc a			;6c10
	ld (hl),a			;6c11   ; su espera
	ld a,(07bc0h)		;6c12
	ld (07bbfh),a		;6c15
lee_disparo_1:
	ret			;6c18
enfria_canones:		; Una vuelta menos hasta que cada canon pueda disparar
	ld hl,07bb8h		;6c19   ; el canon de la nave 1
	ld a,(hl)			;6c1c
	and a			;6c1d
	jr z,enfria_canones_1		;6c1e
	dec (hl)			;6c20
enfria_canones_1:
	ld hl,07bbfh		;6c21   ; el de la 2
	ld a,(hl)			;6c24
	and a			;6c25
	jr z,enfria_canones_2		;6c26
	dec (hl)			;6c28
enfria_canones_2:
	ld hl,07bc6h		;6c29   ; el de la 3
	ld a,(hl)			;6c2c
	and a			;6c2d
	jr z,enfria_canones_3		;6c2e
	dec (hl)			;6c30
enfria_canones_3:
	ld hl,07bcdh		;6c31   ; el de la 4
	ld a,(hl)			;6c34
	and a			;6c35
	jr z,enfria_canones_4		;6c36
	dec (hl)			;6c38
enfria_canones_4:
	ret			;6c39
canon_1:		; La nave 1: un tiro estrecho
	xor a			;6c3a   ; tiro estrecho
	ld (07c89h),a		;6c3b   ; guarda 1: el tiro es ancho
	inc a			;6c3e
	ld (07c8bh),a		;6c3f   ; guarda lo que el tiro sale hacia la derecha
	ld a,(ix+000h)		;6c42   ; su x
	ld hl,07bb3h		;6c45   ; su ficha
	add a,001h		;6c48   ; cuatro puntos a la derecha de la nave
	ld c,a			;6c4a
	ld (hl),a			;6c4b
	ld a,(ix+001h)		;6c4c   ; su altura
	sub 008h		;6c4f
	ld b,a			;6c51   ; ocho mas arriba
	inc hl			;6c52
	ld (hl),a			;6c53
	inc hl			;6c54
	ld a,(hl)			;6c55
	ld hl,07c03h		;6c56
	ld ix,07bb3h		;6c59
	push af			;6c5d
	ld a,010h		;6c5e   ; 16 mas arriba
	ld (07c8ah),a		;6c60   ; guarda lo que el tiro sale por encima
	ld a,014h		;6c63   ; el efecto 0x14
	ld (06d94h),a		;6c65
	pop af			;6c68
	call mueve_canon		;6c69   ; el dibujo del canon, y el tiro cuando le toca
	ld a,(083a8h)		;6c6c   ; parpadea?
	and a			;6c6f
	jr nz,canon_1_1		;6c70
	call pinta_2		;6c72   ; el canon
canon_1_1:
	ret			;6c75
canon_2:		; La nave 2: un tiro ancho
	ld a,001h		;6c76   ; tiro ancho
	ld (07c89h),a		;6c78   ; guarda 1: el tiro es ancho
	ld (07c8bh),a		;6c7b   ; guarda lo que el tiro sale hacia la derecha
	ld a,(ix+000h)		;6c7e   ; su x
	ld hl,07bbah		;6c81   ; su ficha
	add a,001h		;6c84
	ld c,a			;6c86
	ld (hl),a			;6c87
	ld a,(ix+001h)		;6c88   ; su altura
	sub 008h		;6c8b
	ld b,a			;6c8d
	inc hl			;6c8e
	ld (hl),a			;6c8f
	inc hl			;6c90
	ld a,(hl)			;6c91
	ld hl,07c17h		;6c92
	ld ix,07bbah		;6c95
	push af			;6c99
	ld a,020h		;6c9a   ; 32 mas arriba
	ld (07c8ah),a		;6c9c   ; guarda lo que el tiro sale por encima
	ld a,013h		;6c9f   ; el efecto 0x13
	ld (06d94h),a		;6ca1
	pop af			;6ca4
	call mueve_canon		;6ca5   ; el dibujo del canon, y el tiro cuando le toca
	ld a,(083a8h)		;6ca8   ; 0xFF: en esta vuelta no se pinta la nave
	and a			;6cab
	jr nz,canon_2_1		;6cac
	call pinta_2		;6cae   ; el canon
canon_2_1:
	ret			;6cb1
canon_3:		; La nave 3: el canon de la 2 y dos mas a los lados, estrechos
	push ix		;6cb2
	call canon_2		;6cb4   ; el del centro
	pop ix		;6cb7
	xor a			;6cb9
	ld (07c89h),a		;6cba   ; estrecho
	ld (07c8bh),a		;6cbd   ; guarda lo que el tiro sale hacia la derecha
	inc a			;6cc0
	ld (07c8ch),a		;6cc1   ; el segundo tambien, si dispara
	ld a,(ix+000h)		;6cc4   ; su x
	ld hl,07bc1h		;6cc7
	add a,0fdh		;6cca   ; a la izquierda
	ld c,a			;6ccc
	ld (hl),a			;6ccd
	ld a,(ix+001h)		;6cce   ; su altura
	inc a			;6cd1
	ld b,a			;6cd2
	inc hl			;6cd3
	ld (hl),a			;6cd4
	inc hl			;6cd5
	ld a,(hl)			;6cd6
	ld hl,07c2bh		;6cd7
	ld ix,07bc1h		;6cda
	push af			;6cde
	ld a,010h		;6cdf   ; 16 mas arriba
	ld (07c8ah),a		;6ce1   ; guarda lo que el tiro sale por encima
	ld a,0ffh		;6ce4   ; sin efecto: ya suena el del centro
	ld (06d94h),a		;6ce6
	pop af			;6ce9
	call mueve_canon		;6cea   ; el dibujo del canon, y el tiro cuando le toca
	ld a,(083a8h)		;6ced   ; 0xFF: en esta vuelta no se pinta la nave
	and a			;6cf0
	jr nz,canon_3_1		;6cf1
	push bc			;6cf3
	push de			;6cf4
	push hl			;6cf5   ; el canon de la izquierda
	call pinta_1		;6cf6   ; pinta uno de 1 byte con su mascara
	pop hl			;6cf9
	pop de			;6cfa
	pop bc			;6cfb
canon_3_1:
	ld a,00ah		;6cfc   ; cuarenta puntos a la derecha
	add a,c			;6cfe
	ld c,a			;6cff
	ld a,(07c8ch)		;6d00   ; 0: el segundo canon tambien dispara
	and a			;6d03
	jr nz,canon_3_2		;6d04
	push bc			;6d06
	ld a,00ah		;6d07   ; el tiro del de la derecha
	ld (07c8bh),a		;6d09   ; guarda lo que el tiro sale hacia la derecha
	ld ix,07bc1h		;6d0c
	ld a,010h		;6d10
	ld (07c8ah),a		;6d12   ; guarda lo que el tiro sale por encima
	call suelta_tiro		;6d15   ; apunta un tiro en el primer hueco
	pop bc			;6d18
canon_3_2:
	ld a,(083a8h)		;6d19   ; 0xFF: en esta vuelta no se pinta la nave
	and a			;6d1c
	jr nz,canon_3_3		;6d1d
	call pinta_1		;6d1f   ; el canon de la derecha
canon_3_3:
	ret			;6d22
canon_4:		; La nave 4: el canon de la 2 y dos mas a los lados, anchos
	push ix		;6d23
	call canon_2		;6d25   ; el del centro
	pop ix		;6d28
	ld a,001h		;6d2a
	ld (07c89h),a		;6d2c   ; ancho
	ld (07c8bh),a		;6d2f   ; guarda lo que el tiro sale hacia la derecha
	ld (07c8ch),a		;6d32   ; guarda 0: el segundo canon tambien dispara
	ld a,(ix+000h)		;6d35   ; el segundo tambien, si dispara
	ld hl,07bc8h		;6d38
	add a,0fch		;6d3b   ; a la izquierda
	ld c,a			;6d3d
	ld (hl),a			;6d3e
	ld a,(ix+001h)		;6d3f   ; su altura
	inc a			;6d42
	ld b,a			;6d43
	inc hl			;6d44
	ld (hl),a			;6d45
	inc hl			;6d46
	ld a,(hl)			;6d47
	ld hl,07c4bh		;6d48
	ld ix,07bc8h		;6d4b
	push af			;6d4f
	ld a,018h		;6d50
	ld (07c8ah),a		;6d52   ; 24 mas arriba
	ld a,0ffh		;6d55
	ld (06d94h),a		;6d57   ; sin efecto: ya suena el del centro
	pop af			;6d5a
	call mueve_canon		;6d5b   ; el dibujo del canon, y el tiro cuando le toca
	ld a,(083a8h)		;6d5e   ; 0xFF: en esta vuelta no se pinta la nave
	and a			;6d61
	jr nz,canon_4_1		;6d62
	push bc			;6d64
	push de			;6d65
	push hl			;6d66   ; el canon de la izquierda
	call pinta_2		;6d67   ; pinta uno de 2 bytes con su mascara
	pop hl			;6d6a
	pop de			;6d6b
	pop bc			;6d6c
canon_4_1:
	ld a,00ah		;6d6d   ; cuarenta puntos a la derecha
	add a,c			;6d6f
	ld c,a			;6d70
	ld a,(07c8ch)		;6d71   ; 0: el segundo canon tambien dispara
	and a			;6d74
	jr nz,canon_4_2		;6d75
	push bc			;6d77
	ld a,00bh		;6d78   ; el tiro del de la derecha
	ld (07c8bh),a		;6d7a   ; guarda lo que el tiro sale hacia la derecha
	ld ix,07bc8h		;6d7d
	ld a,018h		;6d81
	ld (07c8ah),a		;6d83   ; guarda lo que el tiro sale por encima
	call suelta_tiro		;6d86   ; apunta un tiro en el primer hueco
	pop bc			;6d89
canon_4_2:
	ld a,(083a8h)		;6d8a   ; 0xFF: en esta vuelta no se pinta la nave
	and a			;6d8d
	jr nz,canon_4_3		;6d8e
	call pinta_2		;6d90   ; el canon de la derecha
canon_4_3:
	ret			;6d93

; ----------------------------------------------------------------------
; DATOS sonido_del_tiro: El efecto de este canon; con el bit 7, ninguno
;   0x6d94..0x6d95  (1 bytes)
DATA_sonido_del_tiro:
	defb 000h	; 6d94

; ======================================================================
; CODIGO 0x6d95..0x7391  (1532 bytes)
; ======================================================================


mueve_canon:		; El dibujo del canon, y el tiro cuando le toca
	push bc			;6d95
	sla a		;6d96   ; el dibujo, por cuatro
	sla a		;6d98
	ld b,000h		;6d9a
	ld c,a			;6d9c
	add hl,bc			;6d9d
	ld e,(hl)			;6d9e
	inc hl			;6d9f
	ld d,(hl)			;6da0
	inc hl			;6da1
	ld a,(hl)			;6da2
	inc hl			;6da3
	ld h,(hl)			;6da4
	ld l,a			;6da5
	ld a,(ix+003h)		;6da6   ; 1: esta disparando
	and a			;6da9
	jr z,mueve_canon_3		;6daa
	ld a,(ix+002h)		;6dac   ; el dibujo
	ld b,(ix+004h)		;6daf   ; el ultimo: sale el tiro
	inc a			;6db2   ; el siguiente
	cp b			;6db3
	jr nz,mueve_canon_2		;6db4
	ld a,(06d94h)		;6db6
	and a			;6db9
	jp m,mueve_canon_1		;6dba   ; con el bit 7, sin sonido
	call pide_efecto		;6dbd   ; pide el efecto A
mueve_canon_1:
	call suelta_tiro		;6dc0   ; apunta un tiro en el primer hueco
	xor a			;6dc3   ; y que dispare el otro
	ld (07c8ch),a		;6dc4   ; guarda 0: el segundo canon tambien dispara
mueve_canon_2:
	ld (ix+002h),a		;6dc7   ; el dibujo
	ld (ix+003h),a		;6dca   ; 1: esta disparando
mueve_canon_3:
	pop bc			;6dcd
	ret			;6dce
suelta_tiro:		; Apunta un tiro en el primer hueco
	push de			;6dcf
	push hl			;6dd0
	call hueco_de_tiro		;6dd1   ; busca un hueco entre los tiros
	jr nz,suelta_tiro_1		;6dd4   ; no caben mas
	ld c,(ix+000h)		;6dd6   ; donde sale
	ld a,(07c8bh)		;6dd9   ; lo que el tiro sale hacia la derecha
	add a,c			;6ddc
	ld (hl),a			;6ddd
	inc hl			;6dde
	ld a,(07c8ah)		;6ddf   ; lo que el tiro sale por encima
	ld c,a			;6de2
	ld a,0b0h		;6de3   ; la nave esta a 176
	sub c			;6de5
	ld (hl),a			;6de6
	inc hl			;6de7
	ld (hl),0f0h		;6de8   ; sube de 16 en 16
	inc hl			;6dea
	ld a,(07c89h)		;6deb   ; 1: el tiro es ancho
	ld (hl),a			;6dee
	inc hl			;6def
	ld (hl),001h		;6df0   ; ya esta
suelta_tiro_1:
	pop hl			;6df2
	pop de			;6df3
	ret			;6df4
mueve_tiros:		; Sube y pinta los tiros
	ld b,003h		;6df5   ; tres tiros
	ld ix,07c6bh		;6df7
mueve_tiros_1:
	push bc			;6dfb
	push ix		;6dfc
	ld a,(ix+004h)		;6dfe   ; 1: esta
	and a			;6e01
	jr z,mueve_tiros_5		;6e02   ; no hay tiro
	xor a			;6e04
	ld c,(ix+000h)		;6e05   ; su x
	ld b,(ix+001h)		;6e08   ; su altura
	ld a,b			;6e0b
	add a,(ix+002h)		;6e0c   ; sube
	cp 008h		;6e0f   ; se ha salido por arriba?
	jr c,mueve_tiros_2		;6e11
	cp 0c0h		;6e13
	jr c,mueve_tiros_3		;6e15
mueve_tiros_2:
	xor a			;6e17
	ld (ix+004h),a		;6e18   ; 1: esta
mueve_tiros_3:
	ld (ix+001h),a		;6e1b   ; su altura
	ld de,0a566h		;6e1e   ; el estrecho
	ld a,(ix+003h)		;6e21   ; 1: ancho
	and a			;6e24
	jr z,mueve_tiros_4		;6e25
	ld de,0a56ah		;6e27   ; el ancho
mueve_tiros_4:
	call pinta_tiro		;6e2a   ; pinta un tiro o un huevo
mueve_tiros_5:
	pop ix		;6e2d
	pop bc			;6e2f
	ld de,00005h		;6e30
	add ix,de		;6e33
	djnz mueve_tiros_1		;6e35
	ret			;6e37
hueco_de_tiro:		; Busca un hueco entre los tiros; NZ, no hay
	ld b,003h		;6e38   ; tres
	ld de,00005h		;6e3a   ; una ficha
	ld hl,07c6fh		;6e3d
hueco:		; Busca un hueco: B fichas de DE bytes, HL en su ultimo byte
	ld a,(hl)			;6e40   ; esta libre?
	and a			;6e41
	jr z,hueco_1		;6e42
	add hl,de			;6e44   ; la siguiente
	djnz hueco		;6e45
	ld a,001h		;6e47   ; ninguno
	ret			;6e49
hueco_1:
	dec e			;6e4a   ; al principio de la ficha
	sbc hl,de		;6e4b
	xor a			;6e4d   ; Z
	ret			;6e4e
mueve_huevos:		; Baja y pinta los huevos que tiran
	ld b,005h		;6e4f   ; cinco
	ld ix,07e34h		;6e51
mueve_huevos_1:
	push bc			;6e55
	push ix		;6e56
	ld a,(ix+003h)		;6e58   ; 1: esta
	and a			;6e5b
	jr z,mueve_huevos_3		;6e5c   ; no hay huevo
	xor a			;6e5e
	ld c,(ix+000h)		;6e5f   ; su x
	ld b,(ix+001h)		;6e62   ; su altura
	ld a,b			;6e65
	add a,(ix+002h)		;6e66   ; baja
	cp 0b9h		;6e69   ; ha llegado abajo?
	jr c,mueve_huevos_2		;6e6b
	xor a			;6e6d
	ld (ix+003h),a		;6e6e   ; 1: esta
mueve_huevos_2:
	ld (ix+001h),a		;6e71   ; su altura
	ld de,0ae32h		;6e74
	call pinta_tiro		;6e77   ; pinta un tiro o un huevo
mueve_huevos_3:
	pop ix		;6e7a
	pop bc			;6e7c
	ld de,00004h		;6e7d
	add ix,de		;6e80
	djnz mueve_huevos_1		;6e82
	ret			;6e84

; ----------------------------------------------------------------------
; ===== LOS PAJAROS =====
; Doce fichas de 15 bytes. Los de la bandada van a su sitio respecto a ella; el que ataca sigue una lista de pasos.
; Cada paso es el numero de una direccion (bit 0 arriba, bit 1 abajo, bit 2 izquierda, bit 3 derecha; 0, abajo de prisa) y, con el bit 7, las veces.
; ----------------------------------------------------------------------
mueve_pajaros:		; Mueve y pinta los pajaros
	ld ix,07d5ch		;6e85
	ld b,00ch		;6e89   ; doce
mueve_pajaros_uno:
	push bc			;6e8b
	ld a,(ix+003h)		;6e8c   ; el estado: 0 nada, 1 bandada, 2 ataca, 3 sube, 4 vuelve, 5 pasea
	and a			;6e8f
	jr z,pajaro_siguiente		;6e90   ; destruido
	cp 002h		;6e92   ; 2: ataca
	jr z,pajaro_ataca		;6e94   ; sigue su lista de pasos
	cp 003h		;6e96   ; 3: sube
	jp z,pajaro_sube		;6e98
	cp 004h		;6e9b   ; 4: vuelve
	jp z,pajaro_vuelve		;6e9d
	cp 005h		;6ea0   ; 5: pasea
	jp z,pajaro_pasea		;6ea2
pajaro_en_bandada:		; En la bandada
	ld a,(07d54h)		;6ea5   ; la bandada mas su sitio
	add a,(ix+004h)		;6ea8   ; la x de su sitio
	ld (ix+000h),a		;6eab   ; su x
	ld c,a			;6eae
	ld a,(07d55h)		;6eaf   ; la altura de la bandada
	add a,(ix+005h)		;6eb2   ; la altura de su sitio
	ld (ix+001h),a		;6eb5   ; su altura
	ld b,a			;6eb8
pajaro_en_bandada_1:
	ld a,(07d53h)		;6eb9   ; el dibujo del aleteo
	ld hl,07cd7h		;6ebc
	add a,a			;6ebf   ; por dos
	add a,l			;6ec0
	ld l,a			;6ec1
	ld a,h			;6ec2
	adc a,000h		;6ec3
	ld h,a			;6ec5
	ld e,(hl)			;6ec6
	inc hl			;6ec7
	ld d,(hl)			;6ec8
pinta_pajaro:
	push ix		;6ec9
	ld hl,00022h		;6ecb   ; la mascara, detras de la tinta
	add hl,de			;6ece
	call pinta_2		;6ecf   ; pinta uno de 2 bytes con su mascara
	pop ix		;6ed2
pajaro_siguiente:
	ld bc,0000fh		;6ed4
	add ix,bc		;6ed7
	pop bc			;6ed9
	djnz mueve_pajaros_uno		;6eda
	ret			;6edc
pajaro_ataca:		; Sigue su lista de pasos
	ld a,(ix+00eh)		;6edd   ; el huevo
	and a			;6ee0
	jr z,pajaro_ataca_1		;6ee1
	dec (ix+00eh)		;6ee3   ; las vueltas hasta otro huevo
pajaro_ataca_1:
	ld a,(ix+00ch)		;6ee6   ; se repite el paso?
	and a			;6ee9
	jr nz,pajaro_ataca_4		;6eea
	ld l,(ix+00ah)		;6eec   ; por donde va su lista de pasos
	ld h,(ix+00bh)		;6eef   ; y byte alto
	ld a,(hl)			;6ef2
	cp 0ffh		;6ef3   ; el paso siguiente
	jr nz,pajaro_ataca_2		;6ef5   ; 0xFF: se acabo
	ld hl,07f42h		;6ef7
	ld (ix+00ah),l		;6efa   ; la lista de siempre
	ld (ix+00bh),h		;6efd   ; y byte alto
	ld a,(hl)			;6f00
pajaro_ataca_2:
	bit 7,a		;6f01   ; con el bit 7, las veces
	jr z,pajaro_ataca_3		;6f03
	and 07fh		;6f05
	ld (ix+00ch),a		;6f07   ; las veces que quedan
	inc hl			;6f0a
pajaro_ataca_3:
	ld a,(hl)			;6f0b   ; la direccion
	inc hl			;6f0c
	ld (ix+00ah),l		;6f0d   ; por donde va su lista de pasos
	ld (ix+00bh),h		;6f10   ; y byte alto
	ld hl,07d3dh		;6f13
	add a,a			;6f16   ; por dos
	ld e,a			;6f17
	ld d,000h		;6f18
	add hl,de			;6f1a
	ld a,(hl)			;6f1b
	inc hl			;6f1c
	ld h,(hl)			;6f1d
	ld l,a			;6f1e
	ld a,(hl)			;6f1f
	ld (ix+006h),a		;6f20   ; lo que avanza
	inc hl			;6f23
	ld a,(hl)			;6f24
	ld (ix+007h),a		;6f25   ; lo que baja
	inc hl			;6f28
	ld (ix+008h),l		;6f29   ; sus dibujos
	ld (ix+009h),h		;6f2c   ; y byte alto
	jr pajaro_avanza		;6f2f
pajaro_ataca_4:
	dec a			;6f31
	ld (ix+00ch),a		;6f32   ; las veces que quedan
	ld l,(ix+008h)		;6f35   ; sus dibujos
	ld h,(ix+009h)		;6f38   ; y byte alto
pajaro_avanza:
	ld a,(07d53h)		;6f3b   ; el aleteo
	add a,a			;6f3e
	ld e,a			;6f3f
	ld d,000h		;6f40
	add hl,de			;6f42
	ld e,(hl)			;6f43   ; el dibujo
	inc hl			;6f44
	ld d,(hl)			;6f45
	ld a,(ix+006h)		;6f46   ; lo que avanza
	add a,(ix+000h)		;6f49   ; su x
	cp 03ch		;6f4c   ; la x, sin salirse
	jr c,pajaro_avanza_1		;6f4e
	ld a,(ix+000h)		;6f50   ; su x
pajaro_avanza_1:
	ld (ix+000h),a		;6f53   ; su x
	ld c,a			;6f56
	ld a,(ix+007h)		;6f57   ; la altura, sin salirse
	add a,(ix+001h)		;6f5a   ; su altura
	cp 0aah		;6f5d
	jr c,pajaro_avanza_2		;6f5f
	ld a,(ix+001h)		;6f61   ; su altura
pajaro_avanza_2:
	cp 008h		;6f64   ; no sube de 8
	jr nc,pajaro_avanza_3		;6f66
	ld a,008h		;6f68
pajaro_avanza_3:
	ld b,a			;6f6a
	ld (ix+001h),a		;6f6b   ; su altura
	cp (ix+00dh)		;6f6e   ; aun no ha llegado abajo
	jr nc,pajaro_abajo		;6f71   ; ha bajado bastante
	jp pinta_pajaro		;6f73   ; se queda atacando
pajaro_abajo:		; Ha bajado bastante: se vuelve o pasea
	call azar		;6f76   ; un numero al azar en HL
	jp p,pajaro_abajo_3		;6f79   ; segun salga
	ld a,(07bach)		;6f7c   ; la x de la nave
	cp (ix+000h)		;6f7f   ; su x
	jr nc,pajaro_abajo_1		;6f82   ; la nave, a la derecha?
	ld hl,07f64h		;6f84
	jr pajaro_abajo_2		;6f87   ; empieza hacia la izquierda
pajaro_abajo_1:
	ld hl,07f7fh		;6f89   ; empieza hacia la derecha
pajaro_abajo_2:
	ld (ix+00ah),l		;6f8c   ; por donde va su lista de pasos
	ld (ix+00bh),h		;6f8f   ; y byte alto
	ld (ix+003h),003h		;6f92   ; a subir
	ld (ix+00ch),000h		;6f96   ; las veces que quedan
	ld (ix+00dh),0ffh		;6f9a   ; que no se de la vuelta mas
	jp pinta_pajaro		;6f9e
pajaro_abajo_3:
	ld a,(ix+00dh)		;6fa1   ; las vueltas que pasea
	and 01fh		;6fa4
	jr nz,pajaro_abajo_4		;6fa6
	add a,00ah		;6fa8   ; por lo menos diez
pajaro_abajo_4:
	ld (ix+00ch),a		;6faa   ; las veces que quedan
	ld (ix+003h),005h		;6fad   ; a pasear
	jp pinta_pajaro		;6fb1
pajaro_pasea:		; Corre por abajo de lado a lado
	ld a,(ix+00ch)		;6fb4   ; las veces que quedan
	dec a			;6fb7
	jr z,pajaro_pasea_3		;6fb8   ; se acabo
	ld (ix+00ch),a		;6fba   ; las veces que quedan
	ld a,(ix+000h)		;6fbd   ; su x
	add a,001h		;6fc0
	cp 03ch		;6fc2   ; el sentido lo cambia 0x6FCC
	push af			;6fc4
	jr c,pajaro_pasea_1		;6fc5
	ld a,(06fc1h)		;6fc7
	neg		;6fca   ; el borde: cambia de sentido
	ld (06fc1h),a		;6fcc
pajaro_pasea_1:
	pop af			;6fcf
	cp 0ffh		;6fd0   ; el borde de la izquierda?
	jr nz,pajaro_pasea_2		;6fd2
	inc a			;6fd4
pajaro_pasea_2:
	ld (ix+000h),a		;6fd5   ; su x
	ld c,a			;6fd8
	ld b,(ix+001h)		;6fd9   ; su altura
	jp pajaro_en_bandada_1		;6fdc
pajaro_pasea_3:
	ld (ix+00ch),a		;6fdf   ; las veces que quedan
	ld (ix+003h),003h		;6fe2   ; a subir
	ld hl,07ef8h		;6fe6
	ld (ix+00ah),l		;6fe9   ; su lista
	ld (ix+00bh),h		;6fec   ; y byte alto
	jp pajaro_ataca		;6fef   ; sigue su lista de pasos
pajaro_sube:		; De vuelta: suelta huevos y busca la altura de su sitio
	ld a,(ix+001h)		;6ff2   ; su altura
	cp 096h		;6ff5   ; entre 100 y 150 de alto
	jr nc,pajaro_sube_1		;6ff7
	cp 064h		;6ff9
	jr c,pajaro_sube_1		;6ffb
	ld a,(ix+00eh)		;6ffd   ; ha soltado uno hace poco?
	and a			;7000
	jr nz,pajaro_sube_1		;7001
	ld a,019h		;7003   ; el efecto 0x19
	call pide_efecto		;7005   ; pide el efecto A
	ld hl,07e37h		;7008   ; hay sitio para otro huevo?
	ld b,005h		;700b
	ld de,00004h		;700d
	call hueco		;7010   ; busca un hueco
	ld a,(ix+000h)		;7013   ; su x
	ld (hl),a			;7016   ; lo suelta donde esta
	ld a,(ix+001h)		;7017   ; su altura
	inc hl			;701a
	and 0f8h		;701b
	ld (hl),a			;701d
	inc hl			;701e
	ld (hl),008h		;701f   ; baja de ocho en ocho
	inc hl			;7021
	ld (hl),001h		;7022
	ld (ix+00eh),00ah		;7024   ; diez vueltas hasta el siguiente
pajaro_sube_1:
	ld a,(07d55h)		;7028   ; la altura de su sitio
	add a,(ix+005h)		;702b   ; la altura de su sitio
	cp (ix+001h)		;702e   ; su altura
	jp c,pajaro_ataca		;7031   ; todavia esta por debajo
	ld (ix+003h),004h		;7034   ; a buscar el sitio
	ld a,(07d54h)		;7038   ; la x de la bandada
	add a,(ix+004h)		;703b   ; la x de su sitio
	cp (ix+000h)		;703e   ; por que lado le queda
	jr nc,pajaro_sube_2		;7041
	ld hl,07f9ah		;7043
	jr pajaro_sube_3		;7046
pajaro_sube_2:
	ld hl,07f9dh		;7048   ; hacia la derecha
pajaro_sube_3:
	ld (ix+00ah),l		;704b   ; por donde va su lista de pasos
	ld (ix+00bh),h		;704e   ; y byte alto
	ld (ix+00ch),000h		;7051   ; las veces que quedan
	jp pajaro_ataca		;7055   ; sigue su lista de pasos
pajaro_vuelve:		; A la altura de su sitio: se acerca de lado hasta entrar
	ld a,(07d54h)		;7058   ; la distancia a su sitio
	add a,(ix+004h)		;705b   ; la x de su sitio
	sub (ix+000h)		;705e   ; su x
	jr nc,pajaro_vuelve_1		;7061
	neg		;7063
pajaro_vuelve_1:
	cp 003h		;7065   ; tres o menos
	jp nc,pajaro_ataca		;7067
	ld (ix+003h),001h		;706a   ; en la bandada otra vez
	ld (ix+00ch),000h		;706e   ; las veces que quedan
	ld a,(07d59h)		;7072   ; los pajaros que han salido a atacar
	dec a			;7075
	ld (07d59h),a		;7076   ; uno menos atacando
	jp pajaro_en_bandada		;7079   ; en la bandada
aguila_contra_escudo:		; El escudo destruye un aguila
	ld a,(iy+001h)		;707c   ; la altura de la que salio
	cp (iy+00fh)		;707f   ; la altura de la que salio
	jr nz,aguila_contra_escudo_1		;7082
	ld a,(iy+003h)		;7084   ; el estado: 1 huevo, 2 vuela, 3 en picado, 4 se abre, 5 se cierra, 7 huevo del principio
	cp 003h		;7087   ; iba en picado?
	jr nz,aguila_contra_escudo_2		;7089
aguila_contra_escudo_1:
	ld a,(08033h)		;708b   ; una menos en picado
	dec a			;708e
	ld (08033h),a		;708f   ; guarda las aguilas que se han lanzado
aguila_contra_escudo_2:
	push ix		;7092
	push iy		;7094
	pop ix		;7096
	call destruye_aguila		;7098   ; los puntos y los dos trozos que salen
	pop iy		;709b
	pop ix		;709d
	ld a,(08038h)		;709f   ; una menos
	dec a			;70a2
	ld (08038h),a		;70a3   ; guarda las aguilas que quedan
	ret			;70a6
choca_aguila:		; Las dos cajas; el ancho y el alto se escriben desde fuera. NC, chocan
	ld a,d			;70a7   ; por la derecha
	add a,h			;70a8
	cp (iy+000h)		;70a9   ; su x
	ret c			;70ac
	ld a,(iy+000h)		;70ad   ; su x
	add a,002h		;70b0   ; por la izquierda
	cp d			;70b2
	ret c			;70b3
	ld a,e			;70b4
	add a,l			;70b5   ; por abajo
	cp (iy+001h)		;70b6   ; su altura
	ret c			;70b9
	ld a,(iy+001h)		;70ba   ; su altura
	add a,00fh		;70bd
	cp e			;70bf   ; por arriba
	ret			;70c0
choca_pajaro:		; La nave y un pajaro; NC, chocan
	ld a,d			;70c1   ; por la derecha
	add a,h			;70c2
	cp (iy+000h)		;70c3   ; su x
	ret c			;70c6
	ld a,(iy+000h)		;70c7   ; su x
	add a,002h		;70ca   ; por la izquierda
	cp d			;70cc
	ret c			;70cd
	ld a,e			;70ce
	add a,l			;70cf   ; por abajo
	cp (iy+001h)		;70d0   ; su altura
	ret c			;70d3
	ld a,(iy+001h)		;70d4   ; su altura
	add a,011h		;70d7
	cp e			;70d9   ; por arriba
	ret			;70da
choca_huevo:		; La nave y un huevo; NC, chocan
	ld a,d			;70db   ; por la derecha
	add a,h			;70dc
	cp (iy+000h)		;70dd   ; su x
	ret c			;70e0
	ld a,(iy+000h)		;70e1   ; su x
	add a,001h		;70e4   ; por la izquierda
	cp d			;70e6
	ret c			;70e7
	ld a,e			;70e8
	add a,l			;70e9   ; por abajo
	cp (iy+001h)		;70ea   ; su altura
	ret c			;70ed
	ld a,(iy+001h)		;70ee   ; su altura
	add a,005h		;70f1
	cp e			;70f3   ; por arriba
	ret			;70f4
choca_bomba:		; La nave y la bomba del MegaPhoenix; NC, chocan
	ld a,d			;70f5   ; por la derecha
	add a,h			;70f6
	cp (iy+000h)		;70f7   ; su x
	ret c			;70fa
	ld a,(iy+000h)		;70fb   ; su x
	add a,006h		;70fe   ; por la izquierda
	cp d			;7100
	ret c			;7101
	ld a,e			;7102
	add a,l			;7103   ; por abajo
	cp (iy+001h)		;7104   ; su altura
	ret c			;7107
	ld a,(iy+001h)		;7108   ; su altura
	add a,007h		;710b
	cp e			;710d   ; por arriba
	ret			;710e
tiro_contra_aguila:		; Mira si el tiro da en un ala, en el cuerpo o en el huevo
	ld a,(iy+000h)		;710f   ; guarda la x
	ld (08034h),a		;7112   ; guarda la x de verdad, mientras se prueba el choque
	ld a,(iy+003h)		;7115   ; el estado: 1 huevo, 2 vuela, 3 en picado, 4 se abre, 5 se cierra, 7 huevo del principio
	cp 002h		;7118   ; volando?
	jr z,tiro_contra_aguila_1		;711a
	cp 003h		;711c   ; en picado?
	jp nz,tiro_contra_huevo		;711e
tiro_contra_aguila_1:
	ld a,(iy+004h)		;7121   ; tiene el ala izquierda?
	bit 0,a		;7124
	jr z,tiro_contra_aguila_2		;7126
	ld h,003h		;7128   ; tres por ocho
	ld l,008h		;712a
	call choca		;712c   ; dos fichas
	jr nc,tiro_ala_izquierda		;712f   ; le arranca el ala izquierda
tiro_contra_aguila_2:
	ld a,(iy+004h)		;7131   ; tiene la derecha?
	bit 1,a		;7134
	jr z,tiro_contra_aguila_3		;7136
	ld a,(08034h)		;7138   ; siete a la derecha
	add a,007h		;713b
	ld (iy+000h),a		;713d   ; su x
	ld h,004h		;7140
	ld l,008h		;7142
	call choca		;7144   ; dos fichas
	jr nc,tiro_ala_derecha		;7147   ; le arranca el ala derecha
tiro_contra_aguila_3:
	ld a,(08034h)		;7149   ; el cuerpo
	add a,004h		;714c
	ld (iy+000h),a		;714e   ; su x
	ld h,003h		;7151
	ld l,00ch		;7153
	call choca		;7155   ; dos fichas
	jr c,tiro_mata_aguila_3		;7158
tiro_mata_aguila:
	ld a,018h		;715a   ; el efecto 0x18
	call pide_efecto		;715c   ; pide el efecto A
	ld a,(iy+001h)		;715f   ; su altura
	cp (iy+00fh)		;7162   ; la altura de la que salio
	jr nz,tiro_mata_aguila_1		;7165
	ld a,(iy+003h)		;7167   ; el estado: 1 huevo, 2 vuela, 3 en picado, 4 se abre, 5 se cierra, 7 huevo del principio
	cp 003h		;716a
	jr nz,tiro_mata_aguila_2		;716c
tiro_mata_aguila_1:
	ld a,(08033h)		;716e   ; una menos en picado
	dec a			;7171
	ld (08033h),a		;7172   ; guarda las aguilas que se han lanzado
tiro_mata_aguila_2:
	ld (ix+004h),000h		;7175   ; el tiro desaparece
	push ix		;7179
	push iy		;717b
	pop ix		;717d
	call destruye_aguila		;717f   ; los puntos y los dos trozos que salen
	pop ix		;7182
	ld a,(08038h)		;7184   ; una menos
	dec a			;7187
	ld (08038h),a		;7188   ; guarda las aguilas que quedan
tiro_mata_aguila_3:
	ret			;718b
tiro_ala_izquierda:		; Le arranca el ala izquierda
	ld a,00ah		;718c   ; 100 puntos
	call suma_puntos		;718e   ; suma A a los puntos, y da una vida al llegar al tope
	ld a,01bh		;7191   ; el efecto 0x1B
	call pide_efecto		;7193   ; pide el efecto A
	ld a,(iy+004h)		;7196   ; las alas: bit 0 y bit 1
	res 0,a		;7199   ; sin el ala
	bit 1,a		;719b   ; le queda la otra?
	ld (iy+004h),a		;719d   ; las alas: bit 0 y bit 1
	jr z,tiro_ala_izquierda_2		;71a0
	ld hl,08135h		;71a2   ; con el ala derecha
	ld a,003h		;71a5
tiro_ala_izquierda_1:
	ld (iy+008h),l		;71a7   ; los dibujos que le tocan
	ld (iy+009h),h		;71aa   ; y byte alto
	ld (ix+004h),000h		;71ad   ; 1: esta
	push ix		;71b1
	push iy		;71b3
	pop ix		;71b5
	call pon_margenes		;71b7   ; y lo que ocupa
	pop ix		;71ba
	ret			;71bc
tiro_ala_izquierda_2:
	ld hl,08141h		;71bd   ; sin ninguna
	ld a,005h		;71c0
	jr tiro_ala_izquierda_1		;71c2
tiro_ala_derecha:		; Le arranca el ala derecha
	ld a,00ah		;71c4   ; 100 puntos
	call suma_puntos		;71c6   ; suma A a los puntos, y da una vida al llegar al tope
	ld a,01bh		;71c9   ; el efecto 0x1B
	call pide_efecto		;71cb   ; pide el efecto A
	ld a,(iy+004h)		;71ce   ; las alas: bit 0 y bit 1
	res 1,a		;71d1   ; sin el ala
	bit 0,a		;71d3   ; le queda la otra?
	ld (iy+004h),a		;71d5   ; las alas: bit 0 y bit 1
	jr z,tiro_ala_izquierda_2		;71d8
	ld hl,0812ch		;71da   ; con el ala izquierda
	ld a,004h		;71dd
	jr tiro_ala_izquierda_1		;71df
tiro_contra_huevo:
	ld a,(iy+003h)		;71e1   ; el estado: 1 huevo, 2 vuela, 3 en picado, 4 se abre, 5 se cierra, 7 huevo del principio
	cp 006h		;71e4   ; cerrandose: no le pasa nada
	jr z,tiro_mata_aguila_3		;71e6
	ld h,002h		;71e8   ; el huevo, en el centro
	ld l,008h		;71ea
	ld a,(iy+000h)		;71ec   ; su x
	add a,002h		;71ef
	ld (iy+000h),a		;71f1   ; su x
	call choca		;71f4   ; dos fichas
	jp nc,tiro_mata_aguila		;71f7
	ret			;71fa
destruye_aguila:		; Los puntos y los dos trozos que salen
	ld a,(ix+003h)		;71fb   ; el estado: 1 huevo, 2 vuela, 3 en picado, 4 se abre, 5 se cierra, 7 huevo del principio
	cp 001h		;71fe   ; huevo
	jr z,destruye_aguila_1		;7200
	cp 007h		;7202   ; el huevo del principio
	ld a,032h		;7204
	jr nz,destruye_aguila_2		;7206   ; 500 puntos
destruye_aguila_1:
	ld a,019h		;7208   ; 250 puntos
destruye_aguila_2:
	call suma_puntos		;720a   ; suma A a los puntos, y da una vida al llegar al tope
	ld a,018h		;720d   ; el efecto 0x18
	call pide_efecto		;720f   ; pide el efecto A
	ld (ix+003h),000h		;7212   ; destruida
	call hueco_de_trozos		;7216   ; busca sitio para dos trozos
	ld a,(ix+000h)		;7219   ; el trozo de la izquierda
	add a,000h		;721c
	ld (hl),a			;721e
	inc hl			;721f
	ld a,(ix+001h)		;7220   ; su altura
	add a,004h		;7223
	ld (hl),a			;7225
	inc hl			;7226
	ld (hl),001h		;7227
	inc hl			;7229
	ld (hl),005h		;722a
	inc hl			;722c
	ld (hl),0feh		;722d   ; cinco vueltas
	inc hl			;722f
	ld de,0b06eh		;7230   ; hacia la izquierda
	ld (hl),e			;7233
	inc hl			;7234
	ld (hl),d			;7235
	inc hl			;7236
	ld de,0b090h		;7237
	ld (hl),e			;723a
	inc hl			;723b
	ld (hl),d			;723c   ; el de la derecha
	inc hl			;723d
	ld a,(ix+000h)		;723e   ; su x
	add a,003h		;7241
	ld (hl),a			;7243
	inc hl			;7244
	ld a,(ix+001h)		;7245   ; su altura
	add a,004h		;7248
	ld (hl),a			;724a
	inc hl			;724b
	ld (hl),001h		;724c
	inc hl			;724e
	ld (hl),005h		;724f
	inc hl			;7251
	ld (hl),002h		;7252
	inc hl			;7254
	ld de,0b0b2h		;7255   ; hacia la derecha
	ld (hl),e			;7258
	inc hl			;7259
	ld (hl),d			;725a
	inc hl			;725b
	ld de,0b0d4h		;725c
	ld (hl),e			;725f
	inc hl			;7260
	ld (hl),d			;7261
	ret			;7262
choca:		; Dos fichas: D y E, el ancho y el alto de una; H y L, los de la otra. NC, chocan
	ld a,(ix+000h)		;7263   ; por la derecha
	add a,d			;7266
	cp (iy+000h)		;7267   ; la x
	ret c			;726a
	ld a,(iy+000h)		;726b   ; la x
	add a,h			;726e   ; por la izquierda
	cp (ix+000h)		;726f   ; la x
	ret c			;7272
	ld a,(ix+001h)		;7273   ; la altura
	add a,e			;7276   ; por abajo
	cp (iy+001h)		;7277   ; la altura
	ret c			;727a
	ld a,(iy+001h)		;727b   ; la altura
	add a,l			;727e
	cp (ix+001h)		;727f   ; por arriba
	ret			;7282
explosion:		; Una explosion donde diga IY
	push ix		;7283
	push bc			;7285
	push de			;7286
	ld a,018h		;7287   ; el efecto 0x18
	call pide_efecto		;7289   ; pide el efecto A
	ld b,006h		;728c   ; seis
	ld ix,07e10h		;728e
explosion_1:
	ld a,(ix+003h)		;7292   ; esta libre?
	and a			;7295
	jr z,explosion_2		;7296
	ld de,00006h		;7298
	add ix,de		;729b
	djnz explosion_1		;729d
	pop de			;729f
	pop bc			;72a0   ; ninguna
	pop ix		;72a1
	ret			;72a3
explosion_2:
	call apunta_explosion		;72a4
	pop de			;72a7
	pop bc			;72a8
	pop ix		;72a9
	ret			;72ab
apunta_explosion:
	ld a,(iy+000h)		;72ac   ; la x
	ld (ix+000h),a		;72af   ; su x
	ld a,(iy+001h)		;72b2   ; la altura
	ld (ix+001h),a		;72b5   ; su altura
	ld (ix+003h),001h		;72b8   ; 1: esta
	ld hl,07e50h		;72bc
	ld (ix+002h),0ffh		;72bf   ; el dibujo
	ld (ix+004h),l		;72c3   ; su lista de dibujos
	ld (ix+005h),h		;72c6   ; y byte alto
	ret			;72c9
mueve_bandada:		; El aleteo y el vaiven de la bandada
	ld a,(07d56h)		;72ca   ; las vueltas hasta el paso siguiente de la bandada
	dec a			;72cd   ; un paso?
	jr nz,mueve_bandada_1		;72ce
	ld a,(07d57h)		;72d0   ; cada cuantas vueltas da un paso
mueve_bandada_1:
	ld (07d56h),a		;72d3   ; guarda las vueltas hasta el paso siguiente de la bandada
	jr nz,mueve_bandada_vuelta_3		;72d6
	ld a,(07d53h)		;72d8   ; el dibujo del aleteo: 0 a 3
	inc a			;72db   ; el aleteo
	and 003h		;72dc
	ld (07d53h),a		;72de   ; guarda el dibujo del aleteo: 0 a 3
	ld a,(07d54h)		;72e1   ; la x de la bandada
L_72E4:
	inc a			;72e4   ; la bandada va y vuelve
	cp 011h		;72e5   ; "inc a" o "dec a", segun el sentido
	jr nc,mueve_bandada_vuelta		;72e7   ; 17: el borde
	and a			;72e9
	jr z,mueve_bandada_vuelta		;72ea   ; el otro borde
	ld (07d54h),a		;72ec   ; guarda la x de la bandada
	ret			;72ef
mueve_bandada_vuelta:
	ld a,(l72e4h)		;72f0   ; que instruccion hay
	cp 03dh		;72f3
	jr nz,mueve_bandada_vuelta_2		;72f5   ; "dec a"
	dec a			;72f7
mueve_bandada_vuelta_1:
	ld (l72e4h),a		;72f8   ; la cambia
	jr mueve_bandada		;72fb
mueve_bandada_vuelta_2:
	inc a			;72fd   ; pasa a "inc a"
	jr mueve_bandada_vuelta_1		;72fe
mueve_bandada_vuelta_3:
	ret			;7300
mueve_explosiones:		; Pinta las explosiones
	ld b,006h		;7301   ; seis
	ld ix,07e10h		;7303
mueve_explosiones_1:
	push bc			;7307
	ld a,(ix+003h)		;7308   ; 1: esta
	and a			;730b
	jr z,mueve_explosiones_5		;730c
	ld a,(ix+002h)		;730e   ; el dibujo siguiente
	inc a			;7311
	ld l,(ix+004h)		;7312   ; su lista de dibujos
	ld h,(ix+005h)		;7315   ; era el ultimo?
	cp (hl)			;7318
	jr nz,mueve_explosiones_2		;7319
	ld (ix+003h),000h		;731b   ; fuera
	jr mueve_explosiones_5		;731f
mueve_explosiones_2:
	inc hl			;7321
	ld (ix+002h),a		;7322   ; el dibujo
	add a,a			;7325   ; por seis
	ld c,a			;7326
	add a,a			;7327
	add a,c			;7328
	add a,l			;7329
	ld l,a			;732a
	adc a,h			;732b
	sub l			;732c
	ld h,a			;732d
	ld a,(hl)			;732e   ; el corrimiento, sin salirse
	add a,(ix+000h)		;732f   ; su x
	cp 03ch		;7332
	jr c,mueve_explosiones_3		;7334
	ld a,03ch		;7336
mueve_explosiones_3:
	ld c,a			;7338
	inc hl			;7339
	ld a,(hl)			;733a   ; y el de la altura
	add a,(ix+001h)		;733b   ; su altura
	cp 0aah		;733e
	jr c,mueve_explosiones_4		;7340
	ld a,0aah		;7342
mueve_explosiones_4:
	ld b,a			;7344
	inc hl			;7345
	ld e,(hl)			;7346
	inc hl			;7347
	ld d,(hl)			;7348
	inc hl			;7349
	ld a,(hl)			;734a
	inc hl			;734b
	ld h,(hl)			;734c
	ld l,a			;734d
	push ix		;734e
	call pinta_2		;7350   ; pinta uno de 2 bytes con su mascara
	pop ix		;7353
mueve_explosiones_5:
	ld bc,00006h		;7355
	add ix,bc		;7358
	pop bc			;735a
	djnz mueve_explosiones_1		;735b
	ret			;735d

; ----------------------------------------------------------------------
; ===== LAS AGUILAS =====
; Cinco fichas de 19 bytes. Nacen como huevos, se abren, vuelan, se lanzan contra la nave y, si pierden un ala, se cierran en un huevo y salen enteras.
; ----------------------------------------------------------------------
pinta_aguilas:		; Pinta las aguilas
	ld b,005h		;735e   ; cinco
	ld ix,07fa0h		;7360
pinta_aguilas_1:
	push bc			;7364
	ld a,(ix+003h)		;7365   ; el estado: 1 huevo, 2 vuela, 3 en picado, 4 se abre, 5 se cierra, 7 huevo del principio
	and a			;7368
	jr z,pinta_aguilas_2		;7369   ; no hay aguila
	ld a,(ix+002h)		;736b   ; el dibujo
L_736E:
	inc a			;736e   ; el dibujo siguiente; una vuelta de cada dos, 0x7384 lo cambia por un "nop"
	call pinta_compuesto		;736f   ; pinta un dibujo hecho de varias piezas
pinta_aguilas_2:
	ld bc,00013h		;7372
	add ix,bc		;7375
	pop bc			;7377
	djnz pinta_aguilas_1		;7378
	ld a,(08032h)		;737a   ; las vueltas hasta el dibujo siguiente
	dec a			;737d
	ld (08032h),a		;737e   ; guarda las vueltas hasta el dibujo siguiente
	jr z,pinta_aguilas_4		;7381
	xor a			;7383
pinta_aguilas_3:
	ld (l736eh),a		;7384   ; cambia la instruccion de 0x736E
	ret			;7387
pinta_aguilas_4:
	ld a,001h		;7388
	ld (08032h),a		;738a   ; "inc a"
	ld a,03ch		;738d
	jr pinta_aguilas_3		;738f

; ----------------------------------------------------------------------
; DATOS sin_uso_2: Tres ceros
;   0x7391..0x7394  (3 bytes)
DATA_sin_uso_2:
	defb 000h,000h,000h	; 7391

; ======================================================================
; CODIGO 0x7394..0x7697  (771 bytes)
; ======================================================================


pinta_compuesto:		; Pinta un dibujo hecho de varias piezas: el numero A de la lista de la ficha
	ld l,(ix+008h)		;7394   ; cuantos dibujos tiene la lista
	ld h,(ix+009h)		;7397   ; y byte alto
	cp (hl)			;739a
	jr nz,pinta_compuesto_1		;739b
	xor a			;739d
pinta_compuesto_1:
	inc hl			;739e   ; el primero
	ld (ix+002h),a		;739f   ; por dos
	add a,a			;73a2
	add a,l			;73a3
	ld l,a			;73a4
	ld a,h			;73a5
	adc a,000h		;73a6
	ld h,a			;73a8
	ld a,(hl)			;73a9
	inc hl			;73aa
	ld h,(hl)			;73ab   ; las piezas que lleva
	ld l,a			;73ac
	ld b,(hl)			;73ad
pinta_compuesto_pieza:
	push bc			;73ae
	inc hl			;73af
	ld a,(hl)			;73b0   ; el corrimiento
	add a,(ix+000h)		;73b1   ; su x
	cp 03ch		;73b4   ; por la derecha
	jr c,pinta_compuesto_pieza_1		;73b6
	cp 07fh		;73b8
	jr c,pinta_compuesto_salta		;73ba
	xor a			;73bc   ; por la izquierda: 0
pinta_compuesto_pieza_1:
	ld c,a			;73bd
	inc hl			;73be
	ld a,(hl)			;73bf   ; fuera: no se pinta
	add a,(ix+001h)		;73c0   ; su altura
	cp 0c0h		;73c3
	jr c,pinta_compuesto_pieza_2		;73c5   ; la altura
	ld a,(ix+001h)		;73c7   ; su altura
pinta_compuesto_pieza_2:
	ld b,a			;73ca
	inc hl			;73cb   ; la tinta
	ld e,(hl)			;73cc
	inc hl			;73cd
	ld d,(hl)			;73ce   ; la mascara
	inc hl			;73cf
	ld a,(hl)			;73d0
	inc hl			;73d1
	push hl			;73d2
	ld h,(hl)			;73d3
	ld l,a			;73d4
	push ix		;73d5
	call pinta		;73d7   ; pinta un dibujo, segun su ancho
	pop ix		;73da
	pop hl			;73dc
	pop bc			;73dd
	djnz pinta_compuesto_pieza		;73de
	ret			;73e0
pinta_compuesto_salta:
	inc hl			;73e1   ; se salta la pieza
	inc hl			;73e2
	inc hl			;73e3
	inc hl			;73e4
	inc hl			;73e5
	pop bc			;73e6
	djnz pinta_compuesto_pieza		;73e7
	ret			;73e9
aguila_suelta_huevo:		; El aguila tira un huevo
	ld a,019h		;73ea   ; el efecto 0x19
	call pide_efecto		;73ec   ; pide el efecto A
	ld hl,07e37h		;73ef
	ld b,005h		;73f2
	ld de,00004h		;73f4
	call hueco		;73f7   ; busca un hueco
	ld a,(ix+000h)		;73fa   ; hay sitio?
	add a,006h		;73fd   ; debajo del cuerpo
	ld (hl),a			;73ff
	ld a,(ix+001h)		;7400   ; su altura
	inc hl			;7403
	add a,006h		;7404
	and 0f8h		;7406
	ld (hl),a			;7408   ; baja de ocho en ocho
	inc hl			;7409
	ld (hl),008h		;740a
	inc hl			;740c   ; ya esta
	ld (hl),001h		;740d
	ld (ix+00dh),00ah		;740f   ; diez vueltas hasta el siguiente
	ret			;7413
mueve_aguilas:		; Mueve las aguilas
	ld b,005h		;7414   ; cinco
	ld ix,07fa0h		;7416
mueve_aguilas_1:
	push bc			;741a
	ld a,(ix+003h)		;741b   ; el estado: 1 huevo, 2 vuela, 3 en picado, 4 se abre, 5 se cierra, 7 huevo del principio
	and a			;741e
	jr z,aguila_siguiente		;741f   ; destruida
	cp 007h		;7421   ; 7: el huevo del principio
	jp z,huevo_espera		;7423
	cp 002h		;7426   ; 2: vuela
	jr z,aguila_volando		;7428   ; volando o en huevo
	cp 003h		;742a   ; 3: en picado
	jp z,aguila_lanzada		;742c
	cp 005h		;742f   ; 5: se cierra
	jp z,aguila_se_cierra		;7431
	cp 001h		;7434   ; 1: huevo
	jp z,huevo_espera		;7436
	cp 004h		;7439   ; 4: se abre
	jp z,huevo_se_abre		;743b
aguila_siguiente:
	ld bc,00013h		;743e
	add ix,bc		;7441
	pop bc			;7443
	djnz mueve_aguilas_1		;7444
	ret			;7446
aguila_volando:		; Volando o en huevo
	ld a,(ix+00dh)		;7447   ; puede soltar otro?
	and a			;744a
	jr nz,aguila_volando_1		;744b
	call azar		;744d   ; un numero al azar en HL
	ld a,h			;7450   ; segun el nivel, 0x7451
	and 01fh		;7451
	jr nz,aguila_paso		;7453   ; el paso siguiente de su lista
	call aguila_suelta_huevo		;7455   ; el aguila tira un huevo
aguila_volando_1:
	dec (ix+00dh)		;7458   ; las vueltas hasta otro huevo
aguila_paso:		; El paso siguiente de su lista
	ld a,(ix+00ch)		;745b   ; repite el paso?
	and a			;745e
	jp nz,aguila_franja_8		;745f
	ld l,(ix+00ah)		;7462   ; por donde va su lista de pasos
	ld h,(ix+00bh)		;7465   ; y byte alto
	ld a,(hl)			;7468   ; la lista se ha acabado?
	cp 0ffh		;7469
	jp nz,aguila_franja_4		;746b
	ld a,(ix+003h)		;746e   ; el estado: 1 huevo, 2 vuela, 3 en picado, 4 se abre, 5 se cierra, 7 huevo del principio
	cp 007h		;7471   ; el huevo del principio tiene mas listas
	jp z,huevo_lista		;7473
	cp 005h		;7476   ; a medio cambiar, la elige otra vez
	jr z,aguila_decide		;7478   ; al acabar la lista
	cp 001h		;747a
	jr z,aguila_decide		;747c   ; al acabar la lista
	cp 004h		;747e
	jr z,aguila_decide		;7480   ; al acabar la lista
	ld a,(ix+004h)		;7482   ; con las dos alas, decide
	cp 003h		;7485
	jr z,aguila_decide		;7487   ; al acabar la lista
	ld (ix+003h),005h		;7489   ; le falta un ala: a cerrarse
	ld hl,08116h		;748d   ; los dibujos de cerrarse
	ld (ix+008h),l		;7490   ; su lista de dibujos
	ld (ix+009h),h		;7493   ; y byte alto
	ld (ix+002h),000h		;7496   ; desde el primero
	ld a,001h		;749a
	call pon_margenes		;749c   ; lo que ocupa cerrada
	jr aguila_decide_1		;749f
aguila_decide:		; Al acabar la lista: se lanza, o sigue por esa franja
	call azar		;74a1   ; un numero al azar en HL
	ld a,h			;74a4
	jp p,aguila_franja		;74a5
	cp 078h		;74a8   ; la mitad de las veces, por la franja
	jr c,aguila_decide_1		;74aa   ; una de cada dos de las demas
	ld a,(ix+004h)		;74ac   ; las alas: bit 0 y bit 1
	cp 003h		;74af
	jr nz,aguila_decide_1		;74b1
	ld a,(ix+003h)		;74b3   ; el estado: 1 huevo, 2 vuela, 3 en picado, 4 se abre, 5 se cierra, 7 huevo del principio
	cp 003h		;74b6
	jr z,aguila_franja		;74b8   ; ya va en picado
	ld a,(08033h)		;74ba   ; las aguilas que se han lanzado
	inc a			;74bd   ; no mas de dos a la vez
	cp 003h		;74be
	jr nc,aguila_franja		;74c0   ; elige la lista segun donde este la nave
	ld (08033h),a		;74c2   ; guarda las aguilas que se han lanzado
	ld (ix+003h),003h		;74c5   ; se lanza
	ld a,(ix+001h)		;74c9   ; su altura
	ld (ix+00fh),a		;74cc   ; de donde sale
	ld (ix+010h),004h		;74cf   ; de cuatro en cuatro
	jr aguila_franja		;74d3   ; elige la lista segun donde este la nave
aguila_decide_1:
	ld hl,08176h		;74d5   ; entera, por la lista corta
	ld (ix+00ah),l		;74d8   ; por donde va su lista de pasos
	ld (ix+00bh),h		;74db   ; y byte alto
	jr aguila_franja_3		;74de
aguila_franja:		; Elige la lista segun donde este la nave
	ld a,(07c8fh)		;74e0   ; la franja de la nave
	ld hl,0814ah		;74e3
	ld b,a			;74e6
	ld a,(ix+000h)		;74e7   ; su x
	cp 014h		;74ea
	ld a,b			;74ec   ; la mitad izquierda?
	jr c,aguila_franja_1		;74ed
	ld a,003h		;74ef   ; por el otro lado, al reves
	sub b			;74f1
aguila_franja_1:
	add a,a			;74f2   ; cuatro bytes por franja
	add a,a			;74f3
	add a,l			;74f4
	ld l,a			;74f5
	ld a,h			;74f6
	adc a,000h		;74f7
	ld h,a			;74f9
	ld a,(ix+000h)		;74fa   ; su x
	cp 014h		;74fd
	jr c,aguila_franja_2		;74ff
	inc hl			;7501
	inc hl			;7502
aguila_franja_2:
	ld a,(hl)			;7503   ; la lista de pasos
	inc hl			;7504
	ld h,(hl)			;7505
	ld l,a			;7506
	ld (ix+00ah),l		;7507   ; por donde va su lista de pasos
	ld (ix+00bh),h		;750a   ; y byte alto
aguila_franja_3:
	ld a,(hl)			;750d
aguila_franja_4:
	bit 7,a		;750e   ; con el bit 7, las veces
	jr z,aguila_franja_5		;7510
	and 01fh		;7512
	ld (ix+00ch),a		;7514   ; las veces que quedan
	inc hl			;7517
	ld a,(hl)			;7518
aguila_franja_5:
	bit 6,a		;7519   ; con el bit 6, a la izquierda
	jr z,aguila_franja_6		;751b
	and 01fh		;751d
	neg		;751f
	ld (ix+005h),a		;7521   ; lo que avanza
	jr aguila_franja_7		;7524
aguila_franja_6:
	and 01fh		;7526
	ld (ix+005h),a		;7528   ; lo que avanza
aguila_franja_7:
	inc hl			;752b
	ld (ix+00ah),l		;752c   ; por donde va su lista de pasos
	ld (ix+00bh),h		;752f   ; y byte alto
	jr aguila_de_lado		;7532   ; la mueve de lado, si cabe
aguila_franja_8:
	dec a			;7534
	ld (ix+00ch),a		;7535   ; las veces que quedan
aguila_de_lado:		; La mueve de lado, si cabe
	ld a,(ix+000h)		;7538   ; la x nueva
	add a,(ix+005h)		;753b   ; lo que avanza
	ld b,a			;753e
	add a,(ix+006h)		;753f   ; cabe el ala izquierda?
	cp 040h		;7542
	jr nc,aguila_de_lado_1		;7544
	add a,(ix+007h)		;7546   ; y la derecha?
	cp 040h		;7549
	jr nc,aguila_de_lado_1		;754b
	ld (ix+000h),b		;754d   ; se mueve
aguila_de_lado_1:
	jp aguila_siguiente		;7550
aguila_lanzada:		; Baja en picado y vuelve a subir
	ld a,(ix+00dh)		;7553   ; las vueltas hasta otro huevo
	and a			;7556
	jr nz,aguila_lanzada_1		;7557
	call azar		;7559   ; un numero al azar en HL
	ld a,h			;755c
	and 01fh		;755d   ; segun el nivel, 0x755D
	jr nz,aguila_lanzada_2		;755f
	call aguila_suelta_huevo		;7561   ; el aguila tira un huevo
aguila_lanzada_1:
	dec (ix+00dh)		;7564   ; las vueltas hasta otro huevo
aguila_lanzada_2:
	ld a,(ix+010h)		;7567   ; lo que baja
	and a			;756a
	jp m,aguila_lanzada_4		;756b
	add a,(ix+001h)		;756e   ; va hacia arriba
	cp 0aah		;7571
	jr nc,aguila_lanzada_3		;7573   ; hasta 170 de alto
	ld (ix+001h),a		;7575   ; su altura
	jp aguila_volando		;7578   ; volando o en huevo
aguila_lanzada_3:
	ld (ix+010h),0fch		;757b   ; ahora, a subir de cuatro en cuatro
	jp aguila_volando		;757f   ; volando o en huevo
aguila_lanzada_4:
	add a,(ix+001h)		;7582   ; su altura
	cp (ix+00fh)		;7585   ; ha llegado a donde salio?
	ld b,a			;7588
	jr nz,aguila_lanzada_5		;7589
	ld (ix+003h),002h		;758b   ; a volar
	ld a,(08033h)		;758f   ; una menos en picado
	dec a			;7592
	ld (08033h),a		;7593   ; guarda las aguilas que se han lanzado
aguila_lanzada_5:
	ld (ix+001h),b		;7596   ; su altura
	jp aguila_volando		;7599   ; volando o en huevo
aguila_se_cierra:		; Se cierra en un huevo
	ld a,(ix+002h)		;759c   ; el ultimo dibujo de cerrarse
	cp 005h		;759f
	jp nz,aguila_volando		;75a1
	ld hl,08106h		;75a4   ; el del huevo
	ld (ix+008h),l		;75a7   ; su lista de dibujos
	ld (ix+009h),h		;75aa   ; y byte alto
	ld (ix+003h),001h		;75ad   ; es un huevo
	ld (ix+002h),000h		;75b1   ; el dibujo
	ld (ix+00eh),014h		;75b5   ; veinte vueltas
	jp aguila_volando		;75b9   ; volando o en huevo
huevo_espera:		; El huevo, hasta que se abre
	ld a,(ix+00eh)		;75bc   ; las vueltas hasta abrirse
	dec a			;75bf
	jr z,huevo_espera_1		;75c0
	ld (ix+00eh),a		;75c2   ; se abre
	jp aguila_paso		;75c5   ; el paso siguiente de su lista
huevo_espera_1:
	ld a,01ah		;75c8   ; el efecto 0x1A
	call pide_efecto		;75ca   ; pide el efecto A
	ld hl,08109h		;75cd   ; los dibujos de abrirse
	ld (ix+008h),l		;75d0   ; su lista de dibujos
	ld (ix+009h),h		;75d3   ; y byte alto
	ld (ix+003h),004h		;75d6   ; se abre
	ld (ix+002h),000h		;75da   ; el dibujo
	jp aguila_volando		;75de   ; volando o en huevo
huevo_se_abre:		; Se abre, con las dos alas
	ld a,(ix+002h)		;75e1   ; el ultimo dibujo
	cp 005h		;75e4
	jp nz,aguila_volando		;75e6
	ld hl,08123h		;75e9   ; los de volar
	ld (ix+008h),l		;75ec   ; su lista de dibujos
	ld (ix+009h),h		;75ef   ; y byte alto
	ld (ix+002h),000h		;75f2   ; el dibujo
	ld a,003h		;75f6   ; las dos alas
	ld (ix+004h),a		;75f8   ; las alas: bit 0 y bit 1
	dec a			;75fb   ; a volar
	ld (ix+003h),a		;75fc   ; el estado: 1 huevo, 2 vuela, 3 en picado, 4 se abre, 5 se cierra, 7 huevo del principio
	call pon_margenes		;75ff   ; lo que ocupa entera
	ld a,(ix+001h)		;7602   ; su altura
	cp (ix+00fh)		;7605   ; esta a la altura de la que salio?
	jp z,aguila_volando		;7608
	ld a,003h		;760b   ; no: sigue bajando y vuelve
	ld (ix+003h),a		;760d   ; el estado: 1 huevo, 2 vuela, 3 en picado, 4 se abre, 5 se cierra, 7 huevo del principio
	jp aguila_volando		;7610   ; volando o en huevo
huevo_lista:		; El huevo pasa a la lista siguiente de las suyas
	ld l,(ix+011h)		;7613   ; el orden de las listas
	ld h,(ix+012h)		;7616   ; y byte alto
	ld a,(hl)			;7619
	inc hl			;761a
	ld (ix+011h),l		;761b   ; por donde va el orden de sus listas
	ld (ix+012h),h		;761e   ; y byte alto
	cp 0ffh		;7621
	jr z,huevo_lista_1		;7623   ; 0xFF: se acabaron
	ld hl,08166h		;7625   ; la lista que toca
	add a,a			;7628
	add a,l			;7629
	ld l,a			;762a
	ld a,h			;762b
	adc a,000h		;762c
	ld h,a			;762e
	ld a,(hl)			;762f
	inc hl			;7630
	ld h,(hl)			;7631
	ld l,a			;7632
	ld (ix+00ah),l		;7633   ; por donde va su lista de pasos
	ld (ix+00bh),h		;7636   ; y byte alto
	jp aguila_volando		;7639   ; volando o en huevo
huevo_lista_1:
	ret			;763c
franja_nave:		; En que cuarto de la pantalla esta la nave
	ld a,(07bach)		;763d   ; la x de la nave
	cp 010h		;7640
	jr c,franja_nave_1		;7642
	cp 020h		;7644
	jr c,franja_nave_2		;7646
	cp 030h		;7648
	jr c,franja_nave_3		;764a
	ld a,003h		;764c   ; la de la derecha
	ld (07c8fh),a		;764e   ; guarda la franja de la pantalla donde esta la nave: 0 a 3
	ret			;7651
franja_nave_1:
	xor a			;7652
	ld (07c8fh),a		;7653   ; guarda la franja de la pantalla donde esta la nave: 0 a 3
	ret			;7656
franja_nave_2:
	ld a,001h		;7657
	ld (07c8fh),a		;7659   ; guarda la franja de la pantalla donde esta la nave: 0 a 3
	ret			;765c
franja_nave_3:
	ld a,002h		;765d
	ld (07c8fh),a		;765f   ; guarda la franja de la pantalla donde esta la nave: 0 a 3
	ret			;7662

; ----------------------------------------------------------------------
; ===== EL MEGAPHOENIX =====
; ----------------------------------------------------------------------
pinta_megaphoenix:		; Pinta el MegaPhoenix
	ld ix,082e4h		;7663   ; la x del MegaPhoenix
	ld a,(ix+003h)		;7667   ; 0 nada, 1 esta, 2 le acaban de dar
	and a			;766a
	jr z,pinta_premio		;766b   ; pinta el premio que cae
	ld a,(ix+002h)		;766d   ; no esta
	inc a			;7670   ; el dibujo siguiente
	call pinta_compuesto		;7671   ; le han dado?
	ld a,(ix+004h)		;7674   ; las vueltas que dura el golpe
	and a			;7677   ; una vuelta menos
	jr z,pinta_megaphoenix_2		;7678
	dec a			;767a
	jr nz,pinta_megaphoenix_1		;767b
	ld (ix+003h),001h		;767d   ; normal otra vez
pinta_megaphoenix_1:
	ld (ix+004h),a		;7681   ; las vueltas que dura el golpe
pinta_megaphoenix_2:
	ret			;7684
pinta_premio:		; Pinta el premio que cae
	ld ix,083a9h		;7685   ; la x del premio
	ld a,(ix+003h)		;7689   ; 0 nada, 1 esta, 2 le acaban de dar
	and a			;768c
	jr z,pinta_premio_1		;768d
	ld a,(ix+002h)		;768f   ; no hay premio
	inc a			;7692   ; el dibujo siguiente
	call pinta_compuesto		;7693   ; pinta un dibujo hecho de varias piezas
pinta_premio_1:
	ret			;7696

; ----------------------------------------------------------------------
; DATOS var_ocurrencia: Las vueltas hasta que se le ocurra otra cosa
;   0x7697..0x7698  (1 bytes)
DATA_var_ocurrencia:
	defb 000h	; 7697

; ======================================================================
; CODIGO 0x7698..0x78d7  (575 bytes)
; ======================================================================


mueve_megaphoenix:		; Lo mueve hacia la nave o de lado a lado, y suelta la bomba
	ld ix,082e4h		;7698   ; la x del MegaPhoenix
	ld a,(ix+003h)		;769c   ; 0 nada, 1 esta, 2 le acaban de dar
	and a			;769f
	jp z,mueve_premio		;76a0
	call megaphoenix_altura		;76a3   ; ya no esta: el premio
mueve_megaphoenix_1:
	bit 1,(ix+006h)		;76a6   ; va de lado a lado?
	jr z,mueve_megaphoenix_2		;76aa
	bit 0,(ix+006h)		;76ac   ; hacia que lado
	jr nz,mueve_megaphoenix_7		;76b0
	jp megaphoenix_izquierda		;76b2
mueve_megaphoenix_2:
	ld a,(07697h)		;76b5   ; hasta la siguiente ocurrencia
	and a			;76b8
	jr nz,mueve_megaphoenix_4		;76b9
	call azar		;76bb   ; un numero al azar en HL
	ld a,h			;76be
	and 01fh		;76bf   ; una de cada 32
	ld a,001h		;76c1
	jr nz,mueve_megaphoenix_4		;76c3
	set 1,(ix+006h)		;76c5   ; va de lado a lado
	ld a,l			;76c9
	and 00fh		;76ca
	jr nz,mueve_megaphoenix_3		;76cc   ; y a veces, al reves
	ld a,(ix+006h)		;76ce   ; bit 0, hacia la derecha; bit 1, de lado a lado
	xor 001h		;76d1
	ld (ix+006h),a		;76d3   ; bit 0, hacia la derecha; bit 1, de lado a lado
mueve_megaphoenix_3:
	ld a,008h		;76d6   ; ocho vueltas
	ld (07697h),a		;76d8   ; guarda las vueltas hasta la siguiente ocurrencia
	jr mueve_megaphoenix_1		;76db
mueve_megaphoenix_4:
	dec a			;76dd
	ld (07697h),a		;76de   ; guarda las vueltas hasta la siguiente ocurrencia
	ld a,(07bach)		;76e1   ; la nave del jugador
	sub 005h		;76e4   ; a medio camino
	add a,(ix+000h)		;76e6   ; a tres cuartos de camino
	srl a		;76e9
	add a,(ix+000h)		;76eb   ; su x
	srl a		;76ee
	ld b,a			;76f0
	cp 003h		;76f1   ; no menos de 3
	jr nc,mueve_megaphoenix_5		;76f3
	ld b,003h		;76f5
	jr mueve_megaphoenix_6		;76f7
mueve_megaphoenix_5:
	cp 02ah		;76f9   ; ni mas de 42
	jr c,mueve_megaphoenix_6		;76fb
	ld b,02ah		;76fd
mueve_megaphoenix_6:
	ld a,(ix+006h)		;76ff   ; hacia donde iba
	and 001h		;7702
	ld a,(ix+000h)		;7704   ; su x
	jr z,mueve_megaphoenix_9		;7707
	cp b			;7709   ; ya esta alli
	jr z,mueve_megaphoenix_7		;770a
	jr nc,megaphoenix_bomba_3		;770c   ; la nave esta detras
mueve_megaphoenix_7:
	inc (ix+000h)		;770e   ; ocho puntos a la derecha
	inc (ix+000h)		;7711   ; su x
	bit 1,(ix+006h)		;7714   ; bit 0, hacia la derecha; bit 1, de lado a lado
	jr z,mueve_megaphoenix_8		;7718
	inc (ix+000h)		;771a   ; de lado a lado, doce
mueve_megaphoenix_8:
	ld a,(ix+000h)		;771d   ; el borde
	cp 02ah		;7720
	jr c,megaphoenix_bomba		;7722
	ld (ix+000h),02ah		;7724   ; su x
	res 1,(ix+006h)		;7728   ; deja de ir de lado a lado
	jr megaphoenix_bomba		;772c
mueve_megaphoenix_9:
	cp b			;772e   ; la nave esta detras
	jr c,megaphoenix_bomba_2		;772f
megaphoenix_izquierda:
	dec (ix+000h)		;7731   ; ocho puntos a la izquierda
	dec (ix+000h)		;7734   ; su x
	bit 1,(ix+006h)		;7737   ; bit 0, hacia la derecha; bit 1, de lado a lado
	jr z,megaphoenix_izquierda_1		;773b
	dec (ix+000h)		;773d   ; de lado a lado, doce
megaphoenix_izquierda_1:
	ld a,(ix+000h)		;7740   ; su x
	sub 003h		;7743   ; el borde
	jp p,megaphoenix_bomba		;7745
	ld (ix+000h),003h		;7748   ; su x
	res 1,(ix+006h)		;774c   ; deja de ir de lado a lado
megaphoenix_bomba:
	dec (ix+007h)		;7750   ; las vueltas hasta la bomba
	jr nz,megaphoenix_bomba_1		;7753
	ld a,(082fah)		;7755   ; cada cuantas vueltas suelta una bomba
	ld (ix+007h),a		;7758   ; segun el nivel, 0x82FA
	ld a,(082f9h)		;775b   ; su bomba: 0 no hay, 1 cayendo, 2 a 5 estallando
	and a			;775e   ; ya hay una bomba?
	jr nz,megaphoenix_bomba_1		;775f
	ld a,(ix+000h)		;7761   ; desde el centro
	add a,007h		;7764
	ld (082f7h),a		;7766   ; guarda la x de su bomba
	ld a,(ix+001h)		;7769   ; su altura
	add a,015h		;776c   ; por debajo
	ld (082f8h),a		;776e   ; guarda la altura de su bomba
	ld a,001h		;7771
	ld (082f9h),a		;7773   ; guarda su bomba: 0 no hay, 1 cayendo, 2 a 5 estallando
	ld a,019h		;7776   ; el efecto 0x19
	call pide_efecto		;7778   ; pide el efecto A
megaphoenix_bomba_1:
	ret			;777b
megaphoenix_bomba_2:
	ld (ix+006h),001h		;777c   ; hacia la derecha
	jp mueve_megaphoenix_1		;7780
megaphoenix_bomba_3:
	ld (ix+006h),000h		;7783   ; hacia la izquierda
	jp mueve_megaphoenix_1		;7787
mueve_premio:		; Baja el premio, y mira si la nave lo coge
	ld ix,083a9h		;778a   ; la x del premio
	ld a,(ix+003h)		;778e   ; 0 nada, 1 esta, 2 le acaban de dar
	and a			;7791
	jr z,mueve_premio_1		;7792
	ld a,(07bafh)		;7794   ; no hay premio
	and 001h		;7797   ; la nave, viva o con escudo?
	call nz,coge_premio		;7799   ; si la nave toca el premio, pasa a la nave siguiente
	ld a,(ix+001h)		;779c   ; cuatro puntos
	add a,004h		;779f
	cp 0b1h		;77a1   ; ha llegado abajo?
	jr nc,mueve_premio_2		;77a3
	ld (ix+001h),a		;77a5   ; su altura
mueve_premio_1:
	ret			;77a8
mueve_premio_2:
	xor a			;77a9   ; se acaba la oleada
	ld (05acah),a		;77aa   ; guarda lo que queda por destruir; 0, oleada acabada
	ld (ix+003h),000h		;77ad   ; 0 nada, 1 esta, 2 le acaban de dar
	ret			;77b1
megaphoenix_altura:		; Sube y baja segun su lista
	ld a,(ix+00ch)		;77b2   ; las veces que quedan
	and a			;77b5
	jr nz,megaphoenix_altura_6		;77b6
	ld l,(ix+00ah)		;77b8   ; la lista de alturas
	ld h,(ix+00bh)		;77bb   ; y byte alto
	ld a,(hl)			;77be
	cp 0ffh		;77bf
	jr nz,megaphoenix_altura_1		;77c1
	ld hl,0838dh		;77c3
	ld (ix+00ah),l		;77c6   ; por donde va su lista de alturas
	ld (ix+00bh),h		;77c9   ; y byte alto
	ld a,(hl)			;77cc
megaphoenix_altura_1:
	bit 7,a		;77cd   ; con el bit 7, las veces
	jr z,megaphoenix_altura_2		;77cf
	and 01fh		;77d1
	ld (ix+00ch),a		;77d3   ; las veces que quedan
	inc hl			;77d6
	ld a,(hl)			;77d7
megaphoenix_altura_2:
	bit 6,a		;77d8   ; con el bit 6, baja
	jr z,megaphoenix_altura_3		;77da
	and 01fh		;77dc
	ld (ix+00dh),a		;77de   ; lo que baja
	jr megaphoenix_altura_5		;77e1
megaphoenix_altura_3:
	bit 5,a		;77e3   ; con el bit 5, sube
	jr z,megaphoenix_altura_4		;77e5
	and 01fh		;77e7
	neg		;77e9
	ld (ix+00dh),a		;77eb   ; lo que baja
	jr megaphoenix_altura_5		;77ee
megaphoenix_altura_4:
	ld (ix+00dh),000h		;77f0   ; quieto
megaphoenix_altura_5:
	inc hl			;77f4
	ld (ix+00ah),l		;77f5   ; por donde va su lista de alturas
	ld (ix+00bh),h		;77f8   ; y byte alto
	jr megaphoenix_altura_7		;77fb
megaphoenix_altura_6:
	dec (ix+00ch)		;77fd   ; una vez menos
megaphoenix_altura_7:
	ld a,(ix+00dh)		;7800   ; lo que baja
	add a,(ix+001h)		;7803   ; su altura
	ld (ix+001h),a		;7806   ; su altura
	ret			;7809
coge_premio:		; Si la nave toca el premio, pasa a la nave siguiente
	ld iy,07bach		;780a   ; la nave
	ld h,005h		;780e   ; cinco por ocho
	ld l,008h		;7810
	ld d,h			;7812
	ld e,00ah		;7813
	call choca		;7815   ; dos fichas
	ret c			;7818
	xor a			;7819   ; no lo toca
	ld (05acah),a		;781a   ; se acaba la oleada
	ld (ix+003h),000h		;781d   ; 0 nada, 1 esta, 2 le acaban de dar
	ld a,(iy+004h)		;7821   ; la nave siguiente
	inc a			;7824   ; ya era la ultima
	cp 004h		;7825
	jr z,vida_extra		;7827   ; una vida mas, hasta nueve
	ld (iy+004h),a		;7829   ; y se queda para lo que queda de partida
	ld (07b5ch),a		;782c   ; guarda la nave ganada: 0 a 3
	ld a,012h		;782f   ; el efecto 0x12
	call pide_efecto		;7831   ; pide el efecto A
	ret			;7834
vida_extra:		; Una vida mas, hasta nueve
	ld a,012h		;7835   ; el efecto 0x12
	call pide_efecto		;7837   ; pide el efecto A
	ld a,(07b5bh)		;783a   ; las vidas de reserva; negativo, se acabo
	add a,001h		;783d
	cp 00ah		;783f
	jr nc,vida_extra_1		;7841   ; nueve como mucho
	ld (07b5bh),a		;7843   ; guarda las vidas de reserva; negativo, se acabo
	call escribe_vidas		;7846   ; la cifra de las vidas
vida_extra_1:
	ret			;7849
revienta_megaphoenix:		; Suelta el premio y pone cinco explosiones
	push ix		;784a
	xor a			;784c   ; ya no esta
	ld ix,082e4h		;784d   ; la x del MegaPhoenix
	ld (ix+003h),a		;7851   ; 0 nada, 1 esta, 2 le acaban de dar
	ld a,(ix+000h)		;7854   ; su x
	dec a			;7857
	ld (083a9h),a		;7858   ; guarda la x del premio
	ld a,(ix+001h)		;785b   ; su altura
	ld (083aah),a		;785e   ; el premio, donde estaba
	ld a,001h		;7861   ; empieza a caer
	ld (083ach),a		;7863   ; guarda 1: el premio esta cayendo
	dec a			;7866
	ld (083abh),a		;7867   ; guarda el dibujo del premio
	ld hl,083b3h		;786a   ; los dibujos del premio
	ld a,l			;786d
	ld (083b1h),a		;786e
	ld a,h			;7871
	ld (083b2h),a		;7872
	pop ix		;7875
	ld iy,078d7h		;7877   ; cinco explosiones alrededor
	ld a,(ix+000h)		;787b   ; su x
	sub 003h		;787e
	ld (iy+000h),a		;7880   ; la x
	ld a,(ix+001h)		;7883   ; su altura
	ld (iy+001h),a		;7886   ; la altura
	call explosion		;7889   ; una explosion donde diga IY
	ld a,(ix+000h)		;788c   ; su x
	add a,005h		;788f
	ld (iy+000h),a		;7891   ; la x
	ld a,(ix+001h)		;7894   ; su altura
	add a,018h		;7897
	ld (iy+001h),a		;7899   ; la altura
	call explosion		;789c   ; una explosion donde diga IY
	ld a,(ix+000h)		;789f   ; su x
	add a,00ah		;78a2
	ld (iy+000h),a		;78a4   ; la x
	ld a,(ix+001h)		;78a7   ; su altura
	add a,00ch		;78aa
	ld (iy+001h),a		;78ac   ; la altura
	call explosion		;78af   ; una explosion donde diga IY
	ld a,(ix+000h)		;78b2   ; su x
	ld (iy+000h),a		;78b5   ; la x
	ld a,(ix+001h)		;78b8   ; su altura
	add a,00fh		;78bb
	ld (iy+001h),a		;78bd   ; la altura
	call explosion		;78c0   ; una explosion donde diga IY
	ld a,(ix+000h)		;78c3   ; su x
	add a,00dh		;78c6
	ld (iy+000h),a		;78c8   ; la x
	ld a,(ix+001h)		;78cb   ; su altura
	add a,005h		;78ce
	ld (iy+001h),a		;78d0   ; la altura
	call explosion		;78d3   ; una explosion donde diga IY
	ret			;78d6

; ----------------------------------------------------------------------
; DATOS sitio_explosion: La x y la altura de la explosion que se va a poner
;   0x78d7..0x78d9  (2 bytes)
DATA_sitio_explosion:
	defb 000h,000h	; 78d7

; ======================================================================
; CODIGO 0x78d9..0x7a05  (300 bytes)
; ======================================================================


mueve_bomba:		; Baja la bomba del MegaPhoenix y la pinta
	ld a,(082f9h)		;78d9   ; esta cayendo?
	cp 001h		;78dc
	jr nz,mueve_bomba_1		;78de
	ld a,(082f7h)		;78e0   ; la x de su bomba
	ld c,a			;78e3
	ld a,(082f8h)		;78e4   ; la altura de su bomba
	ld b,a			;78e7
	add a,006h		;78e8
	cp 0b4h		;78ea   ; de seis en seis
	jr nc,rompe_bomba		;78ec   ; ha llegado abajo?
	ld (082f8h),a		;78ee   ; guarda la altura de su bomba
	ld de,0af82h		;78f1   ; la bomba
	ld hl,0afa4h		;78f4
	call pinta_2		;78f7   ; pinta uno de 2 bytes con su mascara
mueve_bomba_1:
	ret			;78fa
destruye_bomba:		; La bomba, por 250 puntos
	ld a,019h		;78fb   ; 250 puntos
	call suma_puntos		;78fd   ; suma A a los puntos, y da una vida al llegar al tope
rompe_bomba:		; La bomba se parte en dos trozos
	ld a,01ah		;7900   ; el efecto 0x1A
	call pide_efecto		;7902   ; pide el efecto A
	ld a,002h		;7905   ; a estallar
	ld (082f9h),a		;7907   ; guarda su bomba: 0 no hay, 1 cayendo, 2 a 5 estallando
	call hueco_de_trozos		;790a   ; busca sitio para dos trozos
	jr nz,rompe_bomba_1		;790d   ; no hay sitio
	ld a,(082f7h)		;790f   ; el trozo de la izquierda
	dec a			;7912
	ld (hl),a			;7913
	inc hl			;7914
	ld a,(082f8h)		;7915   ; la altura de su bomba
	sub 004h		;7918
	ld (hl),a			;791a
	inc hl			;791b
	ld (hl),001h		;791c
	inc hl			;791e
	ld (hl),005h		;791f   ; cinco vueltas
	inc hl			;7921
	ld (hl),0feh		;7922
	inc hl			;7924   ; hacia la izquierda
	ld de,0b06eh		;7925
	ld (hl),e			;7928
	inc hl			;7929
	ld (hl),d			;792a
	inc hl			;792b
	ld de,0b090h		;792c
	ld (hl),e			;792f
	inc hl			;7930
	ld (hl),d			;7931   ; el de la derecha
	inc hl			;7932
	ld a,(082f7h)		;7933   ; la x de su bomba
	add a,004h		;7936
	ld (hl),a			;7938
	inc hl			;7939
	ld a,(082f8h)		;793a   ; la altura de su bomba
	sub 004h		;793d
	ld (hl),a			;793f
	inc hl			;7940
	ld (hl),001h		;7941
	inc hl			;7943
	ld (hl),005h		;7944
	inc hl			;7946
	ld (hl),002h		;7947   ; hacia la derecha
	inc hl			;7949
	ld de,0b0b2h		;794a
	ld (hl),e			;794d
	inc hl			;794e
	ld (hl),d			;794f
	inc hl			;7950
	ld de,0b0d4h		;7951
	ld (hl),e			;7954
	inc hl			;7955
	ld (hl),d			;7956
rompe_bomba_1:
	ret			;7957
hueco_de_trozos:		; Busca sitio para dos trozos; Z, lo hay
	ld b,003h		;7958   ; tres parejas
	ld de,00009h		;795a   ; una ficha
	ld hl,082fdh		;795d
hueco_de_trozos_1:
	ld a,(hl)			;7960   ; las dos libres?
	add hl,de			;7961
	or (hl)			;7962
	jr z,hueco_de_trozos_2		;7963
	add hl,de			;7965
	djnz hueco_de_trozos_1		;7966   ; ninguna
	ld a,001h		;7968
	ret			;796a
hueco_de_trozos_2:
	and a			;796b   ; al principio de la primera
	ld e,00bh		;796c
	sbc hl,de		;796e
	xor a			;7970
	ret			;7971
mueve_trozos:		; Los trozos que salen a los lados
	ld ix,082fbh		;7972
	ld b,006h		;7976   ; seis
mueve_trozos_1:
	push bc			;7978
	ld a,(ix+002h)		;7979   ; 1: esta
	and a			;797c
	jr z,mueve_trozos_4		;797d
	ld a,(ix+003h)		;797f   ; una vuelta menos
	dec a			;7982
	jr nz,mueve_trozos_2		;7983
	ld (ix+002h),000h		;7985   ; se acaba
	jr mueve_trozos_4		;7989
mueve_trozos_2:
	ld (ix+003h),a		;798b   ; las vueltas que le quedan
	ld a,(ix+004h)		;798e   ; de lado
	add a,(ix+000h)		;7991   ; su x
	cp 03ch		;7994   ; se ha salido?
	jr c,mueve_trozos_3		;7996
	ld (ix+002h),000h		;7998   ; 1: esta
	jr mueve_trozos_4		;799c
mueve_trozos_3:
	ld (ix+000h),a		;799e   ; su x
	ld c,a			;79a1
	ld b,(ix+001h)		;79a2   ; su altura
	ld e,(ix+005h)		;79a5   ; su tinta
	ld d,(ix+006h)		;79a8   ; y byte alto
	ld l,(ix+007h)		;79ab   ; su mascara
	ld h,(ix+008h)		;79ae   ; y byte alto
	push ix		;79b1
	call pinta_2		;79b3   ; pinta uno de 2 bytes con su mascara
	pop ix		;79b6
mueve_trozos_4:
	ld de,00009h		;79b8
	add ix,de		;79bb
	pop bc			;79bd
	djnz mueve_trozos_1		;79be
	ret			;79c0

; ----------------------------------------------------------------------
; ===== LA NAVE NODRIZA =====
; ----------------------------------------------------------------------
mueve_nave:		; Tira huevos al azar y baja poco a poco; a la altura 128 acaba con el jugador
	call azar		;79c1   ; un numero al azar en HL
	ld a,h			;79c4
	and 01fh		;79c5
	jr nz,mueve_nave_baja		;79c7   ; una de cada 32, y mas a menudo con el nivel
	ld a,l			;79c9
	and 01fh		;79ca
	add a,010h		;79cc   ; entre 16 y 47
	ld c,a			;79ce
	call nave_suelta_huevo		;79cf   ; la nave tira un huevo
mueve_nave_baja:
	ld a,(07a05h)		;79d2   ; las vueltas hasta que la nave baja un paso
	inc a			;79d5
	ld (07a05h),a		;79d6   ; guarda las vueltas hasta que la nave baja un paso
	cp 00bh		;79d9   ; segun el nivel, 0x79DA
	jr nz,mueve_nave_baja_1		;79db
	xor a			;79dd
	ld (07a05h),a		;79de   ; guarda las vueltas hasta que la nave baja un paso
	ld a,(0829fh)		;79e1   ; baja un punto
	inc a			;79e4
	ld (0829fh),a		;79e5   ; guarda la altura de la nave nodriza
	cp 080h		;79e8   ; 128: ha llegado
	jr nz,mueve_nave_baja_1		;79ea
	ld a,(07bafh)		;79ec   ; el estado de la nave
	and a			;79ef   ; ya no hay nave
	jr z,mueve_nave_baja_1		;79f0
	cp 002h		;79f2
	jr z,mueve_nave_baja_1		;79f4
	ld a,002h		;79f6
	ld (07bafh),a		;79f8   ; el jugador estalla
	xor a			;79fb
	ld (07c8dh),a		;79fc   ; guarda el dibujo de la explosion de la nave
	ld a,018h		;79ff   ; el efecto 0x18
	call pide_efecto		;7a01   ; pide el efecto A
mueve_nave_baja_1:
	ret			;7a04

; ----------------------------------------------------------------------
; DATOS cuenta_bajada: Las vueltas desde el ultimo paso hacia abajo
;   0x7a05..0x7a06  (1 bytes)
DATA_cuenta_bajada:
	defb 000h	; 7a05

; ======================================================================
; CODIGO 0x7a06..0x7a73  (109 bytes)
; ======================================================================


nave_suelta_huevo:		; La nave tira un huevo
	ld a,019h		;7a06   ; el efecto 0x19
	call pide_efecto		;7a08   ; pide el efecto A
	ld hl,07e37h		;7a0b
	ld b,005h		;7a0e
	ld de,00004h		;7a10
	call hueco		;7a13   ; hay sitio?
	ld (hl),c			;7a16   ; lo suelta en la x que le han dado
	ld a,(0829fh)		;7a17   ; la altura de la nave nodriza
	inc hl			;7a1a   ; por debajo de la nave
	add a,028h		;7a1b
	and 0f8h		;7a1d
	ld (hl),a			;7a1f
	inc hl			;7a20
	ld (hl),004h		;7a21   ; baja de cuatro en cuatro
	inc hl			;7a23
	ld (hl),001h		;7a24
	ret			;7a26
gira_casco:		; Corre el casco dos trozos, dando la vuelta
	ld ix,09ab8h		;7a27   ; el casco de la nave: siete filas de doce trozos
	ld b,007h		;7a2b   ; siete filas
gira_casco_1:
	ld a,(ix+000h)		;7a2d   ; los doce trozos de la fila
	ld h,(ix+001h)		;7a30
	ld l,(ix+002h)		;7a33
	ld d,(ix+003h)		;7a36
	ld e,(ix+004h)		;7a39
	ld c,(ix+005h)		;7a3c
	add a,a			;7a3f
	rl c		;7a40   ; un punto a la izquierda
	rl e		;7a42
	rl d		;7a44
	rl l		;7a46
	rl h		;7a48
	adc a,000h		;7a4a   ; el que sale por un lado entra por el otro
	add a,a			;7a4c   ; otra vez
	rl c		;7a4d
	rl e		;7a4f
	rl d		;7a51
	rl l		;7a53
	rl h		;7a55
	adc a,000h		;7a57
	ld (ix+000h),a		;7a59
	ld (ix+001h),h		;7a5c
	ld (ix+002h),l		;7a5f
	ld (ix+003h),d		;7a62
	ld (ix+004h),e		;7a65
	ld (ix+005h),c		;7a68
	ld de,00006h		;7a6b   ; la fila siguiente
	add ix,de		;7a6e
	djnz gira_casco_1		;7a70
	ret			;7a72

; ----------------------------------------------------------------------
; DATOS var_ruido: Alterna el ruido de la explosion
;   0x7a73..0x7a74  (1 bytes)
DATA_var_ruido:
	defb 000h	; 7a73

; ======================================================================
; CODIGO 0x7a74..0x7b43  (207 bytes)
; ======================================================================


junta_rectangulos:		; Cambia los tres ultimos rectangulos por uno que coge toda la nave
	ld a,(0b5c7h)		;7a74   ; ninguno?
	and a			;7a77
	ret z			;7a78
	ld iy,(0b5c5h)		;7a79   ; donde acaban los de la vuelta anterior
	ld de,0fff4h		;7a7d
	add iy,de		;7a80   ; tres rectangulos atras
	ld (iy+000h),030h		;7a82   ; alto
	ld (iy+001h),02ch		;7a86   ; 48 de alto
	ld a,(0829eh)		;7a8a   ; 44 de ancho
	ld (iy+002h),a		;7a8d   ; x
	ld a,(0829fh)		;7a90   ; la altura de la nave nodriza
	sub 006h		;7a93   ; desde seis por encima
	ld (iy+003h),a		;7a95   ; altura
	ld a,(0b5c7h)		;7a98   ; los rectangulos de la vuelta anterior
	dec a			;7a9b   ; dos menos
	dec a			;7a9c
	ld (0b5c7h),a		;7a9d   ; guarda los rectangulos de la vuelta anterior
	inc iy		;7aa0
	inc iy		;7aa2
	inc iy		;7aa4
	inc iy		;7aa6
	ld (0b5c5h),iy		;7aa8   ; guarda donde acaban los de la vuelta anterior
	ret			;7aac
pinta_nave_nodriza:		; La pinta; cuando revienta, con colores al azar
	ld ix,0829eh		;7aad   ; la x de la nave nodriza
	ld a,(05acah)		;7ab1   ; queda algo?
	and a			;7ab4
	jr nz,pinta_nave_nodriza_4		;7ab5
	ld a,(07a73h)		;7ab7   ; una vuelta si y otra no
	xor 0ffh		;7aba
	ld (07a73h),a		;7abc   ; guarda alterna el ruido de la explosion
	jr nz,pinta_nave_nodriza_1		;7abf
	ld a,018h		;7ac1   ; el efecto 0x18
	call pide_efecto		;7ac3   ; pide el efecto A
pinta_nave_nodriza_1:
	ld a,(05acbh)		;7ac6   ; la ultima vuelta?
	dec a			;7ac9
	jr z,pinta_nave_nodriza_3		;7aca
	ld hl,06200h		;7acc   ; los colores, desde la fila 2
	call pon_direccion		;7acf   ; prepara la VRAM para escribir desde HL
	ld a,r		;7ad2   ; un color al azar, sobre negro
	and 0f0h		;7ad4
	or 001h		;7ad6
	ld bc,00016h		;7ad8   ; 5632 bytes
pinta_nave_nodriza_2:
	out (000h),a		;7adb   ; el puerto lo pone el arranque
	djnz pinta_nave_nodriza_2		;7add
	dec c			;7adf
	jr nz,pinta_nave_nodriza_2		;7ae0
	ei			;7ae2
	jr pinta_nave_nodriza_4		;7ae3
pinta_nave_nodriza_3:
	call marca_jugador		;7ae5   ; los de verdad
pinta_nave_nodriza_4:
	ld a,(ix+002h)		;7ae8   ; el dibujo es el unico que tiene
	inc a			;7aeb
	call pinta_compuesto		;7aec   ; pinta un dibujo hecho de varias piezas
	ret			;7aef
escribe_energia:		; La barra de la energia del MegaPhoenix
	ld hl,0418ah		;7af0   ; la fila y la casilla de la barra
	ld a,(07b73h)		;7af3   ; la energia del MegaPhoenix: 16 al empezar
	jr una_barra		;7af6   ; media barra
escribe_escudo:		; La barra del escudo
	ld hl,0417ah		;7af8   ; la mitad de arriba de la carga
	ld a,(083a2h)		;7afb   ; la carga del escudo: 24 es llena
	sub 010h		;7afe   ; lo que pasa de 16
	jr nc,escribe_escudo_1		;7b00
	xor a			;7b02
escribe_escudo_1:
	call una_barra		;7b03   ; media barra
	ld hl,0416ah		;7b06
	ld a,(083a2h)		;7b09   ; la carga del escudo: 24 es llena
	cp 010h		;7b0c
	jr c,una_barra		;7b0e   ; la primera mitad
	ld a,010h		;7b10
una_barra:		; Media barra: dos casillas de cuatro lineas
	ld de,07b43h		;7b12   ; los dibujos, de dos en dos
	and 0feh		;7b15
	add a,e			;7b17
	ld e,a			;7b18
	adc a,d			;7b19
	sub e			;7b1a
	ld d,a			;7b1b
	call pon_direccion		;7b1c   ; prepara la VRAM para escribir desde HL
	ld a,(de)			;7b1f
	call manda_vram		;7b20   ; cuatro lineas iguales
	call manda_vram		;7b23   ; el byte siguiente a la VRAM
	call manda_vram		;7b26   ; el byte siguiente a la VRAM
	call manda_vram		;7b29   ; el byte siguiente a la VRAM
	ld a,l			;7b2c
	add a,008h		;7b2d   ; la casilla de al lado
	ld l,a			;7b2f
	call pon_direccion		;7b30   ; prepara la VRAM para escribir desde HL
	inc de			;7b33
	ld a,(de)			;7b34
	call manda_vram		;7b35   ; el byte siguiente a la VRAM
	call manda_vram		;7b38   ; el byte siguiente a la VRAM
	call manda_vram		;7b3b   ; el byte siguiente a la VRAM
	call manda_vram		;7b3e   ; el byte siguiente a la VRAM
	ei			;7b41
	ret			;7b42

; ----------------------------------------------------------------------
; DATOS barras: Los dibujos de las barras, segun la carga
;   0x7b43..0x7b55  (18 bytes)
DATA_barras:
	defb 000h,000h	; 7b43
	defb 080h,000h	; 7b45
	defb 0a0h,000h	; 7b47
	defb 0a8h,000h	; 7b49
	defb 0aah,000h	; 7b4b
	defb 0aah,080h	; 7b4d
	defb 0aah,0a0h	; 7b4f
	defb 0aah,0a8h	; 7b51
	defb 0aah,0aah	; 7b53

; ----------------------------------------------------------------------
; DATOS var_jugador: El jugador marcado, el que juega y si se ha abandonado
;   0x7b55..0x7b58  (3 bytes)

; ----------------------------------------------------------------------
; ===== LAS VARIABLES Y LAS TABLAS =====
; ----------------------------------------------------------------------
DATA_var_jugador:
	defb 000h,000h,000h	; 7b55

; ----------------------------------------------------------------------
; DATOS var_partida: Los 28 bytes del jugador que juega: clase de oleada,
;   nivel, oleada, vidas, nave, puntos, tope, los 12 pajaros, las 6 aguilas y
;   la energia
;   0x7b58..0x7b74  (28 bytes)
DATA_var_partida:
	defb 000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b58  ............................

; ----------------------------------------------------------------------
; DATOS guarda_jugador_1: Los mismos 28 bytes, guardados, del jugador 1
;   0x7b74..0x7b90  (28 bytes)
DATA_guarda_jugador_1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b74  ............................

; ----------------------------------------------------------------------
; DATOS guarda_jugador_2: Los del jugador 2
;   0x7b90..0x7bac  (28 bytes)
DATA_guarda_jugador_2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b90  ............................

; ----------------------------------------------------------------------
; DATOS ficha_nave: La nave: x, altura, inclinacion, estado (1 viva, 2
;   estalla, 3 escudo), que nave es y hacia donde se inclina
;   0x7bac..0x7bb3  (7 bytes)
DATA_ficha_nave:
	defb 01ah,0aah,000h,001h,000h,000h,000h	; 7bac

; ----------------------------------------------------------------------
; DATOS canones: Un canon por nave: x, altura, dibujo, disparando, dibujos,
;   espera y cada cuanto dispara
;   0x7bb3..0x7bcf  (28 bytes)
DATA_canones:
	defb 000h,000h,000h,000h,004h,000h,006h	; 7bb3
	defb 000h,000h,000h,000h,004h,000h,00ah	; 7bba
	defb 000h,000h,000h,000h,007h,000h,00ah	; 7bc1
	defb 000h,000h,000h,000h,007h,000h,00ah	; 7bc8

; ----------------------------------------------------------------------
; DATOS rutinas_canon: La rutina del canon de cada nave
;   0x7bcf..0x7bd7  (8 bytes)
DATA_rutinas_canon:
	defw 06c3ah,06c76h,06cb2h,06d23h	; 7bcf  -> canon_1 canon_2 canon_3 canon_4

; ----------------------------------------------------------------------
; DATOS fichas_canon: La ficha del canon de cada nave
;   0x7bd7..0x7bdf  (8 bytes)
DATA_fichas_canon:
	defw 07bb3h,07bbah,07bc1h,07bc8h	; 7bd7  -> DATA_canones 0x7bba 0x7bc1 0x7bc8

; ----------------------------------------------------------------------
; DATOS dibujos_nave: Los nueve dibujos de la nave: tinta y mascara
;   0x7bdf..0x7c03  (36 bytes)
DATA_dibujos_nave:
	defw 0a2f2h,0a324h	; 7bdf
	defw 0a28eh,0a2c0h	; 7be3
	defw 0a22ah,0a25ch	; 7be7
	defw 0a1c6h,0a1f8h	; 7beb  -> DATA_dib_nave 0xa1f8
	defw 0a2f2h,0a324h	; 7bef
	defw 0a28eh,0a2c0h	; 7bf3
	defw 0a22ah,0a25ch	; 7bf7
	defw 0a1c6h,0a1f8h	; 7bfb  -> DATA_dib_nave 0xa1f8
	defw 0a2f2h,0a324h	; 7bff

; ----------------------------------------------------------------------
; DATOS dibujos_canon_1: Los del canon estrecho
;   0x7c03..0x7c17  (20 bytes)
DATA_dibujos_canon_1:
	defw 0a356h,0a368h	; 7c03  -> DATA_dib_canon_centro 0xa368
	defw 0a37ah,0a38ch	; 7c07
	defw 0a39eh,0a3b0h	; 7c0b
	defw 0a37ah,0a38ch	; 7c0f
	defw 0a37ah,0a38ch	; 7c13

; ----------------------------------------------------------------------
; DATOS dibujos_canon_2: Los del canon ancho
;   0x7c17..0x7c2b  (20 bytes)
DATA_dibujos_canon_2:
	defw 0a3c2h,0a3d4h	; 7c17
	defw 0a3e6h,0a3f8h	; 7c1b
	defw 0a40ah,0a41ch	; 7c1f
	defw 0a3e6h,0a3f8h	; 7c23
	defw 0a3e6h,0a3f8h	; 7c27

; ----------------------------------------------------------------------
; DATOS dibujos_canon_3: Los de los dos canones estrechos de los lados
;   0x7c2b..0x7c4b  (32 bytes)
DATA_dibujos_canon_3:
	defw 0a42eh,0a440h	; 7c2b  -> DATA_dib_canon_estrecho 0xa440
	defw 0a452h,0a464h	; 7c2f
	defw 0a452h,0a464h	; 7c33
	defw 0a476h,0a488h	; 7c37
	defw 0a476h,0a488h	; 7c3b
	defw 0a452h,0a464h	; 7c3f
	defw 0a452h,0a464h	; 7c43
	defw 0a42eh,0a440h	; 7c47  -> DATA_dib_canon_estrecho 0xa440

; ----------------------------------------------------------------------
; DATOS dibujos_canon_4: Los de los dos canones anchos de los lados
;   0x7c4b..0x7c6b  (32 bytes)
DATA_dibujos_canon_4:
	defw 0a49ah,0a4bch	; 7c4b  -> DATA_dib_canon_ancho 0xa4bc
	defw 0a4deh,0a500h	; 7c4f
	defw 0a4deh,0a500h	; 7c53
	defw 0a522h,0a544h	; 7c57
	defw 0a522h,0a544h	; 7c5b
	defw 0a4deh,0a500h	; 7c5f
	defw 0a4deh,0a500h	; 7c63
	defw 0a49ah,0a4bch	; 7c67  -> DATA_dib_canon_ancho 0xa4bc

; ----------------------------------------------------------------------
; DATOS tiros: Los tiros: x, altura, lo que sube, ancho y si esta. Hay sitio
;   para seis; se usan tres
;   0x7c6b..0x7c89  (30 bytes)
DATA_tiros:
	defb 000h,000h,0f8h,000h,000h	; 7c6b
	defb 000h,000h,0f8h,000h,000h	; 7c70
	defb 000h,000h,0f8h,000h,000h	; 7c75
	defb 000h,000h,0f8h,000h,000h	; 7c7a
	defb 000h,000h,0f8h,000h,000h	; 7c7f
	defb 000h,000h,0f8h,000h,000h	; 7c84

; ----------------------------------------------------------------------
; DATOS var_tiro: Como sale el tiro: ancho, altura, hacia la derecha y si
;   dispara el otro canon
;   0x7c89..0x7c8d  (4 bytes)
DATA_var_tiro:
	defb 000h,000h,000h,001h	; 7c89

; ----------------------------------------------------------------------
; DATOS var_explosion: El dibujo de la explosion, su espera y la franja de la
;   nave
;   0x7c8d..0x7c90  (3 bytes)
DATA_var_explosion:
	defb 000h,002h,000h	; 7c8d

; ----------------------------------------------------------------------
; DATOS dibujos_explosion: Cuantos son (9) y, de cada uno: corrimiento x e y,
;   tinta y mascara
;   0x7c90..0x7cc7  (55 bytes)
DATA_dibujos_explosion:
	defb 009h	; 7c90
	defw 00000h,0abceh,0abf0h	; 7c91  -> 0x0000 DATA_dib_explosion 0xabf0
	defw 00000h,0ac12h,0ac34h	; 7c97
	defw 00000h,0ac56h,0ac78h	; 7c9d
	defw 00000h,0ac9ah,0acbch	; 7ca3
	defw 00000h,0acdeh,0ad00h	; 7ca9
	defw 00000h,0ad22h,0ad44h	; 7caf
	defw 00000h,0ad66h,0ad88h	; 7cb5
	defw 00000h,0adaah,0adcch	; 7cbb
	defw 00000h,0adeeh,0ae10h	; 7cc1

; ----------------------------------------------------------------------
; DATOS cajas_nave: La caja de cada una de las cuatro naves: corrimiento x e
;   y, ancho y alto
;   0x7cc7..0x7cd7  (16 bytes)
DATA_cajas_nave:
	defb 000h,0ffh,006h,013h	; 7cc7
	defb 001h,0fch,005h,016h	; 7ccb
	defb 0fdh,0feh,00ah,016h	; 7ccf
	defb 0fch,0feh,00ch,016h	; 7cd3

; ----------------------------------------------------------------------
; DATOS aleteo: Los dibujos del pajaro en la bandada. Se usan los cuatro
;   primeros
;   0x7cd7..0x7ce3  (12 bytes)
DATA_aleteo:
	defw 0a89eh,0a8e2h,0a926h,0a926h,0a926h,0a8e2h	; 7cd7

; ----------------------------------------------------------------------
; DATOS direcciones: Las nueve direcciones de un pajaro: lo que avanza, lo que
;   baja y sus cuatro dibujos
;   0x7ce3..0x7d3d  (90 bytes)
DATA_direcciones:
	defb 001h,0fch	; 7ce3
	defw 0a56eh,0a5b2h,0a5f6h,0a5b2h	; 7ce5  -> DATA_dib_pajaros 0xa5b2 0xa5f6 0xa5b2
	defb 0ffh,0fch	; 7ced
	defw 0a63ah,0a67eh,0a6c2h,0a67eh	; 7cef
	defb 001h,004h	; 7cf7
	defw 0a706h,0a74ah,0a78eh,0a74ah	; 7cf9
	defb 0ffh,004h	; 7d01
	defw 0a7d2h,0a816h,0a85ah,0a816h	; 7d03
	defb 000h,0fch	; 7d0b
	defw 0a89eh,0a8e2h,0a926h,0a8e2h	; 7d0d
	defb 000h,004h	; 7d15
	defw 0a96ah,0a9aeh,0a9f2h,0a9aeh	; 7d17
	defb 000h,008h	; 7d1f
	defw 0a96ah,0a96ah,0a96ah,0a96ah	; 7d21
	defb 001h,000h	; 7d29
	defw 0aa36h,0aa7ah,0aabeh,0aa7ah	; 7d2b
	defb 0ffh,000h	; 7d33
	defw 0ab02h,0ab46h,0ab8ah,0ab46h	; 7d35

; ----------------------------------------------------------------------
; DATOS tabla_direcciones: La direccion que toca a cada numero de paso: 0 a 10
;   0x7d3d..0x7d53  (22 bytes)
DATA_tabla_direcciones:
	defw 07d1fh,07d0bh,07d15h,00000h,07d33h,07cedh,07d01h,00000h,07d29h,07ce3h,07cf7h	; 7d3d

; ----------------------------------------------------------------------
; DATOS var_bandada: La bandada: aleteo, x, altura, espera, cada cuanto, uno
;   que nadie lee, atacando, hasta el ataque y cuantos quedan
;   0x7d53..0x7d5c  (9 bytes)
DATA_var_bandada:
	defb 000h,004h,012h,001h,001h,000h,000h,028h,00ch	; 7d53  .......(.

; ----------------------------------------------------------------------
; DATOS pajaros: Las doce fichas de los pajaros
;   0x7d5c..0x7e10  (180 bytes)
DATA_pajaros:
	defb 000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d5c  ...............
	defb 000h,000h,000h,000h,00ah,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d6b  ...............
	defb 000h,000h,000h,000h,014h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d7a  ...............
	defb 000h,000h,000h,000h,01eh,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d89  ...............
	defb 000h,000h,000h,000h,028h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d98  ....(..........
	defb 000h,000h,000h,000h,004h,016h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7da7  ...............
	defb 000h,000h,000h,000h,00eh,016h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7db6  ...............
	defb 000h,000h,000h,000h,018h,016h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dc5  ...............
	defb 000h,000h,000h,000h,022h,016h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dd4  ...."..........
	defb 000h,000h,000h,000h,02ch,016h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7de3  ....,..........
	defb 000h,000h,000h,000h,02ch,016h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7df2  ....,..........
	defb 000h,000h,000h,000h,02ch,016h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e01  ....,..........

; ----------------------------------------------------------------------
; DATOS explosiones: Seis explosiones: x, altura, dibujo, si esta y su lista
;   0x7e10..0x7e34  (36 bytes)
DATA_explosiones:
	defb 000h,000h,000h,000h,000h,000h	; 7e10
	defb 000h,000h,000h,000h,000h,000h	; 7e16
	defb 000h,000h,000h,000h,000h,000h	; 7e1c
	defb 000h,000h,000h,000h,000h,000h	; 7e22
	defb 000h,000h,000h,000h,000h,000h	; 7e28
	defb 000h,000h,000h,000h,000h,000h	; 7e2e

; ----------------------------------------------------------------------
; DATOS huevos: Los huevos que caen: x, altura, lo que baja y si esta. Hay
;   sitio para siete; se usan cinco
;   0x7e34..0x7e50  (28 bytes)
DATA_huevos:
	defb 000h,000h,000h,000h	; 7e34
	defb 000h,000h,000h,000h	; 7e38
	defb 000h,000h,000h,000h	; 7e3c
	defb 000h,000h,000h,000h	; 7e40
	defb 000h,000h,000h,000h	; 7e44
	defb 000h,000h,000h,000h	; 7e48
	defb 000h,000h,000h,000h	; 7e4c

; ----------------------------------------------------------------------
; DATOS lista_explosion: Los nueve dibujos de una explosion
;   0x7e50..0x7e87  (55 bytes)
DATA_lista_explosion:
	defb 009h	; 7e50
	defw 00000h,0abceh,0abf0h	; 7e51  -> 0x0000 DATA_dib_explosion 0xabf0
	defw 00000h,0ac12h,0ac34h	; 7e57
	defw 00000h,0ac56h,0ac78h	; 7e5d
	defw 00000h,0ac9ah,0acbch	; 7e63
	defw 00000h,0acdeh,0ad00h	; 7e69
	defw 00000h,0ad22h,0ad44h	; 7e6f
	defw 00000h,0ad66h,0ad88h	; 7e75
	defw 00000h,0adaah,0adcch	; 7e7b
	defw 00000h,0adeeh,0ae10h	; 7e81

; ----------------------------------------------------------------------
; DATOS sitios_oleada_1: Donde va cada pajaro en la bandada de la primera
;   oleada: x y altura
;   0x7e87..0x7e9f  (24 bytes)
DATA_sitios_oleada_1:
	defb 000h,00ch	; 7e87
	defb 00ah,00ch	; 7e89
	defb 014h,00ch	; 7e8b
	defb 01eh,00ch	; 7e8d
	defb 028h,00ch	; 7e8f
	defb 005h,01eh	; 7e91
	defb 00fh,01eh	; 7e93
	defb 019h,01eh	; 7e95
	defb 023h,01eh	; 7e97
	defb 00ah,030h	; 7e99
	defb 014h,030h	; 7e9b
	defb 01eh,030h	; 7e9d

; ----------------------------------------------------------------------
; DATOS sitios_oleada_2: En la de la segunda
;   0x7e9f..0x7eb7  (24 bytes)
DATA_sitios_oleada_2:
	defb 00ah,00ch	; 7e9f
	defb 01eh,00ch	; 7ea1
	defb 005h,01eh	; 7ea3
	defb 023h,01eh	; 7ea5
	defb 000h,030h	; 7ea7
	defb 00ah,030h	; 7ea9
	defb 01eh,030h	; 7eab
	defb 028h,030h	; 7ead
	defb 005h,042h	; 7eaf
	defb 023h,042h	; 7eb1
	defb 00ah,054h	; 7eb3
	defb 01eh,054h	; 7eb5

; ----------------------------------------------------------------------
; DATOS sitios_nave: Los cuatro sitios de los pajaros que salen con la nave.
;   Los otros ocho se leen de lo que sigue
;   0x7eb7..0x7ebf  (8 bytes)
DATA_sitios_nave:
	defb 00ah,00ch	; 7eb7
	defb 01eh,00ch	; 7eb9
	defb 000h,018h	; 7ebb
	defb 028h,018h	; 7ebd

; ----------------------------------------------------------------------
; DATOS pasos_izquierda: Ataque hacia la izquierda y vuelta
;   0x7ebf..0x7eda  (27 bytes)
DATA_pasos_izquierda:
	defb 082h,005h,083h,004h,082h,006h,082h,002h,085h,00ah,082h,002h,085h,006h,082h,002h	; 7ebf  ................
	defb 085h,00ah,082h,002h,085h,006h,082h,002h,085h,00ah,0ffh	; 7ecf  ...........

; ----------------------------------------------------------------------
; DATOS pasos_derecha: Ataque hacia la derecha y vuelta
;   0x7eda..0x7ef5  (27 bytes)
DATA_pasos_derecha:
	defb 082h,009h,083h,008h,082h,00ah,082h,002h,085h,006h,082h,002h,085h,00ah,082h,002h	; 7eda  ................
	defb 085h,006h,082h,002h,085h,00ah,082h,002h,085h,006h,0ffh	; 7eea  ...........

; ----------------------------------------------------------------------
; DATOS pasos_abajo: Ataque recto. Desde 0x7EF8, lo que sigue el que ha
;   paseado por abajo
;   0x7ef5..0x7f42  (77 bytes)
DATA_pasos_abajo:
	defb 094h,000h,0ffh,082h,005h,082h,009h,084h,008h,082h,009h,082h,005h,084h,004h,082h	; 7ef5  ................
	defb 005h,082h,009h,084h,008h,082h,009h,082h,005h,084h,004h,082h,005h,082h,009h,084h	; 7f05  ................
	defb 008h,082h,009h,082h,005h,084h,004h,0ffh,081h,005h,081h,009h,082h,008h,081h,009h	; 7f15  ................
	defb 081h,005h,082h,004h,081h,005h,081h,009h,082h,008h,081h,009h,081h,005h,082h,004h	; 7f25  ................
	defb 081h,005h,081h,009h,082h,008h,081h,009h,081h,005h,082h,004h,0ffh	; 7f35  .............

; ----------------------------------------------------------------------
; DATOS pasos_sigue: Lo que se hace al acabar cualquier lista
;   0x7f42..0x7f64  (34 bytes)
DATA_pasos_sigue:
	defb 085h,005h,085h,009h,085h,005h,085h,009h,085h,005h,085h,009h,085h,005h,085h,009h	; 7f42  ................
	defb 0ffh,083h,005h,083h,009h,083h,005h,083h,009h,083h,005h,083h,009h,083h,005h,083h	; 7f52  ................
	defb 009h,0ffh	; 7f62

; ----------------------------------------------------------------------
; DATOS pasos_sube_izquierda: La vuelta que empieza hacia la izquierda
;   0x7f64..0x7f7f  (27 bytes)
DATA_pasos_sube_izquierda:
	defb 084h,006h,082h,004h,084h,005h,084h,004h,082h,006h,082h,00ah,082h,008h,084h,009h	; 7f64  ................
	defb 082h,008h,084h,00ah,082h,008h,082h,009h,082h,005h,0ffh	; 7f74  ...........

; ----------------------------------------------------------------------
; DATOS pasos_sube_derecha: La vuelta que empieza hacia la derecha
;   0x7f7f..0x7f9a  (27 bytes)
DATA_pasos_sube_derecha:
	defb 084h,00ah,082h,008h,084h,009h,082h,008h,082h,00ah,082h,006h,082h,004h,084h,005h	; 7f7f  ................
	defb 082h,004h,084h,006h,082h,004h,082h,005h,082h,009h,0ffh	; 7f8f  ...........

; ----------------------------------------------------------------------
; DATOS pasos_de_lado: Cincuenta pasos a la izquierda, y cincuenta a la
;   derecha
;   0x7f9a..0x7fa0  (6 bytes)
DATA_pasos_de_lado:
	defb 0b2h,004h,0ffh	; 7f9a
	defb 0b2h,008h,0ffh	; 7f9d

; ----------------------------------------------------------------------
; DATOS aguilas: Las fichas de las aguilas. Hay sitio para seis; se usan cinco
;   0x7fa0..0x8012  (114 bytes)
DATA_aguilas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fa0  ...................
	defb 000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fb3  ...................
	defb 000h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fc6  . .................
	defb 000h,030h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fd9  .0.................
	defb 000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fec  .@.................
	defb 000h,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fff  .P.................

; ----------------------------------------------------------------------
; DATOS cajas_aguila: La caja del aguila contra la nave en cada estado:
;   corrimiento x e y, ancho y alto
;   0x8012..0x8032  (32 bytes)
DATA_cajas_aguila:
	defb 000h,000h,000h,000h	; 8012
	defb 001h,002h,004h,00ah	; 8016
	defb 002h,002h,008h,00ah	; 801a
	defb 002h,002h,008h,00ah	; 801e
	defb 002h,002h,002h,002h	; 8022
	defb 002h,002h,002h,002h	; 8026
	defb 002h,002h,002h,002h	; 802a
	defb 002h,002h,002h,002h	; 802e

; ----------------------------------------------------------------------
; DATOS var_aguilas: Espera del aleteo, lanzadas, sitio de paso (dos bytes),
;   dos que nadie lee, cuantas quedan y que oleada
;   0x8032..0x803a  (8 bytes)
DATA_var_aguilas:
	defb 002h,000h,000h,000h,000h,000h,005h,000h	; 8032  ........

; ----------------------------------------------------------------------
; DATOS aguila_piezas: Los dibujos del aguila y del huevo: cuantas piezas y,
;   de cada una, corrimiento, tinta y mascara
;   0x803a..0x8106  (204 bytes)
DATA_aguila_piezas:
	defb 001h,001h,000h,082h,0afh,0a4h,0afh,001h,001h,000h,082h,0afh,0a4h,0afh,001h,001h	; 803a  ................
	defb 000h,0c6h,0afh,0e8h,0afh,001h,000h,000h,00ah,0b0h,03ch,0b0h,001h,000h,000h,00ah	; 804a  ..........<.....
	defb 0b0h,03ch,0b0h,002h,000h,000h,06eh,0b0h,090h,0b0h,005h,000h,0b2h,0b0h,0d4h,0b0h	; 805a  .<....n.........
	defb 003h,004h,002h,036h,0aeh,058h,0aeh,000h,002h,07ah,0aeh,090h,0aeh,008h,002h,0a6h	; 806a  ...6.X...z......
	defb 0aeh,0bch,0aeh,003h,004h,001h,036h,0aeh,058h,0aeh,000h,005h,0d2h,0aeh,0e4h,0aeh	; 807a  ......6.X.......
	defb 008h,005h,0f6h,0aeh,008h,0afh,003h,004h,000h,036h,0aeh,058h,0aeh,000h,004h,01ah	; 808a  .........6.X....
	defb 0afh,034h,0afh,008h,004h,04eh,0afh,068h,0afh,001h,004h,002h,036h,0aeh,058h,0aeh	; 809a  .4...N.h....6.X.
	defb 001h,004h,001h,036h,0aeh,058h,0aeh,001h,004h,000h,036h,0aeh,058h,0aeh,002h,004h	; 80aa  ...6.X....6.X...
	defb 002h,036h,0aeh,058h,0aeh,000h,002h,07ah,0aeh,090h,0aeh,002h,004h,001h,036h,0aeh	; 80ba  .6.X...z......6.
	defb 058h,0aeh,000h,005h,0d2h,0aeh,0e4h,0aeh,002h,004h,000h,036h,0aeh,058h,0aeh,000h	; 80ca  X..........6.X..
	defb 005h,01ah,0afh,034h,0afh,002h,004h,002h,036h,0aeh,058h,0aeh,008h,002h,0a6h,0aeh	; 80da  ...4....6.X.....
	defb 0bch,0aeh,002h,004h,001h,036h,0aeh,058h,0aeh,008h,005h,0f6h,0aeh,008h,0afh,002h	; 80ea  .....6.X........
	defb 004h,000h,036h,0aeh,058h,0aeh,008h,004h,04eh,0afh,068h,0afh	; 80fa  ..6.X...N.h.

; ----------------------------------------------------------------------
; DATOS aguila_listas: Las listas de dibujos: el huevo, se abre, se cierra,
;   volando entera, sin el ala derecha, sin la izquierda, una de un solo
;   dibujo que no se ha visto pedir y sin ninguna
;   0x8106..0x814a  (68 bytes)
DATA_aguila_listas:
	defb 001h	; 8106
	defw 0803ah	; 8107  -> DATA_aguila_piezas
	defb 006h	; 8109
	defw 0803ah,08041h,08048h,0804fh,08056h,0805dh	; 810a
	defb 006h	; 8116
	defw 0805dh,08056h,0804fh,08048h,08041h,0803ah	; 8117
	defb 004h	; 8123
	defw 0806ah,0807dh,08090h,0807dh	; 8124
	defb 004h	; 812c
	defw 080b8h,080c5h,080d2h,080c5h	; 812d
	defb 004h	; 8135
	defw 080dfh,080ech,080f9h,080ech	; 8136
	defb 001h	; 813e
	defw 0806ah	; 813f
	defb 004h	; 8141
	defw 080a3h,080aah,080b1h,080aah	; 8142

; ----------------------------------------------------------------------
; DATOS pasos_por_franja: Las dos listas de pasos de cada franja de la
;   pantalla
;   0x814a..0x815a  (16 bytes)
DATA_pasos_por_franja:
	defw 081aeh,081c1h,081d4h,081efh	; 814a
	defw 0820ah,08231h,0817fh,08198h	; 8152

; ----------------------------------------------------------------------
; DATOS margenes: Lo que ocupa a la izquierda y a la derecha, segun las alas
;   que tenga
;   0x815a..0x8166  (12 bytes)
DATA_margenes:
	defb 000h,000h	; 815a
	defb 000h,008h	; 815c
	defb 001h,00ch	; 815e
	defb 004h,008h	; 8160
	defb 000h,008h	; 8162
	defb 004h,004h	; 8164

; ----------------------------------------------------------------------
; DATOS listas_huevo: Las cinco listas de pasos que usa el huevo
;   0x8166..0x8170  (10 bytes)
DATA_listas_huevo:
	defw 0817fh,08198h,0820ah,08231h,08176h	; 8166

; ----------------------------------------------------------------------
; DATOS ordenes_huevo: Las tres ordenes en que las recorre
;   0x8170..0x8176  (6 bytes)
DATA_ordenes_huevo:
	defw 08261h,08267h,0826ch	; 8170  -> DATA_orden_listas 0x8267 0x826c

; ----------------------------------------------------------------------
; DATOS pasos_aguila: Las listas de pasos de las aguilas: bit 6, a la
;   izquierda; con el bit 7, las veces. 0xFF las cierra
;   0x8176..0x8261  (235 bytes)
DATA_pasos_aguila:
	defb 082h,041h,082h,000h,082h,021h,082h,000h,0ffh,021h,021h,022h,022h,023h,023h,023h	; 8176  .A...!...!!""###
	defb 024h,024h,024h,025h,024h,024h,024h,023h,023h,023h,022h,022h,022h,0ffh,021h,021h	; 8186  $$$%$$$###""".!!
	defb 021h,0ffh,041h,041h,042h,042h,043h,043h,044h,044h,044h,045h,044h,044h,043h,043h	; 8196  !.AABBCCDDDEDDCC
	defb 042h,042h,042h,0ffh,041h,041h,041h,0ffh,021h,021h,022h,022h,023h,022h,022h,021h	; 81a6  BBB.AAA.!!""#""!
	defb 021h,041h,041h,042h,042h,043h,042h,042h,041h,041h,0ffh,041h,041h,042h,042h,043h	; 81b6  !AABBCBBAA.AABBC
	defb 042h,042h,041h,041h,021h,021h,022h,022h,023h,022h,022h,021h,021h,0ffh,021h,021h	; 81c6  BBAA!!""#""!!.!!
	defb 022h,022h,023h,023h,024h,023h,023h,022h,022h,021h,021h,041h,041h,042h,042h,043h	; 81d6  ""##$##""!!AABBC
	defb 043h,044h,043h,043h,042h,042h,041h,041h,0ffh,041h,041h,042h,042h,043h,043h,044h	; 81e6  CDCCBBAA.AABBCCD
	defb 043h,043h,042h,042h,041h,041h,021h,021h,022h,022h,023h,023h,024h,023h,023h,022h	; 81f6  CCBBAA!!""##$##"
	defb 022h,021h,021h,0ffh,081h,020h,021h,021h,022h,022h,023h,023h,024h,024h,025h,024h	; 8206  "!!.. !!""##$$%$
	defb 024h,023h,023h,022h,022h,021h,021h,081h,040h,041h,041h,042h,042h,043h,043h,044h	; 8216  $##""!!.@AABBCCD
	defb 044h,045h,044h,044h,043h,043h,042h,042h,041h,041h,0ffh,081h,040h,041h,041h,042h	; 8226  DEDDCCBBAA..@AAB
	defb 042h,043h,043h,044h,044h,045h,044h,044h,043h,043h,042h,042h,041h,041h,081h,020h	; 8236  BCCDDEDDCCBBAA. 
	defb 021h,021h,022h,022h,023h,023h,024h,024h,025h,024h,024h,023h,023h,022h,022h,021h	; 8246  !!""##$$%$$##""!
	defb 021h,0ffh,084h,041h,083h,000h,084h,021h,083h,000h,0ffh	; 8256  !..A...!...

; ----------------------------------------------------------------------
; DATOS orden_listas: En que orden recorre las listas cada huevo
;   0x8261..0x8271  (16 bytes)
DATA_orden_listas:
	defb 000h,001h,000h,001h,004h,0ffh,000h,001h,002h,004h,0ffh,001h,000h,003h,004h,0ffh	; 8261  ................

; ----------------------------------------------------------------------
; DATOS aguilas_salida: De cinco en cinco, para la primera oleada y la
;   segunda: orden, paso por el que empieza, x, vueltas hasta abrirse y altura
;   0x8271..0x829e  (45 bytes)
DATA_aguilas_salida:
	defb 000h,000h,000h,000h,000h	; 8271
	defb 001h,002h,001h,002h,001h	; 8276
	defb 000h,003h,006h,009h,00ch	; 827b
	defb 000h,000h,000h,000h,000h	; 8280
	defb 005h,006h,008h,00bh,00fh	; 8285
	defb 003h,03ah,003h,03ah,003h	; 828a
	defb 033h,037h,03ah,039h,035h	; 828f
	defb 032h,036h,038h,038h,034h	; 8294
	defb 00fh,021h,033h,045h,057h	; 8299

; ----------------------------------------------------------------------
; DATOS nave_nodriza: La ficha de la nave nodriza: x, altura, dibujo y su
;   lista
;   0x829e..0x82b1  (19 bytes)
DATA_nave_nodriza:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 829e  ...................

; ----------------------------------------------------------------------
; DATOS sin_uso_3: Cinco bytes 0x0A; no se ha visto que los lea nadie
;   0x82b1..0x82b6  (5 bytes)
DATA_sin_uso_3:
	defb 00ah,00ah,00ah,00ah,00ah	; 82b1

; ----------------------------------------------------------------------
; DATOS nave_piezas: Las siete piezas de la nave: corrimiento y dibujo, dos
;   veces
;   0x82b6..0x82e1  (43 bytes)
DATA_nave_piezas:
	defb 007h	; 82b6
	defb 012h,01fh,0b6h,09ah,0b6h,09ah	; 82b7
	defb 012h,0fah,0b6h,097h,0b6h,097h	; 82bd
	defb 00ah,000h,0dch,097h,0dch,097h	; 82c3
	defb 002h,008h,04eh,098h,04eh,098h	; 82c9
	defb 004h,018h,0b0h,099h,0b0h,099h	; 82cf
	defb 006h,020h,052h,09ah,052h,09ah	; 82d5
	defb 01eh,020h,084h,09ah,084h,09ah	; 82db

; ----------------------------------------------------------------------
; DATOS nave_lista: La lista de un solo dibujo
;   0x82e1..0x82e4  (3 bytes)
DATA_nave_lista:
	defb 001h	; 82e1
	defw 082b6h	; 82e2  -> DATA_nave_piezas

; ----------------------------------------------------------------------
; DATOS megaphoenix: La ficha del MegaPhoenix
;   0x82e4..0x82f7  (19 bytes)
DATA_megaphoenix:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 82e4  ...................

; ----------------------------------------------------------------------
; DATOS bomba_megaphoenix: Su bomba: x, altura, estado y cada cuanto la suelta
;   0x82f7..0x82fb  (4 bytes)
DATA_bomba_megaphoenix:
	defb 000h,000h,000h,000h	; 82f7

; ----------------------------------------------------------------------
; DATOS trozos: Los seis trozos que saltan: x, altura, si esta, vueltas, lo
;   que avanza, tinta y mascara
;   0x82fb..0x8331  (54 bytes)
DATA_trozos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 82fb  .........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8304  .........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 830d  .........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8316  .........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 831f  .........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8328  .........

; ----------------------------------------------------------------------
; DATOS sin_uso_4: Dieciocho ceros
;   0x8331..0x8343  (18 bytes)
DATA_sin_uso_4:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8331  ................
	defb 000h,000h	; 8341

; ----------------------------------------------------------------------
; DATOS megaphoenix_lista: Los ocho pasos del aleteo
;   0x8343..0x8354  (17 bytes)
DATA_megaphoenix_lista:
	defb 008h	; 8343
	defw 08354h,08354h,08367h,08367h,0837ah,0837ah,08367h,08367h	; 8344

; ----------------------------------------------------------------------
; DATOS megaphoenix_piezas: Los tres dibujos, de tres piezas: ala, ala y
;   cuerpo
;   0x8354..0x838d  (57 bytes)
DATA_megaphoenix_piezas:
	defb 003h	; 8354
	defb 0fdh,000h,0e2h,09ah,034h,09bh	; 8355
	defb 005h,000h,0bah,09eh,03ch,09fh	; 835b
	defb 00dh,000h,0ceh,09ch,020h,09dh	; 8361
	defb 003h	; 8367
	defb 0fdh,008h,086h,09bh,0c8h,09bh	; 8368
	defb 005h,000h,0beh,09fh,040h,0a0h	; 836e
	defb 00dh,008h,072h,09dh,0b4h,09dh	; 8374
	defb 003h	; 837a
	defb 0fdh,008h,00ah,09ch,06ch,09ch	; 837b
	defb 005h,000h,0c2h,0a0h,044h,0a1h	; 8381
	defb 00dh,008h,0f6h,09dh,058h,09eh	; 8387

; ----------------------------------------------------------------------
; DATOS megaphoenix_pasos: Como sube y baja: bit 6, abajo; bit 5, arriba; bit
;   7, las veces
;   0x838d..0x83a2  (21 bytes)
DATA_megaphoenix_pasos:
	defb 0d0h,000h,041h,042h,043h,08ah,044h,043h,042h,041h,0e4h,000h,021h,022h,023h,08ah	; 838d  ..ABC.DCBA..!"#.
	defb 024h,023h,022h,021h,0ffh	; 839d

; ----------------------------------------------------------------------
; DATOS var_escudos: La carga del escudo, lo que queda sin carga, dos que
;   nadie lee, la espera, si se recarga y el parpadeo
;   0x83a2..0x83a9  (7 bytes)
DATA_var_escudos:
	defb 018h,010h,010h,008h,008h,000h,000h	; 83a2

; ----------------------------------------------------------------------
; DATOS ficha_premio: El premio que cae: x, altura, dibujo y si esta; al
;   final, su lista
;   0x83a9..0x83b3  (10 bytes)
DATA_ficha_premio:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 83a9  ..........

; ----------------------------------------------------------------------
; DATOS premio_lista: Los cinco pasos del premio
;   0x83b3..0x83be  (11 bytes)
DATA_premio_lista:
	defb 005h	; 83b3
	defw 083beh,083c5h,083cch,083d3h,083d3h	; 83b4

; ----------------------------------------------------------------------
; DATOS premio_piezas: Sus cuatro dibujos
;   0x83be..0x83da  (28 bytes)
DATA_premio_piezas:
	defb 001h	; 83be
	defb 000h,000h	; 83bf
	defw 0b0f6h,0b110h	; 83c1  -> DATA_dib_premio 0xb110
	defb 001h	; 83c5
	defb 000h,000h	; 83c6
	defw 0b12ah,0b144h	; 83c8
	defb 001h	; 83cc
	defb 000h,000h	; 83cd
	defw 0b15eh,0b178h	; 83cf
	defb 001h	; 83d3
	defb 000h,000h	; 83d4
	defw 0b192h,0b1ach	; 83d6

; ----------------------------------------------------------------------
; DATOS sitios: Donde estan los sitios de los pajaros de esta oleada
;   0x83da..0x83dc  (2 bytes)
DATA_sitios:
	defw 00000h	; 83da

; ======================================================================
; CODIGO 0x83dc..0x860e  (562 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL PRINCIPIO DE CADA OLEADA =====
; ----------------------------------------------------------------------
pajaros_todos:		; Los doce pajaros, vivos
	ld hl,07b61h		;83dc
	ld a,001h		;83df   ; vivos
	ld b,00ch		;83e1   ; doce
pajaros_todos_1:
	ld (hl),a			;83e3
	inc hl			;83e4
	djnz pajaros_todos_1		;83e5
	ret			;83e7
guarda_pajaros:		; Apunta que pajaros quedan vivos, para la vida siguiente
	ld ix,07b61h		;83e8
	ld hl,07d5fh		;83ec   ; el estado del primero
	ld b,00ch		;83ef   ; doce
	ld de,0000fh		;83f1   ; una ficha
guarda_pajaros_1:
	ld a,(hl)			;83f4
	ld (ix+000h),a		;83f5   ; el dibujo
	inc ix		;83f8
	add hl,de			;83fa
	djnz guarda_pajaros_1		;83fb
	ret			;83fd
pon_pajaros:		; Coloca los que quedan
	ld ix,07b61h		;83fe
	ld hl,07d5fh		;8402   ; el estado del primero
	ld b,00ch		;8405   ; doce
	ld de,0000fh		;8407   ; una ficha
pon_pajaros_1:
	ld a,(ix+000h)		;840a   ; el dibujo
	ld (hl),a			;840d
	inc ix		;840e
	add hl,de			;8410
	djnz pon_pajaros_1		;8411
	xor a			;8413   ; ninguno atacando
	ld (07d59h),a		;8414   ; guarda los pajaros que han salido a atacar
	ld ix,07d5eh		;8417   ; sus sitios
	ld hl,(083dah)		;841b   ; el sitio de cada pajaro en la bandada
	ld a,(07d5bh)		;841e   ; doce, o los que haya
	ld b,a			;8421
pon_pajaros_2:
	xor a			;8422
	ld (ix+000h),a		;8423   ; el dibujo
	ld (ix+00ah),a		;8426   ; sin repeticiones
	ld (ix+00ch),a		;8429   ; puede soltar huevo
	ld a,(ix+001h)		;842c   ; el estado: 0, destruido
	and a			;842f
	jr nz,pon_pajaros_3		;8430
	ld a,(07d5bh)		;8432   ; el que no esta vivo no cuenta
	dec a			;8435
	ld (07d5bh),a		;8436   ; guarda los pajaros que quedan
	jr pon_pajaros_4		;8439
pon_pajaros_3:
	ld a,001h		;843b   ; en la bandada
	ld (ix+001h),a		;843d   ; el estado: 0, destruido
pon_pajaros_4:
	ld a,(hl)			;8440   ; la x de su sitio
	ld (ix+002h),a		;8441   ; la x de su sitio
	inc hl			;8444
	ld a,(hl)			;8445   ; y la altura
	ld (ix+003h),a		;8446   ; la altura de su sitio
	inc hl			;8449
	ld de,0000fh		;844a
	add ix,de		;844d
	djnz pon_pajaros_2		;844f
	ret			;8451
pajaro_nuevo:		; En la nave, a veces sale otro pajaro en un sitio vacio
	call azar		;8452   ; un numero al azar en HL
	ld a,h			;8455   ; una de cada ocho
	and 007h		;8456
	ret nz			;8458
	ld a,l			;8459   ; uno de los cuatro sitios
	and 003h		;845a
	ld ix,07d5ch		;845c
	ld hl,07eb7h		;8460
	ld de,0000fh		;8463
	and a			;8466
	jr z,pajaro_nuevo_2		;8467
pajaro_nuevo_1:
	add ix,de		;8469   ; su ficha
	inc hl			;846b
	inc hl			;846c
	dec a			;846d
	jr nz,pajaro_nuevo_1		;846e
pajaro_nuevo_2:
	ld a,(ix+003h)		;8470   ; ya hay uno?
	and a			;8473
	ret nz			;8474
	ld a,(hl)			;8475   ; su sitio
	ld (ix+004h),a		;8476   ; la x de su sitio
	inc hl			;8479
	ld a,(hl)			;847a
	ld (ix+005h),a		;847b   ; la altura de su sitio
	xor a			;847e
	ld (ix+002h),a		;847f   ; el dibujo
	inc a			;8482   ; en la bandada
	ld (ix+003h),a		;8483   ; el estado: 0 nada, 1 bandada, 2 ataca, 3 sube, 4 vuelve, 5 pasea
	ld a,(07d5bh)		;8486   ; los pajaros que quedan
	inc a			;8489   ; uno mas
	ld (07d5bh),a		;848a   ; guarda los pajaros que quedan
	ret			;848d
lanza_pajaro:		; Elige un pajaro y lo lanza al ataque
	ld a,(07d59h)		;848e   ; los que atacan
	cp 003h		;8491   ; segun el nivel, 0x8492
	jp nc,lanza_pajaro_nada		;8493   ; bastantes
	ld a,(07d5ah)		;8496   ; las vueltas hasta el ataque siguiente
	dec a			;8499
	ld (07d5ah),a		;849a   ; guarda las vueltas hasta el ataque siguiente
	jp nz,lanza_pajaro_nada		;849d
	ld a,005h		;84a0   ; segun el nivel, 0x84A1
	ld (07d5ah),a		;84a2   ; guarda las vueltas hasta el ataque siguiente
	call azar		;84a5   ; al azar, de 0 a 7
	ld a,h			;84a8
	and 007h		;84a9
	ld b,a			;84ab
	ld a,(07b5ah)		;84ac   ; en la nave, los que quedan cuentan doble
	cp 005h		;84af
	ld a,(07d5bh)		;84b1   ; los pajaros que quedan
	jr nz,lanza_pajaro_1		;84b4
	add a,a			;84b6
lanza_pajaro_1:
	cp b			;84b7   ; quedan pocos: sale otro
	jr c,lanza_pajaro_2		;84b8
	ld a,h			;84ba   ; si no, segun el nivel, 0x84BC
	cp 0b0h		;84bb
	jr c,lanza_pajaro_nada		;84bd
lanza_pajaro_2:
	ld a,l			;84bf   ; uno al azar
	and 00fh		;84c0
	cp 00ch		;84c2   ; no hay mas de doce
	jr nc,lanza_pajaro_nada		;84c4
	ld de,0000fh		;84c6
	ld ix,07d5ch		;84c9
	and a			;84cd
	jr z,lanza_pajaro_4		;84ce
	ld b,a			;84d0
lanza_pajaro_3:
	add ix,de		;84d1   ; su ficha
	djnz lanza_pajaro_3		;84d3
lanza_pajaro_4:
	ld a,(ix+003h)		;84d5   ; esta en la bandada?
	cp 001h		;84d8
	jr nz,lanza_pajaro_nada		;84da
	ld a,(0bf01h)		;84dc   ; entre 150 y 165 de alto se dara la vuelta
	and 00fh		;84df
	ld b,096h		;84e1
	add a,b			;84e3
	ld (ix+00dh),a		;84e4   ; la altura a la que se da la vuelta
	ld a,(07bach)		;84e7   ; la x de la nave
	ld b,a			;84ea
	ld a,(ix+000h)		;84eb   ; la nave, a que lado?
	sub b			;84ee
	jr nc,lanza_pajaro_7		;84ef
	neg		;84f1
	cp 00ah		;84f3   ; casi encima?
	jr nc,lanza_pajaro_6		;84f5
lanza_pajaro_5:
	ld hl,07ef5h		;84f7   ; recto
	ld a,017h		;84fa
	jr lanza_pajaro_8		;84fc
lanza_pajaro_6:
	ld hl,07edah		;84fe   ; hacia la izquierda, con el efecto 0x16
	ld a,016h		;8501
	jr lanza_pajaro_8		;8503
lanza_pajaro_7:
	cp 00ah		;8505   ; casi encima?
	jr c,lanza_pajaro_5		;8507
	ld hl,07ebfh		;8509   ; hacia la derecha
	ld a,016h		;850c
lanza_pajaro_8:
	call pide_efecto		;850e   ; pide el efecto A
	ld (ix+00ah),l		;8511   ; su lista de pasos
	ld (ix+00bh),h		;8514   ; y byte alto
	ld (ix+003h),002h		;8517   ; ataca
	ld a,(07d59h)		;851b   ; los pajaros que han salido a atacar
	inc a			;851e
	ld (07d59h),a		;851f   ; guarda los pajaros que han salido a atacar
lanza_pajaro_nada:
	ret			;8522
aguilas_todas:		; Las aguilas, vivas y en huevo
	ld hl,07b6dh		;8523
	ld a,007h		;8526   ; en huevo
	ld b,006h		;8528   ; seis
aguilas_todas_1:
	ld (hl),a			;852a
	inc hl			;852b
	djnz aguilas_todas_1		;852c
	ret			;852e
guarda_aguilas:		; Apunta que aguilas quedan
	ld hl,07fa3h		;852f   ; el estado de la primera
	ld ix,07b6dh		;8532
	ld de,00013h		;8536   ; una ficha
	ld b,006h		;8539   ; seis
guarda_aguilas_1:
	ld a,(hl)			;853b
	ld (ix+000h),a		;853c
	inc ix		;853f
	add hl,de			;8541
	djnz guarda_aguilas_1		;8542
	ret			;8544
pon_aguilas:		; Coloca las que quedan, en huevo
	ld hl,07fa3h		;8545   ; el estado de la primera
	ld ix,07b6dh		;8548
	ld de,00013h		;854c   ; una ficha
	ld b,006h		;854f   ; seis
pon_aguilas_1:
	ld a,(ix+000h)		;8551   ; su x
	ld (hl),a			;8554
	inc ix		;8555   ; el estado que tenia
	add hl,de			;8557
	djnz pon_aguilas_1		;8558
	ld ix,07fa0h		;855a
	ld a,(08038h)		;855e   ; las aguilas que quedan
	ld b,a			;8561
pon_aguilas_2:
	ld (ix+002h),0ffh		;8562   ; el dibujo, antes del primero
	ld a,(ix+003h)		;8566   ; el estado: 1 huevo, 2 vuela, 3 en picado, 4 se abre, 5 se cierra, 7 huevo del principio
	and a			;8569
	jr nz,pon_aguilas_3		;856a
	ld a,(08038h)		;856c   ; destruida: no cuenta
	dec a			;856f
	ld (08038h),a		;8570   ; guarda las aguilas que quedan
	jr pon_aguilas_4		;8573
pon_aguilas_3:
	ld (ix+003h),007h		;8575   ; el huevo del principio
pon_aguilas_4:
	ld hl,08299h		;8579   ; las alturas
	call lee_salida_1		;857c   ; el dato del aguila B
	ld (ix+001h),a		;857f   ; a esa altura volvera
	ld (ix+00fh),a		;8582   ; las x
	ld hl,08285h		;8585
	call lee_salida		;8588   ; lee un dato de la oleada de aguilas que toca
	ld (ix+000h),a		;858b   ; cuando se abre
	ld hl,0828fh		;858e
	call lee_salida		;8591   ; menos cuanto mas nivel, 0x8595
	sub 000h		;8594
	ld (ix+00eh),a		;8596   ; las vueltas hasta abrirse
	ld (ix+00ch),000h		;8599   ; las veces que quedan
	ld hl,08106h		;859d   ; los dibujos del huevo
	ld (ix+008h),l		;85a0   ; su lista de dibujos
	ld (ix+009h),h		;85a3   ; y byte alto
	ld hl,08271h		;85a6   ; en que orden sigue sus listas
	call lee_salida		;85a9   ; lee un dato de la oleada de aguilas que toca
	add a,a			;85ac
	ld hl,08170h		;85ad   ; la tabla de ordenes
	add a,l			;85b0
	ld l,a			;85b1
	ld a,h			;85b2
	adc a,000h		;85b3
	ld h,a			;85b5
	ld a,(hl)			;85b6
	inc hl			;85b7
	ld h,(hl)			;85b8
	ld l,a			;85b9
	ld a,(hl)			;85ba   ; la primera de sus listas
	inc hl			;85bb
	ld (ix+011h),l		;85bc   ; por donde va el orden de sus listas
	ld (ix+012h),h		;85bf   ; y byte alto
	ld (0860eh),a		;85c2   ; guarda sitio de paso
	ld hl,0827bh		;85c5   ; por que paso empieza
	call lee_salida		;85c8   ; lee un dato de la oleada de aguilas que toca
	ld (0860fh),a		;85cb   ; guarda sitio de paso
	ld a,(0860eh)		;85ce   ; sitio de paso
	add a,a			;85d1
	ld e,a			;85d2
	ld d,000h		;85d3
	ld hl,08166h		;85d5
	add hl,de			;85d8   ; la tabla de listas
	ld a,(hl)			;85d9
	inc hl			;85da
	ld h,(hl)			;85db
	ld l,a			;85dc
	ld a,(0860fh)		;85dd   ; sitio de paso
	ld e,a			;85e0
	ld d,000h		;85e1   ; y el paso
	add hl,de			;85e3
	ld (ix+00ah),l		;85e4   ; por donde va su lista de pasos
	ld (ix+00bh),h		;85e7   ; y byte alto
	ld a,001h		;85ea
	call pon_margenes		;85ec   ; lo que ocupa segun las alas que tenga
	ld de,00013h		;85ef
	add ix,de		;85f2
	dec b			;85f4
	jp nz,pon_aguilas_2		;85f5
	ret			;85f8
lee_salida:		; Lee un dato de la oleada de aguilas que toca
	ld a,(08039h)		;85f9   ; cual de las dos oleadas
	and a			;85fc
	jr z,lee_salida_1		;85fd   ; el dato del aguila B
	ld de,00005h		;85ff   ; cinco mas alla
	add hl,de			;8602
lee_salida_1:		; El dato del aguila B
	ld a,005h		;8603   ; el aguila, contando desde 0
	sub b			;8605
	add a,l			;8606
	ld l,a			;8607
	ld a,h			;8608
	adc a,000h		;8609
	ld h,a			;860b
	ld a,(hl)			;860c
	ret			;860d

; ----------------------------------------------------------------------
; DATOS paso: Sitio de paso
;   0x860e..0x8610  (2 bytes)
DATA_paso:
	defb 000h,000h	; 860e

; ======================================================================
; CODIGO 0x8610..0x8a87  (1143 bytes)
; ======================================================================


pon_margenes:		; Lo que ocupa segun las alas que tenga
	ld hl,0815ah		;8610   ; dos bytes por caso
	add a,a			;8613
	add a,l			;8614
	ld l,a			;8615
	ld a,h			;8616
	adc a,000h		;8617
	ld h,a			;8619
	ld a,(hl)			;861a
	ld (ix+006h),a		;861b   ; lo que ocupa a la izquierda
	inc hl			;861e
	ld a,(hl)			;861f
	ld (ix+007h),a		;8620   ; lo que ocupa a la derecha
	ret			;8623
pon_megaphoenix:		; Coloca el MegaPhoenix; si ya no le queda energia, no sale
	xor a			;8624   ; no hay bomba
	ld (082f9h),a		;8625   ; guarda su bomba: 0 no hay, 1 cayendo, 2 a 5 estallando
	ld ix,082e4h		;8628   ; la x del MegaPhoenix
	ld (ix+003h),001h		;862c   ; esta
	ld (ix+002h),000h		;8630   ; el dibujo
	ld hl,08343h		;8634   ; sus dibujos
	ld (ix+008h),l		;8637   ; su lista de dibujos
	ld (ix+009h),h		;863a   ; y byte alto
	ld hl,0838dh		;863d   ; y sus alturas
	ld (ix+00ah),l		;8640   ; por donde va su lista de alturas
	ld (ix+00bh),h		;8643   ; y byte alto
	ld (ix+000h),003h		;8646   ; a la izquierda
	ld (ix+001h),018h		;864a   ; arriba
	ld (ix+005h),001h		;864e   ; un tiro por punto de energia
	ld (ix+006h),001h		;8652   ; hacia la derecha
	ld (ix+00ch),000h		;8656   ; las veces que quedan
	ld a,(082fah)		;865a   ; segun el nivel
	ld (ix+007h),a		;865d   ; las vueltas hasta la bomba
	ld a,(07b73h)		;8660   ; la energia del MegaPhoenix: 16 al empezar
	and a			;8663
	ret nz			;8664   ; sin energia: solo queda salir
	ld (ix+003h),a		;8665   ; 0 nada, 1 esta, 2 le acaban de dar
	ld (05acah),a		;8668   ; guarda lo que queda por destruir; 0, oleada acabada
	ret			;866b
pon_nave:		; Coloca la nave nodriza con el casco entero
	ld ix,0829eh		;866c   ; la x de la nave nodriza
	ld hl,082e1h		;8670
	ld (ix+008h),l		;8673   ; su lista de dibujos
	ld (ix+009h),h		;8676   ; y byte alto
	ld (ix+000h),009h		;8679   ; su x
	ld (ix+001h),038h		;867d   ; a 56 de alto
	ld (ix+002h),0ffh		;8681   ; antes del primer dibujo
	ld (ix+003h),001h		;8685   ; 0 nada, 1 esta, 2 le acaban de dar
	ld hl,09ab8h		;8689   ; el casco
	ld b,02ah		;868c   ; los 42 bytes, enteros
	ld a,0ffh		;868e
pon_nave_1:
	ld (hl),a			;8690
	inc hl			;8691
	djnz pon_nave_1		;8692
	ret			;8694

; ----------------------------------------------------------------------
; Nadie llama a esta rutina: pone la nave del jugador como 0x5A50, pero sin el escudo.
; ----------------------------------------------------------------------
pon_nave_vieja:		; Pone la nave del jugador. Nadie la llama
	ld ix,07bach		;8695   ; la nave del jugador
	ld (ix+000h),01ah		;8699   ; su x
	ld (ix+001h),0aah		;869d   ; su altura
	ld (ix+002h),000h		;86a1   ; la inclinacion: 0 a 7
	ld (ix+003h),001h		;86a5   ; el estado: 0 nada, 1 viva, 2 estalla, 3 con escudo
	ld (ix+004h),000h		;86a9   ; que nave es: 0 a 3
	ret			;86ad

; ----------------------------------------------------------------------
; ===== LOS CHOQUES =====
; ----------------------------------------------------------------------
tiros_contra_pajaros:		; Los tiros contra los pajaros
	ld ix,07c6bh		;86ae
	ld b,003h		;86b2   ; tres tiros
tiros_contra_pajaros_1:
	ld c,00ch		;86b4
	ld iy,07d5ch		;86b6   ; los pajaros
	ld a,(ix+004h)		;86ba   ; no hay tiro
	and a			;86bd   ; doce pajaros
	jr z,tiros_contra_pajaros_4		;86be
	ld c,00ch		;86c0
	ld h,002h		;86c2   ; la caja del pajaro
	ld l,00fh		;86c4
	ld e,00fh		;86c6   ; y la del tiro
	ld d,000h		;86c8
	ld a,(ix+003h)		;86ca   ; 1: ancho
	and a			;86cd
	jr z,tiros_contra_pajaros_2		;86ce
	ld d,001h		;86d0   ; el ancho
tiros_contra_pajaros_2:
	ld a,(iy+003h)		;86d2   ; no hay pajaro
	and a			;86d5
	jr z,tiros_contra_pajaros_3		;86d6
	call choca		;86d8   ; le da
	jr nc,tiro_da_pajaro		;86db
tiros_contra_pajaros_3:
	push de			;86dd   ; el pajaro siguiente
	ld de,0000fh		;86de
	add iy,de		;86e1
	pop de			;86e3
	dec c			;86e4
	jr nz,tiros_contra_pajaros_2		;86e5
tiros_contra_pajaros_4:
	ld de,00005h		;86e7   ; el tiro siguiente
	add ix,de		;86ea
	dec b			;86ec
	jr nz,tiros_contra_pajaros_1		;86ed
	ret			;86ef
tiro_da_pajaro:
	ld (ix+004h),000h		;86f0   ; el tiro desaparece
	ld a,(iy+003h)		;86f4   ; el estado: 0 nada, 1 bandada, 2 ataca, 3 sube, 4 vuelve, 5 pasea
	cp 003h		;86f7   ; subiendo?
	ld a,019h		;86f9   ; 250 puntos
	jr z,tiro_da_pajaro_1		;86fb
	ld a,00ah		;86fd   ; 100 puntos
tiro_da_pajaro_1:
	call suma_puntos		;86ff   ; suma A a los puntos, y da una vida al llegar al tope
quita_pajaro:		; Un pajaro menos, con su explosion
	ld a,(iy+003h)		;8702   ; atacando?
	cp 002h		;8705
	jr c,quita_pajaro_1		;8707
	ld a,(07d59h)		;8709   ; uno menos
	dec a			;870c
	ld (07d59h),a		;870d   ; guarda los pajaros que han salido a atacar
quita_pajaro_1:
	xor a			;8710   ; destruido
	ld (iy+003h),a		;8711   ; el estado: 0 nada, 1 bandada, 2 ataca, 3 sube, 4 vuelve, 5 pasea
	ld a,(07d5bh)		;8714   ; los pajaros que quedan
	dec a			;8717   ; uno menos
	ld (07d5bh),a		;8718   ; guarda los pajaros que quedan
	call explosion		;871b   ; una explosion donde diga IY
	ret			;871e
caja_nave:		; La caja de la nave A: esquina en DE, tamano en HL
	ld hl,07cc7h		;871f   ; cuatro bytes por nave
	add a,a			;8722
	add a,a			;8723
	ld e,a			;8724
	ld d,000h		;8725
	add hl,de			;8727
	ld d,(hl)			;8728
	ld a,(ix+000h)		;8729   ; la esquina
	add a,d			;872c
	ld d,a			;872d
	inc hl			;872e
	ld e,(hl)			;872f
	ld a,(ix+001h)		;8730   ; su altura
	add a,e			;8733
	ld e,a			;8734
	inc hl			;8735
	ld a,(hl)			;8736   ; el tamano
	inc hl			;8737
	ld l,(hl)			;8738
	ld h,a			;8739
	ret			;873a
nave_contra_pajaros:		; La nave contra los pajaros
	ld ix,07bach		;873b   ; la x de la nave
	ld a,(ix+003h)		;873f   ; el estado: 0 nada, 1 viva, 2 estalla, 3 con escudo
	and a			;8742
	ret z			;8743   ; no hay nave
	cp 002h		;8744   ; estalla
	ret z			;8746
	ld iy,07d5ch		;8747
	ld b,00ch		;874b
	ld a,(ix+004h)		;874d   ; que nave es: 0 a 3
	call caja_nave		;8750   ; su caja
nave_contra_pajaros_1:
	ld a,(iy+003h)		;8753   ; en la bandada no molesta
	cp 002h		;8756
	jr c,nave_contra_pajaros_2		;8758
	call choca_pajaro		;875a   ; la nave y un pajaro
	ld a,001h		;875d
	jr nc,nave_tocada		;875f   ; no lo toca
nave_contra_pajaros_2:
	push de			;8761   ; el siguiente
	ld de,0000fh		;8762
	add iy,de		;8765
	pop de			;8767
	djnz nave_contra_pajaros_1		;8768
nave_contra_huevos:		; La nave contra los huevos
	ld ix,07bach		;876a   ; la x de la nave
	ld a,(ix+003h)		;876e   ; el estado: 0 nada, 1 viva, 2 estalla, 3 con escudo
	and a			;8771
	ret z			;8772   ; no hay nave
	cp 002h		;8773   ; estalla
	ret z			;8775
	call caja_nave		;8776   ; su caja
	ld iy,07e34h		;8779   ; cinco huevos
	ld b,005h		;877d
nave_contra_huevos_1:
	ld a,(iy+003h)		;877f   ; 1: esta
	and a			;8782
	jr z,nave_contra_huevos_2		;8783
	call choca_huevo		;8785   ; la nave y un huevo
	ld a,000h		;8788
	jr c,nave_contra_huevos_2		;878a   ; no lo toca
	call nave_tocada		;878c   ; la nave ha chocado
	ret			;878f
nave_contra_huevos_2:
	push de			;8790   ; el siguiente
	ld de,00004h		;8791
	add iy,de		;8794
	pop de			;8796
	djnz nave_contra_huevos_1		;8797
	ret			;8799
nave_tocada:		; La nave ha chocado. A = 0, con un huevo; con el escudo no le pasa nada
	and a			;879a   ; que ha tocado
	jr nz,nave_toca_pajaro		;879b   ; un pajaro
	ld a,(ix+003h)		;879d   ; con el escudo no pasa nada
	cp 003h		;87a0
	ret z			;87a2
	ld (ix+003h),002h		;87a3   ; el estado: 0 nada, 1 viva, 2 estalla, 3 con escudo
	ld (iy+003h),000h		;87a7   ; estalla
	xor a			;87ab   ; el huevo desaparece
	ld (07c8dh),a		;87ac   ; la explosion, desde el primer dibujo
	ld a,018h		;87af
	call pide_efecto		;87b1   ; el efecto 0x18
	ret			;87b4
nave_toca_pajaro:		; Con el escudo, el que cae es el pajaro
	ld a,(ix+003h)		;87b5   ; con el escudo?
	cp 003h		;87b8
	jr nz,nave_toca_pajaro_1		;87ba
	call quita_pajaro		;87bc   ; un pajaro menos, con su explosion
	ld a,00ah		;87bf   ; 100 puntos
	call suma_puntos		;87c1   ; suma A a los puntos, y da una vida al llegar al tope
	ret			;87c4
nave_toca_pajaro_1:
	ld (ix+003h),002h		;87c5   ; estalla
	xor a			;87c9
	ld (07c8dh),a		;87ca   ; guarda el dibujo de la explosion de la nave
	call quita_pajaro		;87cd   ; un pajaro menos, con su explosion
	ret			;87d0
nave_contra_bomba:		; La nave contra la bomba del MegaPhoenix
	ld a,006h		;87d1   ; el ancho de la bomba
	ld (070ffh),a		;87d3   ; a la instruccion de 0x70FE
	ld ix,07bach		;87d6   ; la x de la nave
	ld a,(ix+003h)		;87da   ; el estado: 0 nada, 1 viva, 2 estalla, 3 con escudo
	and a			;87dd
	ret z			;87de   ; no hay nave
	cp 002h		;87df   ; estalla
	ret z			;87e1
	call caja_nave		;87e2   ; su caja
	ld iy,082f7h		;87e5   ; la bomba
	ld a,(iy+002h)		;87e9   ; su estado
	and a			;87ec
	ret z			;87ed   ; no hay
	cp 001h		;87ee
	jr z,nave_contra_bomba_2		;87f0
	inc a			;87f2   ; cae
	cp 006h		;87f3   ; estallando: mas ancha cada vez
	jr c,nave_contra_bomba_1		;87f5
	xor a			;87f7
nave_contra_bomba_1:
	ld (iy+002h),a		;87f8   ; el dibujo
	add a,a			;87fb
	add a,a			;87fc
	ld (070ffh),a		;87fd
	dec (iy+000h)		;8800   ; a la instruccion de 0x70FE
	dec (iy+000h)		;8803   ; dos a la izquierda
nave_contra_bomba_2:
	call choca_bomba		;8806   ; la nave y la bomba del MegaPhoenix
	ret c			;8809   ; no la toca
	ld a,(ix+003h)		;880a   ; el estado: 0 nada, 1 viva, 2 estalla, 3 con escudo
	cp 003h		;880d
	jr nz,nave_contra_bomba_3		;880f   ; con el escudo, la destruye
	ld a,(082f9h)		;8811   ; su bomba: 0 no hay, 1 cayendo, 2 a 5 estallando
	cp 001h		;8814
	ret nz			;8816
	jp destruye_bomba		;8817   ; la bomba, por 250 puntos
nave_contra_bomba_3:
	ld (ix+003h),002h		;881a   ; estalla
	ld (iy+003h),000h		;881e
	xor a			;8822
	ld (07c8dh),a		;8823   ; guarda el dibujo de la explosion de la nave
	ld a,018h		;8826
	call pide_efecto		;8828   ; pide el efecto A
	ld a,(082f9h)		;882b   ; si estaba entera, se rompe
	cp 001h		;882e
	jr nz,nave_contra_bomba_4		;8830
	call rompe_bomba		;8832   ; la bomba se parte en dos trozos
nave_contra_bomba_4:
	xor a			;8835
	ld (082f9h),a		;8836   ; guarda su bomba: 0 no hay, 1 cayendo, 2 a 5 estallando
	ret			;8839
tiros_contra_aguilas:		; Los tiros contra las aguilas
	ld ix,07c6bh		;883a
	ld b,003h		;883e   ; tres tiros
tiros_contra_aguilas_1:
	ld c,005h		;8840   ; cinco aguilas
	ld iy,07fa0h		;8842
	ld a,(ix+004h)		;8846   ; 1: esta
	and a			;8849
	jr z,tiros_contra_aguilas_5		;884a
	ld e,00fh		;884c   ; no hay tiro
	ld d,000h		;884e
	ld a,(ix+003h)		;8850   ; 1: ancho
	and a			;8853
	jr z,tiros_contra_aguilas_2		;8854
	ld d,001h		;8856
tiros_contra_aguilas_2:
	ld a,(iy+003h)		;8858   ; no hay aguila
	and a			;885b
	jr z,tiros_contra_aguilas_4		;885c
	ld a,(ix+004h)		;885e   ; 1: esta
	and a			;8861   ; el tiro ya no esta: al siguiente
	jr nz,tiros_contra_aguilas_3		;8862
	ld c,001h		;8864
	jr tiros_contra_aguilas_4		;8866
tiros_contra_aguilas_3:
	call tiro_contra_aguila		;8868   ; le da?
	ld a,(08034h)		;886b   ; la x de verdad, mientras se prueba el choque
	ld (iy+000h),a		;886e   ; su x
tiros_contra_aguilas_4:
	push de			;8871   ; el aguila siguiente
	ld de,00013h		;8872
	add iy,de		;8875
	pop de			;8877
	dec c			;8878
	jr nz,tiros_contra_aguilas_2		;8879
tiros_contra_aguilas_5:
	ld de,00005h		;887b   ; el tiro siguiente
	add ix,de		;887e
	dec b			;8880
	jr nz,tiros_contra_aguilas_1		;8881
	ret			;8883
tiros_contra_megaphoenix:		; Los tiros contra el MegaPhoenix y su bomba
	ld ix,07c6bh		;8884
	ld b,003h		;8888   ; tres tiros
	ld hl,(082e4h)		;888a   ; su x
	ld (08034h),hl		;888d   ; guarda la x de verdad, mientras se prueba el choque
	ld a,l			;8890
	add a,007h		;8891
	ld l,a			;8893   ; siete a la derecha
	ld a,h			;8894
	add a,015h		;8895
	ld h,a			;8897
	ld (082e4h),hl		;8898   ; 21 mas abajo
	ld a,(082f7h)		;889b   ; y la bomba, uno a la derecha
	ld (0860eh),a		;889e   ; guarda sitio de paso
	inc a			;88a1
	ld (082f7h),a		;88a2   ; guarda la x de su bomba
tiros_contra_megaphoenix_1:
	ld iy,082e4h		;88a5   ; la x del MegaPhoenix
	ld a,(ix+004h)		;88a9   ; 1: esta
	and a			;88ac
	jr z,tiros_contra_megaphoenix_3		;88ad
	ld h,003h		;88af
	ld l,007h		;88b1
	ld e,00fh		;88b3   ; la caja del tiro
	ld d,001h		;88b5
	ld a,(ix+003h)		;88b7   ; 1: ancho
	and a			;88ba
	jr z,tiros_contra_megaphoenix_2		;88bb
	ld d,002h		;88bd
tiros_contra_megaphoenix_2:
	ld a,(iy+003h)		;88bf   ; 0 nada, 1 esta, 2 le acaban de dar
	and a			;88c2
	jr z,tiros_contra_megaphoenix_3		;88c3
	call choca		;88c5   ; dos fichas
	jr nc,da_megaphoenix		;88c8   ; le da al MegaPhoenix
	ld iy,082f7h		;88ca   ; la bomba
	ld h,004h		;88ce
	ld l,00ah		;88d0   ; cayendo?
	ld a,(iy+002h)		;88d2   ; el estado de la bomba
	cp 001h		;88d5
	jr nz,tiros_contra_megaphoenix_3		;88d7
	call choca		;88d9   ; dos fichas
	jr nc,da_bomba		;88dc   ; le da
tiros_contra_megaphoenix_3:
	ld de,00005h		;88de   ; el tiro siguiente
	add ix,de		;88e1
	dec b			;88e3
	jr nz,tiros_contra_megaphoenix_1		;88e4
	ld hl,(08034h)		;88e6   ; cada cosa en su sitio
	ld (082e4h),hl		;88e9   ; guarda la x del MegaPhoenix
	ld a,(0860eh)		;88ec   ; sitio de paso
	ld (082f7h),a		;88ef   ; guarda la x de su bomba
	ret			;88f2
da_megaphoenix:		; Le quita un punto de energia
	ld a,(iy+003h)		;88f3   ; aun esta de color?
	cp 002h		;88f6
	jr z,da_megaphoenix_1		;88f8
	ld (iy+004h),003h		;88fa   ; tres vueltas
	ld (iy+003h),002h		;88fe   ; 0 nada, 1 esta, 2 le acaban de dar
	dec (iy+005h)		;8902   ; un tiro menos
	jr nz,da_megaphoenix_1		;8905
	ld a,001h		;8907
	ld (iy+005h),a		;8909   ; los tiros que faltan para quitarle un punto
	ld a,005h		;890c   ; 50 puntos
	call suma_puntos		;890e   ; suma A a los puntos, y da una vida al llegar al tope
	ld a,015h		;8911   ; el efecto 0x15
	call pide_efecto		;8913   ; pide el efecto A
	ld a,(07b73h)		;8916   ; un punto menos de energia
	sub 001h		;8919
	ld (07b73h),a		;891b   ; guarda la energia del MegaPhoenix: 16 al empezar
	jr nz,da_megaphoenix_1		;891e   ; 2000 puntos
	ld a,0c8h		;8920
	call suma_puntos		;8922   ; suma A a los puntos, y da una vida al llegar al tope
	call revienta_megaphoenix		;8925   ; revienta
da_megaphoenix_1:
	ld (ix+004h),000h		;8928   ; el tiro desaparece
	jr tiros_contra_megaphoenix_3		;892c
da_bomba:
	xor a			;892e   ; el tiro desaparece
	ld (ix+004h),a		;892f   ; 1: esta
	push bc			;8932
	call destruye_bomba		;8933   ; la bomba, por 250 puntos
	xor a			;8936
	ld (082f9h),a		;8937   ; guarda su bomba: 0 no hay, 1 cayendo, 2 a 5 estallando
	pop bc			;893a
	jr tiros_contra_megaphoenix_3		;893b
nave_contra_aguilas:		; La nave contra las aguilas
	ld ix,07bach		;893d   ; la x de la nave
	ld a,(ix+003h)		;8941   ; el estado: 0 nada, 1 viva, 2 estalla, 3 con escudo
	and a			;8944
	ret z			;8945   ; no hay nave
	cp 002h		;8946   ; estalla
	ret z			;8948
	ld iy,07fa0h		;8949
	ld b,005h		;894d   ; cinco
	ld a,(ix+004h)		;894f   ; la caja de la nave
	ld hl,07cc7h		;8952
	add a,a			;8955
	add a,a			;8956
	ld e,a			;8957
	ld d,000h		;8958
	add hl,de			;895a
	ld d,(hl)			;895b
	ld a,(ix+000h)		;895c   ; su x
	add a,d			;895f
	ld d,a			;8960
	inc hl			;8961
	ld e,(hl)			;8962
	ld a,(ix+001h)		;8963   ; su altura
	add a,e			;8966
	ld e,a			;8967
	inc hl			;8968
	ld a,(hl)			;8969
	inc hl			;896a
	ld l,(hl)			;896b
	ld h,a			;896c
nave_contra_aguilas_1:
	push hl			;896d
	push de			;896e
	ld a,(iy+003h)		;896f   ; el estado: 1 huevo, 2 vuela, 3 en picado, 4 se abre, 5 se cierra, 7 huevo del principio
	and a			;8972   ; hay aguila?
	jr nz,nave_contra_aguilas_2		;8973
	pop de			;8975
	pop hl			;8976
	jr nave_contra_aguilas_3		;8977
nave_contra_aguilas_2:
	add a,a			;8979   ; su caja, segun el estado
	add a,a			;897a
	ld e,a			;897b
	ld d,000h		;897c
	ld hl,08012h		;897e
	add hl,de			;8981
	ld a,(iy+000h)		;8982   ; su x
	ld (0860eh),a		;8985   ; guarda sitio de paso
	add a,(hl)			;8988
	ld (iy+000h),a		;8989   ; su x
	ld a,(iy+001h)		;898c   ; y la altura
	ld (0860fh),a		;898f   ; guarda sitio de paso
	add a,(hl)			;8992
	inc hl			;8993
	ld (iy+001h),a		;8994   ; su altura
	inc hl			;8997
	ld a,(hl)			;8998   ; el ancho, a la instruccion de 0x70B0
	ld (070b1h),a		;8999
	inc hl			;899c
	ld a,(hl)			;899d   ; el alto, a la de 0x70BD
	ld (070beh),a		;899e
	pop de			;89a1
	pop hl			;89a2
	call choca_aguila		;89a3   ; se tocan?
	ld a,(0860eh)		;89a6   ; sitio de paso
	ld (iy+000h),a		;89a9   ; su x
	ld a,(0860fh)		;89ac   ; sitio de paso
	ld (iy+001h),a		;89af   ; si
	jr nc,nave_toca_aguila		;89b2
nave_contra_aguilas_3:
	push de			;89b4   ; la siguiente
	ld de,00013h		;89b5
	add iy,de		;89b8
	pop de			;89ba
	djnz nave_contra_aguilas_1		;89bb
	ret			;89bd
nave_cae:
	ld (ix+003h),002h		;89be   ; estalla
	xor a			;89c2
	ld (07c8dh),a		;89c3   ; guarda el dibujo de la explosion de la nave
	ld a,018h		;89c6
	call pide_efecto		;89c8   ; pide el efecto A
	ret			;89cb
nave_toca_aguila:
	ld a,(ix+003h)		;89cc   ; con el escudo?
	cp 003h		;89cf
	jr nz,nave_cae		;89d1
	call aguila_contra_escudo		;89d3   ; cae el aguila
	ret			;89d6
tiros_contra_nave:		; Los tiros contra la nave nodriza
	ld ix,07c6bh		;89d7
	ld b,003h		;89db   ; tres tiros
tiros_contra_nave_1:
	push bc			;89dd
	ld c,00ch		;89de
	ld a,(ix+004h)		;89e0   ; no hay tiro
	and a			;89e3
	jp z,casco_quita_3		;89e4
	ld a,(ix+000h)		;89e7   ; por la izquierda del casco
	cp 00ah		;89ea
	jp c,casco_quita_3		;89ec
	cp 036h		;89ef   ; por la derecha
	jp nc,casco_quita_3		;89f1
	ld a,(0829fh)		;89f4   ; la altura de abajo del casco
	add a,018h		;89f7
	cp (ix+001h)		;89f9   ; su altura
	jr c,casco_quita_3		;89fc   ; aun no ha llegado
	ld a,(ix+000h)		;89fe   ; su x
	sub 01ah		;8a01   ; desde el primer trozo
	jr c,casco_quita_2		;8a03
	ld c,a			;8a05
	cp 00ch		;8a06   ; doce trozos
	jr nc,casco_quita_2		;8a08
casco_busca:		; Busca el primer trozo de casco de esa columna, de abajo arriba
	ld hl,09adch		;8a0a   ; la ultima fila del casco
	ld d,000h		;8a0d
	ld e,c			;8a0f   ; cada byte, dos trozos
	ld a,0f0h		;8a10   ; el de la izquierda
	srl e		;8a12
	jr nc,casco_busca_1		;8a14
	ld a,00fh		;8a16   ; el de la derecha
casco_busca_1:
	ld (casco_mira+1),a		;8a18   ; a la instruccion de 0x8A21
	add hl,de			;8a1b
	ld de,0fffah		;8a1c   ; la fila de encima
	ld b,007h		;8a1f   ; siete filas
casco_mira:
	ld a,000h		;8a21   ; hay casco?
	and (hl)			;8a23
	jr nz,casco_quita		;8a24
	add hl,de			;8a26
	djnz casco_mira		;8a27
	ld a,(ix+000h)		;8a29   ; la columna esta limpia
	cp 01dh		;8a2c   ; por el centro?
	jr c,casco_quita_1		;8a2e
	cp 023h		;8a30
	jr nc,casco_quita_1		;8a32
	xor a			;8a34
	ld (05acah),a		;8a35   ; le ha dado al piloto: se acaba la nave
	ld iy,07d5ch		;8a38
	ld de,0000fh		;8a3c
	ld b,005h		;8a3f   ; cinco pajaros
casco_mira_1:
	ld (iy+003h),000h		;8a41   ; desaparecen
	add iy,de		;8a45
	djnz casco_mira_1		;8a47
	xor a			;8a49
	ld (07d5bh),a		;8a4a   ; guarda los pajaros que quedan
	ld iy,07e34h		;8a4d
	ld de,00004h		;8a51   ; y los huevos
	ld b,006h		;8a54
casco_mira_2:
	ld (iy+003h),000h		;8a56   ; 1: esta
	add iy,de		;8a5a
	djnz casco_mira_2		;8a5c
	jr casco_quita_1		;8a5e
casco_quita:
	and (hl)			;8a60   ; quita ese trozo
	xor (hl)			;8a61
	ld (hl),a			;8a62
	ld a,00ah		;8a63
	call suma_puntos		;8a65   ; 100 puntos
casco_quita_1:
	ld a,(ix+003h)		;8a68   ; el tiro ancho rompe dos
	and a			;8a6b
	jr z,casco_quita_2		;8a6c
	ld (ix+003h),000h		;8a6e   ; el segundo, y ya no es ancho
	inc c			;8a72
	ld a,c			;8a73
	cp 00ch		;8a74
	jr c,casco_busca		;8a76   ; busca el primer trozo de casco de esa columna, de abajo arriba
casco_quita_2:
	ld (ix+004h),000h		;8a78   ; el tiro desaparece
casco_quita_3:
	ld de,00005h		;8a7c
	add ix,de		;8a7f
	pop bc			;8a81
	dec b			;8a82
	jp nz,tiros_contra_nave_1		;8a83
	ret			;8a86

; ----------------------------------------------------------------------
; DATOS var_musica: Si suena, interrupciones de la fila, cuantas dura, fila,
;   musica, la que sigue y si hay que empezarla
;   0x8a87..0x8a8f  (8 bytes)

; ----------------------------------------------------------------------
; ===== EL SONIDO =====
; Una sola musica, a tres voces, y 32 efectos. Los efectos de tono van al canal C y los de ruido al B, encima de la musica.
; ----------------------------------------------------------------------
DATA_var_musica:
	defb 000h,007h,008h,0ffh,0ffh,000h,000h,000h	; 8a87  ........

; ----------------------------------------------------------------------
; DATOS musicas: Donde esta cada musica: hay una
;   0x8a8f..0x8a91  (2 bytes)
DATA_musicas:
	defw 08a91h	; 8a8f  -> DATA_musica_cabecera

; ----------------------------------------------------------------------
; DATOS musica_cabecera: Las distancias a la lista de instrumentos y a otras
;   dos que no se usan
;   0x8a91..0x8a97  (6 bytes)
DATA_musica_cabecera:
	defw 00084h,000b7h,000f9h	; 8a91

; ----------------------------------------------------------------------
; DATOS musica_patrones: Los patrones que suenan: 44 grupos de tres, uno por
;   canal
;   0x8a97..0x8b1b  (132 bytes)
DATA_musica_patrones:
	defb 000h,001h,002h	; 8a97
	defb 004h,005h,002h	; 8a9a
	defb 006h,007h,002h	; 8a9d
	defb 004h,005h,002h	; 8aa0
	defb 006h,007h,002h	; 8aa3
	defb 004h,005h,002h	; 8aa6
	defb 006h,007h,002h	; 8aa9
	defb 00bh,00ch,00dh	; 8aac
	defb 010h,011h,002h	; 8aaf
	defb 013h,014h,015h	; 8ab2
	defb 018h,019h,002h	; 8ab5
	defb 013h,014h,01bh	; 8ab8
	defb 018h,019h,002h	; 8abb
	defb 013h,014h,01bh	; 8abe
	defb 020h,019h,002h	; 8ac1
	defb 023h,024h,025h	; 8ac4
	defb 027h,019h,002h	; 8ac7
	defb 02ah,02bh,01bh	; 8aca
	defb 02dh,019h,002h	; 8acd
	defb 02ah,02bh,030h	; 8ad0
	defb 02dh,019h,002h	; 8ad3
	defb 02ah,02bh,033h	; 8ad6
	defb 020h,019h,002h	; 8ad9
	defb 023h,024h,037h	; 8adc
	defb 038h,039h,03ah	; 8adf
	defb 03bh,03ch,03dh	; 8ae2
	defb 040h,041h,042h	; 8ae5
	defb 044h,045h,046h	; 8ae8
	defb 048h,049h,04ah	; 8aeb
	defb 04dh,045h,046h	; 8aee
	defb 04fh,050h,051h	; 8af1
	defb 053h,054h,055h	; 8af4
	defb 057h,049h,04ah	; 8af7
	defb 05ah,045h,05bh	; 8afa
	defb 05dh,049h,04ah	; 8afd
	defb 044h,045h,05bh	; 8b00
	defb 048h,049h,04ah	; 8b03
	defb 04dh,045h,046h	; 8b06
	defb 04fh,050h,051h	; 8b09
	defb 064h,054h,055h	; 8b0c
	defb 057h,049h,04ah	; 8b0f
	defb 05ah,045h,046h	; 8b12
	defb 069h,06ah,03ah	; 8b15
	defb 06bh,06ch,03dh	; 8b18

; ----------------------------------------------------------------------
; DATOS musica_instrumentos: Los patrones de donde salen los instrumentos
;   0x8b1b..0x8b4c  (49 bytes)
DATA_musica_instrumentos:
	defb 003h,008h,008h,009h,00ah,00eh,00fh,012h	; 8b1b  ........
	defb 016h,017h,01ah,01ch,01dh,01eh,01fh,021h	; 8b23  .......!
	defb 022h,026h,028h,029h,02ch,02eh,02fh,031h	; 8b2b  "&(),./1
	defb 032h,034h,035h,036h,03eh,03fh,043h,047h	; 8b33  2456>?CG
	defb 04bh,04ch,04eh,052h,056h,058h,059h,05ch	; 8b3b  KLNRVXY\
	defb 05eh,05fh,060h,061h,062h,063h,065h,066h	; 8b43  ^_`abcef
	defb 067h	; 8b4b

; ----------------------------------------------------------------------
; DATOS efectos: Donde esta cada uno de los 32 efectos
;   0x8b4c..0x8b8c  (64 bytes)
DATA_efectos:
	defw 06d68h,08b8ch,08ba9h,08bbah,08bcbh,08be8h,08c05h,08c26h	; 8b4c
	defw 08c3bh,08c50h,08c65h,08c72h,08c81h,08c90h,08c9fh,08cc0h	; 8b5c
	defw 08cddh,08d02h,08d2bh,08d5eh,08ddbh,08e0eh,08e2dh,08e4eh	; 8b6c
	defw 08e69h,08e8eh,08ed1h,08efah,08f1fh,08f34h,08fb1h,08fd2h	; 8b7c

; ----------------------------------------------------------------------
; DATOS efectos_datos: Los efectos: cuantos pasos (con el bit 7, de tono) y
;   una palabra por paso
;   0x8b8c..0x9009  (1149 bytes)
DATA_efectos_datos:
	defb 00eh,09fh,069h,09dh,069h,09bh,069h,09ah,068h,096h,067h,098h,067h,09bh,066h,09fh	; 8b8c  ..i.i.i.h.g.g.f.
	defb 066h,09bh,065h,099h,065h,096h,064h,092h,065h,08ah,063h,082h,063h,008h,0e0h,0feh	; 8b9c  f.e.e.d.e.c.c...
	defb 0e0h,0feh,0e0h,0fch,0e0h,0fah,0e0h,0f9h,0e0h,0f9h,0e0h,0f8h,0e0h,0f8h,008h,0e5h	; 8bac  ................
	defb 0feh,0e5h,0feh,0e5h,0fch,0e5h,0fah,0e5h,0f9h,0e5h,0f9h,0e5h,0f8h,0e5h,0f8h,00eh	; 8bbc  ................
	defb 09fh,06fh,09dh,06fh,09bh,06fh,09ah,06eh,096h,06dh,098h,06dh,09bh,06ch,09fh,06ch	; 8bcc  .o.o.o.n.m.m.l.l
	defb 09bh,06bh,099h,06bh,096h,06ah,092h,06ah,08ah,069h,082h,069h,00eh,080h,06fh,080h	; 8bdc  .k.k.j.j.i.i..o.
	defb 06fh,080h,06fh,080h,06fh,080h,06dh,080h,06dh,080h,06bh,080h,06bh,080h,06ah,080h	; 8bec  o.o.o.m.m.k.k.j.
	defb 06ah,080h,069h,080h,069h,080h,068h,080h,067h,090h,01eh,0f0h,01fh,0e0h,020h,0d0h	; 8bfc  j.i.i.h.g..... .
	defb 021h,0c0h,022h,0b0h,023h,0b0h,024h,0a0h,025h,0a0h,026h,090h,027h,090h,028h,080h	; 8c0c  !.".#.$.%.&.'.(.
	defb 029h,080h,02ah,070h,02bh,070h,02ch,060h,02dh,060h,08ah,06bh,0f3h,0beh,0f3h,083h	; 8c1c  ).*p+p,`-`.k....
	defb 0f4h,0e5h,0f4h,061h,0f5h,0bdh,0f5h,053h,0f6h,0dch,0e6h,018h,0d7h,0b0h,0c7h,08ah	; 8c2c  ...a...S........
	defb 000h,0f2h,08bh,0f2h,02dh,0f3h,0c5h,0f3h,011h,0f4h,07fh,0f4h,03fh,0f5h,083h,0e5h	; 8c3c  ....-.......?...
	defb 005h,0d6h,055h,0c6h,08ah,061h,0f1h,0c6h,0f1h,07bh,0f2h,0e7h,0f2h,05fh,0f3h,0afh	; 8c4c  ..U..a...{..._..
	defb 0f3h,081h,0f4h,0dbh,0e4h,03fh,0d5h,0a3h,0c5h,086h,032h,0d0h,08ah,0d0h,033h,0d0h	; 8c5c  .....?....2...3.
	defb 08bh,0d0h,032h,0d0h,08ah,0d0h,007h,090h,0bfh,090h,0bfh,090h,0bfh,090h,0bdh,090h	; 8c6c  ..2.............
	defb 0b9h,090h,0b5h,090h,0b1h,007h,090h,01fh,090h,01fh,090h,01fh,090h,01eh,090h,01ah	; 8c7c  ................
	defb 090h,015h,090h,012h,007h,050h,0dfh,050h,0dfh,050h,0dfh,050h,0deh,050h,0dah,050h	; 8c8c  .....P.P.P.P.P.P
	defb 0d5h,050h,0d2h,090h,03ch,0f0h,03eh,0e0h,040h,0d0h,042h,0c0h,044h,0b0h,046h,0b0h	; 8c9c  .P..<.>.@.B.D.F.
	defb 048h,0a0h,04ah,0a0h,04ch,090h,04eh,090h,050h,080h,052h,080h,054h,070h,056h,070h	; 8cac  H.J.L.N.P.R.TpVp
	defb 058h,060h,05ah,060h,00eh,09fh,06bh,09dh,06bh,09bh,06bh,09ah,06ah,096h,069h,098h	; 8cbc  X`Z`..k.k.k.j.i.
	defb 069h,09bh,068h,09fh,068h,09bh,067h,099h,067h,096h,066h,092h,067h,08ah,065h,082h	; 8ccc  i.h.h.g.g.f.g.e.
	defb 066h,012h,05fh,08ah,05dh,07bh,05bh,06ch,059h,05dh,057h,04eh,055h,03fh,053h,02eh	; 8cdc  f._.]{[lY]WNU?S.
	defb 051h,01eh,04fh,00dh,02dh,0fdh,02bh,0edh,029h,0dch,027h,0cch,025h,0bbh,023h,0abh	; 8cec  Q.O.-.+.).'.%.#.
	defb 021h,09ah,021h,089h,021h,078h,014h,03fh,02fh,03fh,03fh,03fh,04eh,03fh,05eh,03fh	; 8cfc  !.!.!x.?/???N?^?
	defb 06dh,03fh,07ch,03fh,08dh,03fh,09ch,03fh,0abh,03fh,0bch,03fh,0cbh,03fh,0dah,03fh	; 8d0c  m?|?.?.?.?.?.?.?
	defb 0e9h,03fh,0fah,05fh,009h,03fh,0b8h,03fh,0c9h,03fh,0d8h,03fh,0e7h,03fh,0f8h,019h	; 8d1c  .?._.?.?.?.?.?..
	defb 0ffh,0feh,0f9h,0feh,0f3h,0ffh,0fbh,0ffh,0ffh,0ffh,0f9h,0feh,0f1h,0ffh,0e7h,0feh	; 8d2c  ................
	defb 0efh,0fdh,0f8h,0feh,0ffh,0fdh,0ffh,0fch,0f7h,0fbh,0f0h,0fch,0e7h,0fbh,0f2h,0fah	; 8d3c  ................
	defb 0fah,0fbh,0feh,0fah,0feh,0fbh,0feh,0fah,0feh,0fbh,0feh,0fah,0feh,0f9h,0feh,0f8h	; 8d4c  ................
	defb 0feh,0f8h,0beh,01ch,0fch,00eh,0f6h,0b8h,0fbh,0dch,0f5h,054h,0fbh,0aah,0f5h,0f0h	; 8d5c  ...........T....
	defb 0fah,078h,0f5h,08ch,0fah,046h,0f5h,028h,0fah,014h,0f5h,0c4h,0f9h,0e2h,0f4h,060h	; 8d6c  .x...F.(.......`
	defb 0f9h,0b0h,0f4h,0fch,0f8h,07eh,0f4h,098h,0f8h,04ch,0f4h,034h,0f8h,01ah,0f4h,0d0h	; 8d7c  .....~...L.4....
	defb 0f7h,0e8h,0f3h,06ch,0f7h,0b6h,0f3h,008h,0f7h,084h,0f3h,0a4h,0f6h,052h,0f3h,040h	; 8d8c  ...l.........R.@
	defb 0f6h,020h,0f3h,0dch,0f5h,0eeh,0f2h,078h,0f5h,0bch,0f2h,014h,0f5h,08ah,0f2h,0b0h	; 8d9c  . .....x........
	defb 0f4h,058h,0f2h,04ch,0f4h,026h,0f2h,0e8h,0f3h,0f4h,0f1h,084h,0f3h,0c2h,0f1h,020h	; 8dac  .X.L.&......... 
	defb 0f3h,090h,0f1h,0bch,0f2h,05eh,0f1h,058h,0f2h,02ch,0f1h,0f4h,0f1h,0fah,0f0h,090h	; 8dbc  .....^.X.,......
	defb 0f1h,0c8h,0f0h,02ch,0f1h,096h,0f0h,0c8h,0f0h,064h,0f0h,064h,0f0h,032h,0f0h,019h	; 8dcc  ...,.....d.d.2..
	defb 0ffh,0feh,0f9h,0feh,0f3h,0ffh,0fbh,0ffh,0ffh,0ffh,0f9h,0feh,0f1h,0ffh,0e7h,0feh	; 8ddc  ................
	defb 0efh,0fdh,0f8h,0feh,0ffh,0fdh,0ffh,0fch,0f7h,0fbh,0f0h,0fch,0e7h,0fbh,0f2h,0fah	; 8dec  ................
	defb 0fah,0fbh,0feh,0fah,0feh,0fbh,0feh,0fah,0feh,0fbh,0feh,0fah,0feh,0f9h,0feh,0f8h	; 8dfc  ................
	defb 0feh,0f8h,00fh,03ah,02ch,03ah,03bh,03ah,04bh,03ah,05ah,03ah,06ah,03ah,079h,03ah	; 8e0c  ...:,:;:K:Z:j:y:
	defb 08ah,03ah,099h,03ah,0a8h,03ah,0b9h,03ah,0c8h,03ah,0d7h,03ah,0e6h,03ah,0f7h,05ah	; 8e1c  .:.:.:.:.:.:.:.Z
	defb 006h,090h,03ch,0f0h,03eh,0e0h,040h,0d0h,042h,0c0h,044h,0b0h,046h,0b0h,048h,0a0h	; 8e2c  ..<.>.@.B.D.F.H.
	defb 04ah,0a0h,04ch,090h,04eh,090h,050h,080h,052h,080h,054h,070h,056h,070h,058h,060h	; 8e3c  J.L.N.P.R.TpVpX`
	defb 05ah,060h,00dh,059h,039h,057h,02ah,055h,01bh,053h,00bh,031h,0fch,02fh,0ech,02dh	; 8e4c  Z`.Y9W*U.S.1./.-
	defb 0dch,02bh,0cch,029h,0bbh,027h,0abh,025h,09ah,023h,08ah,021h,079h,012h,021h,078h	; 8e5c  .+.).'.%.#.!y.!x
	defb 021h,089h,021h,09ah,023h,0abh,025h,0bch,027h,0cch,029h,0ddh,02bh,0edh,02dh,0fdh	; 8e6c  !.!.#.%.'.).+.-.
	defb 04fh,00eh,051h,01eh,053h,02fh,055h,03eh,057h,04dh,059h,05ch,05bh,06bh,05dh,07ah	; 8e7c  O.Q.S/U>WMY\[k]z
	defb 05fh,089h,021h,0e1h,0ffh,0e1h,0ffh,0e4h,0ffh,0e7h,0ffh,0eah,0feh,0edh,0feh,0f0h	; 8e8c  _.!.............
	defb 0feh,0edh,0feh,0eah,0fdh,0e7h,0fdh,0e4h,0fdh,0e3h,0fch,0e1h,0fch,0e3h,0fbh,0e7h	; 8e9c  ................
	defb 0fbh,0eah,0fah,0edh,0fah,0f0h,0f9h,0edh,0f9h,0eah,0f8h,0e7h,0f8h,0e4h,0f8h,0e1h	; 8eac  ................
	defb 0f8h,0e4h,0f7h,0e7h,0f7h,0eah,0f7h,0edh,0f7h,0f0h,0f6h,0edh,0f6h,0eah,0f6h,0e7h	; 8ebc  ................
	defb 0f6h,0e4h,0f5h,0e1h,0f5h,094h,064h,0b0h,0c8h,0c0h,096h,0d0h,02ch,0f1h,064h,0e0h	; 8ecc  ......d.....,.d.
	defb 0c8h,0d0h,096h,0c0h,02ch,0b1h,064h,0a0h,0c8h,0a0h,096h,090h,02ch,091h,064h,080h	; 8edc  ....,.d.....,.d.
	defb 0c8h,080h,096h,080h,02ch,071h,064h,070h,0c8h,070h,096h,060h,02ch,061h,012h,05fh	; 8eec  ....,qdp.p.`,a._
	defb 08ah,05dh,07bh,05bh,06ch,059h,05dh,057h,04eh,055h,03fh,053h,02eh,051h,01eh,04fh	; 8efc  .]{[lY]WNU?S.Q.O
	defb 00dh,02dh,0fdh,02bh,0edh,029h,0dch,027h,0cch,025h,0bbh,023h,0abh,021h,09ah,021h	; 8f0c  .-.+.).'.%.#.!.!
	defb 089h,021h,078h,08ah,01eh,0e0h,01fh,0d0h,020h,0c0h,021h,0b0h,022h,0a0h,023h,0a0h	; 8f1c  .!x..... .!.".#.
	defb 024h,090h,025h,090h,026h,080h,027h,080h,0beh,078h,0f5h,0bch,0f2h,014h,0f5h,08ah	; 8f2c  $.%.&.'..x......
	defb 0f2h,0b0h,0f4h,058h,0f2h,04ch,0f4h,026h,0f2h,0e8h,0f3h,0f4h,0f1h,084h,0f3h,0c2h	; 8f3c  ...X.L.&........
	defb 0f1h,020h,0f3h,090h,0f1h,0bch,0f2h,05eh,0f1h,058h,0f2h,02ch,0f1h,0f4h,0f1h,0fah	; 8f4c  . .....^.X.,....
	defb 0f0h,090h,0f1h,0c8h,0f0h,02ch,0f1h,096h,0f0h,0c8h,0f0h,064h,0f0h,064h,0f0h,032h	; 8f5c  .....,.....d.d.2
	defb 0f0h,0e8h,0b3h,0f4h,0b1h,084h,0b3h,0c2h,0b1h,020h,0b3h,090h,0b1h,0bch,0b2h,05eh	; 8f6c  ......... .....^
	defb 0b1h,058h,0b2h,02ch,0b1h,0f4h,0b1h,0fah,0b0h,090h,0b1h,0c8h,0b0h,02ch,0b1h,096h	; 8f7c  .X.,.........,..
	defb 0b0h,0c8h,0b0h,064h,0b0h,064h,0b0h,020h,093h,090h,091h,0bch,092h,05eh,091h,058h	; 8f8c  ...d.d. .....^.X
	defb 092h,02ch,091h,0f4h,091h,0fah,080h,090h,081h,0c8h,080h,02ch,081h,096h,070h,0c8h	; 8f9c  .,.........,..p.
	defb 070h,064h,070h,064h,070h,010h,0ffh,0f8h,0fdh,0f9h,0fbh,0fah,0f9h,0fbh,0f7h,0fch	; 8fac  pdpdp...........
	defb 0f5h,0fdh,0f3h,0fch,0f1h,0fch,0efh,0fbh,0edh,0fbh,0ebh,0fbh,0e9h,0fah,0e7h,0fah	; 8fbc  ................
	defb 0e5h,0f9h,0e3h,0f9h,0e1h,0f8h,09bh,0b8h,0dbh,0dch,0d5h,0b8h,0dbh,0dch,0d5h,054h	; 8fcc  ...............T
	defb 0dbh,0aah,0d5h,0f0h,0dah,078h,0d5h,08ch,0cah,046h,0c5h,028h,0cah,014h,0c5h,0c4h	; 8fdc  .....x...F.(....
	defb 0c9h,0e2h,0b4h,060h,0b9h,0b0h,0b4h,0b8h,0bbh,054h,0bbh,0aah,0a5h,0f0h,0aah,078h	; 8fec  ...`.....T.....x
	defb 0a5h,08ch,0aah,046h,095h,028h,09ah,014h,095h,0c4h,089h,0e2h,084h	; 8ffc  ...F.(.......

; ----------------------------------------------------------------------
; DATOS volumenes: Diez instrumentos: el volumen en ocho momentos de la nota
;   0x9009..0x9059  (80 bytes)
DATA_volumenes:
	defb 00fh,00fh,00eh,00dh,00ch,00ch,00bh,00ah	; 9009  ........
	defb 00ch,00bh,00ah,009h,008h,008h,007h,006h	; 9011  ........
	defb 008h,007h,006h,005h,004h,004h,003h,002h	; 9019  ........
	defb 009h,00ah,00ch,00ch,00ch,00ah,00ah,009h	; 9021  ........
	defb 00dh,00ch,00bh,00ah,00ah,009h,008h,007h	; 9029  ........
	defb 00bh,00ch,00eh,00eh,00eh,00ch,00ch,00bh	; 9031  ........
	defb 008h,009h,00bh,00bh,00bh,009h,009h,008h	; 9039  ........
	defb 00fh,00fh,00fh,00eh,00dh,00ch,00bh,00ah	; 9041  ........
	defb 005h,004h,003h,002h,002h,001h,001h,000h	; 9049  ........
	defb 00eh,00eh,00dh,00bh,00bh,009h,007h,007h	; 9051  ........

; ----------------------------------------------------------------------
; DATOS arpegios: Diez maneras de mover la nota, ocho pasos cada una
;   0x9059..0x90a9  (80 bytes)
DATA_arpegios:
	defb 000h,000h,000h,000h,000h,00fh,000h,000h	; 9059  ........
	defb 00ch,002h,004h,008h,010h,020h,000h,000h	; 9061  ..... ..
	defb 0f8h,000h,000h,008h,000h,0f8h,008h,000h	; 9069  ........
	defb 000h,008h,010h,020h,020h,010h,008h,000h	; 9071  ...  ...
	defb 018h,0feh,0fch,0f8h,000h,0f8h,0fch,0feh	; 9079  ........
	defb 018h,0f4h,0f4h,00ch,00ch,0f4h,0f4h,00ch	; 9081  ........
	defb 00ch,0f4h,0f4h,00ch,0f4h,00ch,00ch,0f4h	; 9089  ........
	defb 000h,00ch,00ch,00ch,000h,000h,00ch,0f4h	; 9091  ........
	defb 00ch,001h,001h,0ffh,0ffh,0ffh,001h,000h	; 9099  ........
	defb 030h,0f4h,0f4h,000h,000h,001h,0ffh,0ffh	; 90a1  0.......

; ----------------------------------------------------------------------
; DATOS patrones: Los 110 patrones, de seis bytes: ocho filas de seis bits
;   0x90a9..0x933d  (660 bytes)
DATA_patrones:
	defb 0ffh,0fdh,050h,0fdh,024h,03fh	; 90a9
	defb 0d8h,004h,010h,001h,004h,000h	; 90af
	defb 0bfh,0fah,0efh,0feh,0fah,0ffh	; 90b5
	defb 0b6h,043h,054h,08ah,020h,000h	; 90bb
	defb 045h,00fh,0dfh,043h,0f7h,002h	; 90c1
	defb 041h,000h,010h,040h,000h,010h	; 90c7
	defb 043h,0f4h,010h,0fdh,024h,03fh	; 90cd
	defb 040h,004h,010h,001h,004h,000h	; 90d3
	defb 000h,000h,000h,000h,000h,000h	; 90d9
	defb 000h,000h,000h,0ceh,04bh,039h	; 90df
	defb 076h,04dh,093h,0ceh,075h,048h	; 90e5
	defb 045h,004h,09dh,041h,036h,042h	; 90eb
	defb 0bfh,06ah,0c3h,008h,0bah,0ebh	; 90f1
	defb 04bh,00ch,02fh,0dah,0fch,042h	; 90f7
	defb 08dh,093h,064h,0d5h,03ch,0e7h	; 90fd
	defb 039h,076h,04dh,053h,064h,08ah	; 9103
	defb 064h,0e0h,083h,041h,00fh,0ffh	; 9109
	defb 0ffh,006h,0d5h,001h,0d4h,0c0h	; 910f
	defb 08dh,053h,064h,0d5h,036h,043h	; 9115
	defb 0ffh,0ffh,0ffh,0ffh,050h,083h	; 911b
	defb 079h,020h,01dh,04ch,006h,042h	; 9121
	defb 0bfh,01ah,0efh,03eh,0fah,0ffh	; 9127
	defb 052h,0d5h,036h,04eh,09dh,052h	; 912d
	defb 02dh,093h,054h,0d9h,022h,0a3h	; 9133
	defb 008h,0e0h,083h,041h,00fh,0ffh	; 9139
	defb 041h,056h,0d5h,001h,0d4h,0c0h	; 913f
	defb 054h,0d9h,035h,04dh,093h,054h	; 9145
	defb 0bch,01ah,0efh,03eh,0fah,0ffh	; 914b
	defb 0d9h,03ah,075h,048h,0b6h,04dh	; 9151
	defb 053h,064h,08ah,08dh,053h,064h	; 9157
	defb 0d5h,036h,04dh,053h,064h,0e9h	; 915d
	defb 0d5h,022h,0d9h,035h,04dh,092h	; 9163
	defb 008h,0e0h,083h,041h,000h,080h	; 9169
	defb 023h,054h,0d9h,035h,048h,0b6h	; 916f
	defb 04dh,093h,054h,0d9h,035h,02dh	; 9175
	defb 038h,0d3h,08dh,038h,020h,0c2h	; 917b
	defb 079h,004h,09dh,04ch,006h,042h	; 9181
	defb 0bdh,03ah,0efh,076h,0fah,0ffh	; 9187
	defb 053h,050h,08bh,064h,0d5h,036h	; 918d
	defb 040h,0e0h,083h,0dch,004h,010h	; 9193
	defb 04eh,04dh,052h,02dh,090h,035h	; 9199
	defb 048h,036h,04dh,052h,02dh,093h	; 919f
	defb 041h,0e0h,083h,008h,090h,083h	; 91a5
	defb 079h,020h,01dh,041h,036h,042h	; 91ab
	defb 054h,08bh,064h,0d5h,036h,04eh	; 91b1
	defb 008h,0e0h,083h,0dch,004h,010h	; 91b7
	defb 04dh,052h,02dh,090h,035h,048h	; 91bd
	defb 036h,04dh,052h,02dh,093h,054h	; 91c3
	defb 0bch,01ah,0efh,0feh,0fah,0ffh	; 91c9
	defb 08bh,064h,0d5h,036h,04eh,04dh	; 91cf
	defb 052h,02dh,090h,035h,048h,036h	; 91d5
	defb 0bch,00ah,0efh,0feh,0fah,0ffh	; 91db
	defb 04dh,052h,02dh,093h,054h,08bh	; 91e1
	defb 064h,0d5h,036h,040h,0d5h,036h	; 91e7
	defb 04dh,052h,02dh,093h,054h,0d9h	; 91ed
	defb 0bfh,0fah,0efh,03eh,0fah,0ffh	; 91f3
	defb 000h,00fh,0c0h,0fch,003h,0ffh	; 91f9
	defb 078h,00fh,0c0h,0fch,003h,0ffh	; 91ff
	defb 0beh,0ffh,0efh,0ffh,08eh,03fh	; 9205
	defb 03fh,0ffh,0ffh,0fch,020h,0cdh	; 920b
	defb 03fh,0feh,02eh,0fch,0a0h,04fh	; 9211
	defb 0bbh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9217
	defb 035h,048h,04ch,0c1h,086h,07eh	; 921d
	defb 003h,064h,087h,054h,083h,064h	; 9223
	defb 0cdh,004h,000h,02ch,004h,0c2h	; 9229
	defb 04ch,0eah,0c5h,0c1h,0d4h,0c0h	; 922f
	defb 0bfh,0fdh,0afh,04eh,0fah,0ffh	; 9235
	defb 0d5h,036h,048h,0b5h,04dh,092h	; 923b
	defb 00ch,0b3h,047h,030h,0d0h,0cfh	; 9241
	defb 079h,020h,01dh,04fh,04ah,0c5h	; 9247
	defb 0bdh,07ah,0efh,03eh,0fch,07fh	; 924d
	defb 0d4h,038h,021h,091h,036h,048h	; 9253
	defb 004h,024h,010h,041h,004h,000h	; 9259
	defb 008h,0eah,0c5h,0c1h,0d4h,0c0h	; 925f
	defb 0bfh,0f1h,06fh,04eh,0fah,0ffh	; 9265
	defb 05dh,052h,08dh,093h,054h,0d9h	; 926b
	defb 022h,0d5h,036h,048h,02dh,043h	; 9271
	defb 0ffh,0ffh,0ffh,0fdh,0b0h,0c2h	; 9277
	defb 083h,061h,087h,054h,0d9h,027h	; 927d
	defb 01ch,0e3h,08dh,01ch,020h,05fh	; 9283
	defb 014h,0dah,0c5h,051h,037h,040h	; 9289
	defb 0bfh,0f2h,02fh,04ah,0fah,0ffh	; 928f
	defb 087h,054h,076h,042h,02dh,050h	; 9295
	defb 041h,0e3h,08bh,080h,0e3h,092h	; 929b
	defb 055h,0b0h,013h,077h,07ah,0c5h	; 92a1
	defb 0bfh,00ah,0efh,03ah,0fdh,0bfh	; 92a7
	defb 0d9h,02dh,042h,082h,058h,062h	; 92ad
	defb 041h,004h,000h,0ffh,0ffh,0ffh	; 92b3
	defb 0a0h,0d9h,00dh,053h,064h,0d5h	; 92b9
	defb 036h,04dh,053h,064h,0b5h,00ch	; 92bf
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92c5
	defb 0bch,07ah,0efh,03eh,0fch,07fh	; 92cb
	defb 061h,04dh,092h,01dh,053h,064h	; 92d1
	defb 065h,004h,000h,02ch,000h,0c2h	; 92d7
	defb 0d5h,036h,04dh,053h,064h,0b5h	; 92dd
	defb 00dh,086h,044h,0d9h,021h,075h	; 92e3
	defb 04ah,036h,04dh,053h,064h,08bh	; 92e9
	defb 054h,0d9h,020h,0b5h,00eh,00dh	; 92ef
	defb 092h,01dh,053h,064h,09eh,01dh	; 92f5
	defb 051h,0d9h,008h,08dh,053h,064h	; 92fb
	defb 041h,010h,0a1h,03ch,0e3h,092h	; 9301
	defb 0b5h,00ah,009h,061h,08ah,083h	; 9307
	defb 064h,087h,054h,0d9h,035h,04dh	; 930d
	defb 092h,02dh,053h,064h,0b5h,00eh	; 9313
	defb 007h,050h,0d8h,021h,085h,061h	; 9319
	defb 0c0h,004h,010h,041h,003h,0d0h	; 931f
	defb 05ch,004h,010h,041h,003h,0d0h	; 9325
	defb 07dh,00fh,0ffh,0fdh,020h,0cdh	; 932b
	defb 07dh,00eh,02eh,0fdh,0a0h,04fh	; 9331
	defb 085h,061h,085h,061h,085h,040h	; 9337

; ======================================================================
; CODIGO 0x933d..0x9367  (42 bytes)
; ======================================================================


suena:		; Los efectos, la musica y los registros del PSG. Lo llama la interrupcion
	ld hl,09794h		;933d   ; los catorce registros
	ld de,09795h		;9340
	ld bc,0000dh		;9343
	ld (hl),000h		;9346
	ldir		;9348   ; a cero
	ld a,038h		;934a
	ld (0979bh),a		;934c   ; los tres tonos, sin ruido
	call suena_musica		;934f   ; una interrupcion de musica
	call suenan_efectos		;9352   ; la musica
	ld hl,097a1h		;9355   ; los efectos, encima
	ld b,00eh		;9358   ; el registro 13
suena_registros:
	push bc			;935a
	ld a,b			;935b   ; el numero de registro
	dec a			;935c
	ld e,(hl)			;935d   ; su valor
	dec hl			;935e
	call 00093h		;935f   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	di			;9362
	pop bc			;9363
	djnz suena_registros		;9364
	ret			;9366

; ----------------------------------------------------------------------
; DATOS sin_uso_5: Ocho bytes a cero
;   0x9367..0x936f  (8 bytes)
DATA_sin_uso_5:
	defb 0f5h,03eh,0ffh,032h,087h,08ah,0f1h,0c9h	; 9367  .>.2....

; ======================================================================
; CODIGO 0x936f..0x9692  (803 bytes)
; ======================================================================


empieza_musica:		; Empieza la musica C, y despues la B
	push af			;936f
	call rebobina_musica		;9370   ; deja la musica en la primera fila
	ld a,c			;9373
	ld (08a8ch),a		;9374   ; la musica que empieza
	ld a,0ffh		;9377
	ld (08a8eh),a		;9379   ; hay que empezarla
	ld a,b			;937c
	ld (08a8dh),a		;937d   ; la siguiente
	ld a,0ffh		;9380
	ld (08a87h),a		;9382   ; suena
	pop af			;9385
	ret			;9386
calla_musica:		; Para la musica
	xor a			;9387
	ld (08a87h),a		;9388   ; guarda 0xFF: suena la musica
rebobina_musica:		; Deja la musica en la primera fila
	ld a,0ffh		;938b   ; la fila -1
	ld (08a8ah),a		;938d   ; guarda la fila de la musica
	ld (08a8bh),a		;9390
	ld a,(08a89h)		;9393   ; las interrupciones que dura una fila
	dec a			;9396   ; que la primera llegue ya
	ld (08a88h),a		;9397   ; guarda las interrupciones de esta fila
	ret			;939a
suenan_efectos:		; Los ocho efectos que pueden sonar a la vez
	ld ix,097a4h		;939b   ; los que suenan
	ld b,008h		;939f   ; ocho
suenan_efectos_1:
	push bc			;93a1   ; uno
	call un_paso_de_efecto		;93a2   ; el paso siguiente de un efecto
	inc ix		;93a5
	inc ix		;93a7
	pop bc			;93a9
	djnz suenan_efectos_1		;93aa
	ret			;93ac
un_paso_de_efecto:		; El paso siguiente de un efecto; gana el que suena mas fuerte
	ld a,(ix+000h)		;93ad   ; ninguno?
	inc a			;93b0
	ret z			;93b1
	ld e,(ix+001h)		;93b2   ; el paso por el que va
	ld hl,08b4ch		;93b5   ; los efectos
	call tabla_palabras		;93b8   ; la palabra A de la tabla HL
	ld a,(hl)			;93bb   ; cuantos pasos
	ld d,000h		;93bc
	add hl,de			;93be
	add hl,de			;93bf   ; una palabra por paso
	inc hl			;93c0
	ld d,a			;93c1
	and 07fh		;93c2
	inc e			;93c4   ; sin el bit 7
	cp e			;93c5
	jr nz,un_paso_de_efecto_1		;93c6   ; era el ultimo?
	ld (ix+000h),0ffh		;93c8   ; fuera
un_paso_de_efecto_1:
	ld (ix+001h),e		;93cc   ; el paso por el que va
	call lee_palabra		;93cf   ; su palabra
	rl d		;93d2   ; el bit 7: tono o ruido
	ex de,hl			;93d4
	ld hl,0979eh		;93d5   ; el volumen del canal C
	jr nc,paso_de_ruido		;93d8   ; ruido
	ld a,d			;93da   ; el volumen, en los cuatro bits de arriba
	rrca			;93db
	rrca			;93dc
	rrca			;93dd   ; ya suena algo mas fuerte
	rrca			;93de
	and 00fh		;93df
	cp (hl)			;93e1
	ret c			;93e2
	ld (hl),a			;93e3
	ld (09798h),de		;93e4   ; el tono, doce bits
	ret			;93e8
paso_de_ruido:
	ld a,d			;93e9   ; el volumen, en los cuatro de abajo
	and 00fh		;93ea
	dec hl			;93ec
	cp (hl)			;93ed
	ret c			;93ee
	ld (hl),a			;93ef
	ld a,e			;93f0
	ld (0979ah),a		;93f1   ; el ruido
	rrca			;93f4
	and 070h		;93f5   ; la nota: tres bits de aqui
	ld e,a			;93f7
	ld a,d			;93f8
	rrca			;93f9   ; y cuatro de aqui
	rrca			;93fa
	rrca			;93fb
	rrca			;93fc
	and 00fh		;93fd
	or e			;93ff
	ld e,a			;9400   ; su periodo
	call periodo		;9401   ; el periodo de la nota A
	ld (09796h),hl		;9404   ; guarda el tono del canal B
	ld a,e			;9407
	cp 07fh		;9408
	ld a,02ah		;940a   ; con la 127, solo ruido
	jr z,paso_de_ruido_1		;940c
	ld a,028h		;940e
paso_de_ruido_1:
	ld (0979bh),a		;9410   ; guarda el mezclador
	ret			;9413
suena_musica:		; Una interrupcion de musica
	ld a,(08a87h)		;9414   ; 0xFF: suena la musica
	and a			;9417
	ret z			;9418   ; no hay musica
	ld hl,08a88h		;9419   ; las interrupciones de esta fila
	ld a,(08a89h)		;941c   ; cada cuantas
	inc (hl)			;941f
	cp (hl)			;9420
	call z,fila_siguiente		;9421   ; toca fila nueva
	ld ix,09692h		;9424   ; los tres canales de la musica
	ld iy,09794h		;9428   ; lo que va a los registros del PSG
	ld b,003h		;942c   ; tres canales
suena_canal:
	bit 7,(ix+000h)		;942e   ; callado?
	jr nz,suena_canal_4		;9432
	ld a,00bh		;9434   ; que registro de volumen
	sub b			;9436
	ld (suena_canal_2+2),a		;9437   ; a la instruccion de 0x9462
	add a,a			;943a
	sub 010h		;943b   ; y los del tono
	ld (suena_canal_3+2),a		;943d
	inc a			;9440
	ld (0948dh),a		;9441
	ld a,(ix+001h)		;9444   ; el instrumento
	cp 00ah		;9447
	jr nc,suena_canal_2		;9449
	add a,a			;944b
	add a,a			;944c
	add a,a			;944d
	ld d,a			;944e
	ld hl,09009h		;944f   ; su volumen
	ld a,(08a89h)		;9452   ; las interrupciones que dura una fila
	cp 009h		;9455   ; con filas de nueve o mas, a la mitad de paso
	ld a,(08a88h)		;9457   ; las interrupciones de esta fila
	jr c,suena_canal_1		;945a
	rra			;945c
suena_canal_1:
	add a,d			;945d   ; mas el momento de la nota
	call suma		;945e   ; HL mas A
	ld a,(hl)			;9461
suena_canal_2:
	ld (iy+000h),a		;9462   ; el registro lo pone 0x9435
	ld a,(ix+002h)		;9465   ; el arpegio
	add a,a			;9468
	add a,a			;9469
	add a,a			;946a
	ld d,a			;946b
	ld hl,09059h		;946c
	ld a,(08a88h)		;946f   ; las interrupciones de esta fila
	and 007h		;9472
	add a,d			;9474
	call suma		;9475   ; HL mas A
	ld a,(hl)			;9478
	bit 7,(ix+003h)		;9479   ; se suma o se corre?
	jr z,suena_nota_corrida		;947d
	add a,(ix+000h)		;947f   ; la nota; bit 7, callada
	ld (ix+000h),a		;9482   ; la nota se queda cambiada
	call periodo		;9485   ; el periodo de la nota A
suena_canal_3:
	ld (iy+000h),l		;9488   ; el tono
	ld (iy+000h),h		;948b
suena_canal_4:
	ld de,0000ch		;948e   ; el canal siguiente
	add ix,de		;9491
	djnz suena_canal		;9493
	ret			;9495
suena_nota_corrida:
	ld d,a			;9496   ; lo que se corre
	ld a,(ix+000h)		;9497   ; la nota; bit 7, callada
	call periodo		;949a   ; el periodo de la nota A
	ld a,d			;949d   ; la nota
	add a,a			;949e
	add a,a			;949f
	ld d,h			;94a0
	ld e,l			;94a1
suena_nota_corrida_1:
	bit 3,d		;94a2   ; busca hasta que el bit 3 vale uno
	jr nz,suena_nota_corrida_2		;94a4
	srl a		;94a6
	rl e		;94a8
	rl d		;94aa
	jr suena_nota_corrida_1		;94ac
suena_nota_corrida_2:
	call suma		;94ae   ; mas ese trozo
	jr suena_canal_3		;94b1
periodo:		; El periodo de la nota A
	ld hl,096ech		;94b3
tabla_palabras:		; La palabra A de la tabla HL
	call suma_doble		;94b6   ; dos bytes por palabra
lee_palabra:		; La palabra que hay en HL
	ld a,(hl)			;94b9
	inc hl			;94ba
	ld h,(hl)			;94bb
	ld l,a			;94bc
	ret			;94bd
suma_doble:		; HL mas dos veces A
	add a,a			;94be
suma:		; HL mas A
	add a,l			;94bf
	ld l,a			;94c0
	adc a,h			;94c1
	sub l			;94c2
	ld h,a			;94c3
	ret			;94c4
prepara_musica:		; Pone a cero los canales y busca las listas de la musica
	ld hl,09692h		;94c5   ; los tres canales, a cero
	ld de,09693h		;94c8
	ld bc,00023h		;94cb
	ld (hl),000h		;94ce
	ldir		;94d0   ; copia 35 bytes
	ld a,(08a8ch)		;94d2   ; la musica
	ld hl,08a8fh		;94d5   ; la musica que toca
	call tabla_palabras		;94d8   ; la palabra A de la tabla HL
	ld a,(08a8dh)		;94db   ; la musica que sigue
	ld (08a8ch),a		;94de   ; la que sigue
	push hl			;94e1
	pop ix		;94e2
	ld bc,00006h		;94e4
	add hl,bc			;94e7
	ld (096b6h),hl		;94e8   ; detras de la cabecera
	ex de,hl			;94eb   ; los patrones
	ld l,(ix+000h)		;94ec   ; la primera distancia
	ld h,(ix+001h)		;94ef   ; el instrumento
	ld (0954ah),hl		;94f2   ; cuando acaba
	add hl,de			;94f5   ; los instrumentos
	ld (096bbh),hl		;94f6   ; guarda por donde va la lista de instrumentos
	ld l,(ix+002h)		;94f9   ; el arpegio
	ld h,(ix+003h)		;94fc   ; bit 7: el arpegio se suma
	add hl,de			;94ff
	ld (096b8h),hl		;9500   ; guarda donde empieza otra lista; no se ha visto que se lea
	ld l,(ix+004h)		;9503   ; el instrumento guardado
	ld h,(ix+005h)		;9506   ; la nota de base
	add hl,de			;9509
	ld (096bdh),hl		;950a   ; guarda donde empieza otra lista; no se ha visto que se lea
	xor a			;950d
	ld (096bah),a		;950e   ; guarda no se ha visto que se lea
	ld (096bfh),a		;9511   ; sin bits guardados
	ld (096c0h),a		;9514   ; guarda los bits de instrumentos que quedan
	ld (09551h),a		;9517   ; guarda la fila dentro del patron
	jr fila_canales		;951a
fila_siguiente:		; Pasa a la fila siguiente, y al patron siguiente cada ocho
	ld a,(08a8eh)		;951c   ; hay que empezar?
	inc a			;951f
	jr nz,fila_siguiente_1		;9520
	ld (08a8eh),a		;9522   ; guarda 0xFF: hay que empezar la musica
	ld de,0ffffh		;9525
	ld (08a8ah),de		;9528   ; guarda la fila de la musica
fila_siguiente_1:
	ld (hl),000h		;952c   ; la primera interrupcion de la fila
	ld hl,(08a8ah)		;952e   ; la fila de la musica
	inc hl			;9531   ; la siguiente
fila_siguiente_2:
	ld (08a8ah),hl		;9532   ; guarda la fila de la musica
	ld a,h			;9535
	or l			;9536
	jr z,prepara_musica		;9537   ; la 0: prepara la musica
	srl h		;9539   ; entre ocho, el patron
	rr l		;953b
	srl h		;953d
	rr l		;953f
	srl h		;9541
	rr l		;9543
	ld d,h			;9545
	ld e,l			;9546
	add hl,hl			;9547   ; por tres canales
	add hl,de			;9548
	ld de,00000h		;9549
	sbc hl,de		;954c   ; donde acaba: lo pone 0x94F6
	jr z,fila_siguiente_2		;954e   ; se acabo: a empezar otra vez
	ld a,000h		;9550   ; la fila dentro del patron
	inc a			;9552
	and 007h		;9553
fila_canales:
	jr nz,fila_canales_1		;9555   ; patron nuevo cada ocho filas
	ld iy,096b6h		;9557   ; por donde va la lista de patrones
	ld hl,09698h		;955b   ; los tres canales
	call copia_patron		;955e   ; el patron siguiente de la lista IY, en DE
	ld hl,096a4h		;9561   ; el patron del canal B
	call copia_patron		;9564   ; el patron siguiente de la lista IY, en DE
	ld hl,096b0h		;9567   ; el patron del canal C
	call copia_patron		;956a   ; el patron siguiente de la lista IY, en DE
	xor a			;956d
fila_canales_1:
	ld (09551h),a		;956e   ; guarda la fila dentro del patron
	ld ix,09692h		;9571   ; los tres canales de la musica
	ld b,003h		;9575
fila_canal:
	push bc			;9577
	push ix		;9578
	ld a,b			;957a
	rra			;957b   ; el primero y el tercero
	ld a,030h		;957c   ; cuatro octavas menos, o ninguna
	jr nc,fila_canal_1		;957e
	xor a			;9580
fila_canal_1:
	ld (095b1h),a		;9581   ; a la instruccion de 0x95B0
	pop hl			;9584
	ld bc,0000bh		;9585
	add hl,bc			;9588   ; su patron
	ld bc,00600h		;9589   ; seis bits
fila_canal_2:
	call corre_bits		;958c   ; corre un bit un patron entero, hacia C
	djnz fila_canal_2		;958f
	ld a,c			;9591
	bit 5,a		;9592
	jr nz,fila_tambor		;9594   ; nota o mando?
	and 00fh		;9596
	cp 009h		;9598
	jr c,fila_canal_3		;959a
	sub 010h		;959c   ; del 9 en adelante, hacia abajo
fila_canal_3:
	add a,(ix+005h)		;959e   ; se suma a la de base
	ld b,030h		;95a1
	cp b			;95a3
	jr c,fila_canal_4		;95a4
	add a,b			;95a6
	jr c,fila_canal_4		;95a7
	sub 060h		;95a9
fila_canal_4:
	ld (ix+005h),a		;95ab   ; la nota de base
	add a,00ch		;95ae
	cp 000h		;95b0   ; de una octava a la siguiente
	jr c,fila_canal_5		;95b2
	add a,00ch		;95b4
fila_canal_5:
	ld (ix+000h),a		;95b6   ; la nota
	bit 4,c		;95b9   ; el bit 4: instrumento nuevo
	jr z,fila_canal_8		;95bb
	ld b,002h		;95bd   ; dos bits: que instrumento
	call lee_bits		;95bf   ; los B bits siguientes de los instrumentos
	cp 001h		;95c2
	jr c,fila_canal_7		;95c4   ; ninguno; uno, el guardado; dos, cambia el arpegio
	jr z,fila_volumen		;95c6   ; baja un punto el instrumento
	cp 002h		;95c8
	jr z,fila_canal_6		;95ca
	ld b,004h		;95cc
	call lee_bits		;95ce   ; cuatro bits: el arpegio
	ld (ix+002h),a		;95d1   ; el arpegio
	cp 005h		;95d4
	ccf			;95d6   ; los de menos de 5, sumando
	sbc a,a			;95d7
	ld (ix+003h),a		;95d8   ; bit 7: el arpegio se suma
fila_canal_6:
	ld b,004h		;95db
	call lee_bits		;95dd   ; y otros cuatro: el instrumento
	ld (ix+004h),a		;95e0   ; el instrumento guardado
fila_canal_7:
	ld l,(ix+001h)		;95e3   ; el guardado y el de ahora
	ld h,(ix+004h)		;95e6   ; el instrumento guardado
	ld (ix+004h),l		;95e9   ; el instrumento guardado
	ld (ix+001h),h		;95ec   ; el instrumento
fila_canal_8:
	ld bc,0000ch		;95ef   ; el canal siguiente
	add ix,bc		;95f2
	pop bc			;95f4
	djnz fila_canal		;95f5
	ret			;95f7
fila_tambor:
	bit 3,a		;95f8   ; es de los de bajar el volumen?
	jr nz,fila_efecto		;95fa   ; un tambor es un efecto, del 0 al 14
	and 007h		;95fc   ; el instrumento
	ld d,a			;95fe
	ld b,002h		;95ff   ; dos bits mas
	push bc			;9601
	call lee_bits		;9602   ; los B bits siguientes de los instrumentos
	pop bc			;9605
	add a,a			;9606
	add a,a			;9607
	add a,a			;9608
	or d			;9609
	add a,009h		;960a   ; nueve o mas
	jr fila_canal_3		;960c
fila_efecto:		; Un tambor es un efecto, del 0 al 14
	rra			;960e   ; el numero del efecto
	xor c			;960f
	and 008h		;9610
	xor c			;9612
	and 00fh		;9613
	cp 00fh		;9615
	jr z,fila_silencio		;9617   ; sin efecto
	call pide_efecto		;9619   ; pide el efecto A
fila_silencio:
	ld a,080h		;961c   ; callado
	ld (ix+000h),a		;961e   ; la nota; bit 7, callada
	jr fila_canal_8		;9621
fila_volumen:		; Baja un punto el instrumento
	ld a,(ix+001h)		;9623   ; un punto menos
	dec a			;9626
	and 00fh		;9627
	ld (ix+001h),a		;9629   ; el instrumento
	jr fila_canal_8		;962c
lee_bits:		; Los B bits siguientes de los instrumentos
	push hl			;962e
	ld c,000h		;962f
	ld a,(096c0h)		;9631   ; los que quedan
lee_bits_1:
	and a			;9634   ; ninguno?
	jr z,lee_bits_mas		;9635
	dec a			;9637
lee_bits_2:
	ld hl,096c6h		;9638   ; saca uno
	call corre_bits		;963b   ; corre un bit un patron entero, hacia C
	djnz lee_bits_1		;963e
	ld (096c0h),a		;9640   ; los guarda
	ld a,c			;9643
	pop hl			;9644
	ret			;9645
lee_bits_mas:
	ld iy,096bbh		;9646   ; el patron siguiente de instrumentos
	ld hl,096c1h		;964a   ; los bits de los instrumentos
	call copia_patron		;964d   ; el patron siguiente de la lista IY, en DE
	ld a,02fh		;9650   ; 48 bits menos uno
	jr lee_bits_2		;9652
copia_patron:		; El patron siguiente de la lista IY, en DE
	push bc			;9654
	push de			;9655
	ld e,(iy+000h)		;9656
	ld d,(iy+001h)		;9659
	ld a,(de)			;965c
	inc de			;965d   ; el numero de patron
	ld (iy+000h),e		;965e   ; la lista avanza
	ld (iy+001h),d		;9661
	ld c,a			;9664
	ld b,000h		;9665
	sla c		;9667
	rl b		;9669
	ex de,hl			;966b
	ld h,b			;966c   ; por seis
	ld l,c			;966d
	add hl,hl			;966e
	add hl,bc			;966f
	ld bc,090a9h		;9670
	add hl,bc			;9673   ; los patrones
	ld bc,00006h		;9674
	ldir		;9677   ; copia 6 bytes
	pop de			;9679
	pop bc			;967a
	ret			;967b
corre_bits:		; Corre un bit un patron entero, hacia C
	push hl			;967c
	rl (hl)		;967d   ; los seis bytes, del ultimo al primero
	dec hl			;967f
	rl (hl)		;9680
	dec hl			;9682
	rl (hl)		;9683
	dec hl			;9685
	rl (hl)		;9686
	dec hl			;9688
	rl (hl)		;9689
	dec hl			;968b
	rl (hl)		;968c
	rl c		;968e
	pop hl			;9690   ; y el bit que sale, a C
	ret			;9691

; ----------------------------------------------------------------------
; DATOS canales: Los tres canales: nota, instrumento, arpegio, si se corre,
;   instrumento de antes, nota de base y su patron
;   0x9692..0x96b6  (36 bytes)
DATA_canales:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9692  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 969e  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 96aa  ............

; ----------------------------------------------------------------------
; DATOS var_listas: Por donde van las listas y los seis bytes de instrumentos
;   0x96b6..0x96c7  (17 bytes)
DATA_var_listas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 96b6  ................
	defb 000h	; 96c6

; ======================================================================
; CODIGO 0x96c7..0x96ec  (37 bytes)
; ======================================================================


pide_efecto:		; Pide el efecto A
	push bc			;96c7
	push de			;96c8
	push hl			;96c9
	ld (097a2h),a		;96ca   ; guarda el efecto que se pide
	ld a,0ffh		;96cd   ; el tope
	ld (097b4h),a		;96cf   ; guarda el tope de la lista de efectos
	ld hl,097a4h		;96d2   ; los efectos que suenan: numero y paso
	ld bc,00002h		;96d5
pide_efecto_1:
	ld a,(hl)			;96d8   ; busca el primer hueco
	inc a			;96d9
	jr z,pide_efecto_2		;96da
	inc hl			;96dc
	inc hl			;96dd
	inc c			;96de
	inc c			;96df
	jr pide_efecto_1		;96e0
pide_efecto_2:
	ld d,h			;96e2   ; corre los demas y mete el nuevo delante
	ld e,l			;96e3
	inc de			;96e4
	dec hl			;96e5
	lddr		;96e6
	pop hl			;96e8
	pop de			;96e9
	pop bc			;96ea
	ret			;96eb

; ----------------------------------------------------------------------
; DATOS periodos: El periodo de las 84 notas, siete octavas
;   0x96ec..0x9794  (168 bytes)
DATA_periodos:
	defw 00d3dh,00c7fh,00bcbh,00b22h,00a82h,009ebh,0095dh,008d6h,00857h,007dfh,0076eh,00703h	; 96ec
	defw 0069fh,00640h,005e6h,00591h,00541h,004f6h,004aeh,0046bh,0042ch,003f0h,003b7h,00382h	; 9704
	defw 0034fh,00320h,002f3h,002c9h,002a1h,0027bh,00257h,00236h,00216h,001f8h,001dch,001c1h	; 971c
	defw 001a8h,00190h,00179h,00164h,00150h,0013dh,0012ch,0011bh,0010bh,000fch,000eeh,000e0h	; 9734
	defw 000d4h,000c8h,000bdh,000b2h,000a8h,0009fh,00096h,0008dh,00085h,0007eh,00077h,00070h	; 974c
	defw 0006ah,00064h,0005eh,00059h,00054h,0004fh,0004bh,00047h,00043h,0003fh,0003bh,00038h	; 9764
	defw 00035h,00032h,0002fh,0002dh,0002ah,00028h,00025h,00023h,00021h,0001fh,0001eh,0001ch	; 977c

; ----------------------------------------------------------------------
; DATOS psg: Lo que va a los catorce registros del PSG
;   0x9794..0x97a2  (14 bytes)
DATA_psg:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9794  ..............

; ----------------------------------------------------------------------
; DATOS var_efecto: El efecto pedido y su paso, un 0
;   0x97a2..0x97a4  (2 bytes)
DATA_var_efecto:
	defb 000h,000h	; 97a2

; ----------------------------------------------------------------------
; DATOS efectos_sonando: Los ocho efectos que suenan, y el tope
;   0x97a4..0x97b6  (18 bytes)
DATA_efectos_sonando:
	defb 0ffh,0ffh	; 97a4
	defb 0ffh,0ffh	; 97a6
	defb 0ffh,0ffh	; 97a8
	defb 0ffh,0ffh	; 97aa
	defb 0ffh,0ffh	; 97ac
	defb 0ffh,0ffh	; 97ae
	defb 0ffh,0ffh	; 97b0
	defb 0ffh,0ffh	; 97b2
	defb 0ffh,000h	; 97b4

; ----------------------------------------------------------------------
; DATOS dib_nave_antena: La nave nodriza: su remate de arriba
;   0x97b6..0x97dc  (38 bytes)

; ----------------------------------------------------------------------
; ===== LOS DIBUJOS =====
; Alto y ancho en bytes, y las lineas de arriba abajo.
; ----------------------------------------------------------------------
DATA_dib_nave_antena:
	defb 006h,006h	; 97b6
	defb 000h,000h,000h,000h,000h,000h	; 97b8
	defb 010h,000h,005h,040h,000h,000h	; 97be
	defb 038h,000h,00fh,0f0h,000h,038h	; 97c4
	defb 01ch,000h,02eh,0f8h,000h,068h	; 97ca
	defb 01eh,03eh,05dh,0fch,0f8h,091h	; 97d0
	defb 08bh,01ch,03ch,0feh,071h,092h	; 97d6

; ----------------------------------------------------------------------
; DATOS dib_nave_arriba: La parte de arriba
;   0x97dc..0x984e  (114 bytes)
DATA_dib_nave_arriba:
	defb 008h,00eh	; 97dc
	defb 000h,01fh,01eh,00eh,0c5h,084h,055h,0feh,043h,026h,070h,078h,0f8h,000h	; 97de  ......U.C&px..
	defb 000h,077h,079h,034h,0e4h,0e0h,0ach,0ffh,00eh,04eh,02ch,09eh,0eeh,000h	; 97ec  .wy4.....N,...
	defb 031h,0eeh,030h,07ch,0e2h,074h,054h,07fh,03eh,04eh,03eh,00ch,077h,08ch	; 97fa  1.0|.tT.>N>.w.
	defb 067h,0feh,050h,0fah,0f0h,03ah,0afh,0ffh,07ch,09eh,05fh,00ah,07fh,0e6h	; 9808  g.P..:..|._...
	defb 00fh,0bch,0e1h,0f3h,0f1h,014h,017h,0feh,0f9h,01fh,0cfh,087h,03dh,0f0h	; 9816  ............=.
	defb 040h,07ch,0f0h,056h,0f8h,08ah,00bh,0ffh,0e2h,03eh,06ah,00fh,03eh,002h	; 9824  @|.V.....>j.>.
	defb 0e0h,039h,0f9h,0e7h,098h,041h,015h,07fh,0c4h,033h,0e7h,09fh,09ch,007h	; 9832  .9...A...3....
	defb 066h,019h,0fch,003h,00ch,020h,00ah,0bfh,0c9h,061h,0c0h,03fh,098h,066h	; 9840  f.... ...a.?.f

; ----------------------------------------------------------------------
; DATOS dib_nave_centro: El centro, con sus tripulantes
;   0x984e..0x99b0  (354 bytes)
DATA_dib_nave_centro:
	defb 010h,016h	; 984e
	defb 006h,078h,007h,061h,06dh,093h,0f0h,0c2h,064h,020h,000h,017h,093h,04ch,043h,00fh,0c9h,0b6h,086h,0e0h,01eh,060h	; 9850  .x.am...d ...LC......`
	defb 009h,05fh,01ch,092h,0dah,093h,0cch,00ah,0f4h,010h,001h,0ffh,0a0h,05eh,050h,033h,0c9h,05bh,049h,038h,0fah,090h	; 9866  ._...........^P3.[I8..
	defb 016h,09fh,0e6h,0cch,0b7h,0c7h,03eh,038h,0f4h,088h,004h,0c3h,0e0h,05eh,01ch,07ch,0e3h,0edh,033h,067h,0f9h,068h	; 987c  ......>8.....^.|..3g.h
	defb 02fh,0f3h,0f8h,067h,067h,0c4h,0ffh,024h,064h,000h,03dh,0feh,0c0h,04ch,024h,0ffh,023h,0e6h,0e6h,01fh,0cfh,0f4h	; 9892  /..gg..$d.=..L$.#.....
	defb 05fh,0c8h,07eh,036h,0ech,0c3h,0ffh,024h,00ch,0c2h,029h,0feh,08bh,060h,024h,0ffh,0c3h,037h,06ch,07eh,013h,0fah	; 98a8  _.~6...$..)..`$..7l~..
	defb 0b3h,0e5h,01fh,099h,0dah,093h,09fh,0b8h,09ch,0c2h,015h,0fdh,002h,072h,01dh,0f9h,0c9h,05bh,099h,0f8h,0a7h,0cdh	; 98be  .............r...[....
	defb 06dh,0f2h,08bh,0cfh,03bh,08bh,0d3h,080h,07ch,060h,028h,071h,039h,07ch,001h,0cbh,0d1h,0dch,0f3h,0d1h,04fh,0b6h	; 98d4  m...;...|`(q9|......O.
	defb 04dh,0d0h,01fh,0f8h,0b8h,093h,0ffh,0c4h,078h,041h,095h,0e6h,020h,03ch,023h,0ffh,0c9h,01dh,01fh,0f8h,00bh,0b2h	; 98ea  M.......xA.. <#.......
	defb 0e1h,0a0h,0f9h,087h,059h,089h,09bh,0c0h,078h,000h,040h,038h,00dh,03ch,003h,0d9h,091h,09ah,0e1h,09fh,005h,087h	; 9900  ....Y...x.@8.<........
	defb 0e5h,043h,09ch,078h,0adh,015h,0ffh,000h,000h,0c0h,007h,0d0h,060h,000h,000h,0ffh,0a8h,0b5h,01eh,039h,0c2h,0a7h	; 9916  .C.x........`......9..
	defb 0f0h,01eh,08ch,098h,0b7h,049h,095h,0e4h,07ch,008h,025h,050h,0c7h,07ch,027h,0a9h,092h,0edh,019h,031h,078h,00fh	; 992c  .....I..|.%P.|'....1x.
	defb 07dh,07fh,046h,088h,0d6h,014h,07fh,0e0h,078h,0dch,004h,051h,04bh,03ch,007h,0feh,028h,06bh,011h,062h,0feh,0beh	; 9942  }.F.....x..QK<..(k.b..
	defb 07ah,00fh,046h,088h,05ah,049h,0edh,0e5h,038h,0c9h,000h,021h,097h,039h,0a7h,0b7h,092h,05ah,011h,062h,0f0h,05eh	; 9958  z.F.ZI..8..!.9...Z.b.^
	defb 03ch,0e3h,0a6h,088h,06ah,095h,0cch,0e0h,050h,000h,001h,0a0h,000h,014h,007h,033h,0a9h,056h,011h,065h,0c7h,03ch	; 996e  <...j...P......3.V.e.<
	defb 01dh,011h,0afh,044h,06ch,06bh,09ch,0edh,060h,01fh,082h,0e3h,0f8h,0cdh,0b7h,039h,0d6h,036h,022h,0f5h,088h,0b8h	; 9984  ...Dlk..`......9.6"...
	defb 001h,008h,0ffh,044h,07eh,0d5h,098h,0ech,067h,00fh,0c9h,045h,0f1h,08ch,037h,019h,0abh,07eh,022h,0ffh,010h,080h	; 999a  ...D~...g..E..7..~"...

; ----------------------------------------------------------------------
; DATOS dib_nave_abajo: Debajo del centro
;   0x99b0..0x9a52  (162 bytes)
DATA_dib_nave_abajo:
	defb 008h,014h	; 99b0
	defb 094h,07eh,047h,08ch,0cbh,019h,0c0h,0c3h,043h,0c7h,0cbh,0c6h,036h,003h,098h,0d3h,031h,0e2h,07eh,029h	; 99b2  .~G.....C...6...1.~)
	defb 0b2h,079h,07ch,00ch,0d3h,013h,09dh,0d8h,038h,0e3h,086h,03ch,0e7h,0b9h,0c8h,0cbh,030h,03eh,09eh,04dh	; 99c6  .y|.....8..<....0>.M
	defb 092h,027h,020h,009h,0cbh,01fh,0bbh,08eh,08fh,000h,001h,0e3h,083h,0ddh,0f8h,0d3h,090h,004h,0e4h,049h	; 99da  .' ................I
	defb 04dh,03fh,020h,031h,0d3h,099h,0b7h,082h,0e1h,0f0h,01fh,00eh,003h,0edh,099h,0cbh,08ch,004h,0fch,0b2h	; 99ee  M? 1................
	defb 059h,03fh,021h,0c1h,0abh,0d9h,03fh,000h,03ch,01fh,0f0h,078h,001h,0fch,09bh,0d5h,083h,084h,0fch,09ah	; 9a02  Y?!...?.<..x........
	defb 025h,03fh,01eh,005h,097h,0ffh,01eh,000h,007h,0e0h,00fh,0c0h,000h,078h,0ffh,0e9h,0a0h,078h,0fch,0a4h	; 9a16  %?...........x...x..
	defb 019h,03ch,000h,022h,0abh,0ffh,07ch,000h,000h,07fh,0fch,000h,000h,03eh,0ffh,0d5h,044h,000h,03ch,098h	; 9a2a  .<."..|......>..D.<.
	defb 007h,060h,004h,002h,050h,000h,07ch,000h,000h,000h,000h,000h,000h,03eh,000h,00ah,040h,020h,006h,0e0h	; 9a3e  .`..P.|......>..@ ..

; ----------------------------------------------------------------------
; DATOS dib_nave_izquierda: El borde de abajo por la izquierda
;   0x9a52..0x9a84  (50 bytes)
DATA_dib_nave_izquierda:
	defb 008h,006h	; 9a52
	defb 000h,020h,091h,0a3h,0fah,01eh	; 9a54
	defb 001h,0b2h,001h,0f1h,0f1h,04eh	; 9a5a
	defb 04fh,032h,048h,0f8h,0e2h,0e5h	; 9a60
	defb 0beh,019h,024h,0fch,015h,0f0h	; 9a66
	defb 059h,019h,024h,07fh,063h,0ffh	; 9a6c
	defb 087h,00ch,092h,078h,01fh,0feh	; 9a72
	defb 07ch,00ch,092h,073h,0f3h,0feh	; 9a78
	defb 000h,007h,0ffh,0e0h,0cdh,0fch	; 9a7e

; ----------------------------------------------------------------------
; DATOS dib_nave_derecha: El borde de abajo por la derecha
;   0x9a84..0x9ab6  (50 bytes)
DATA_dib_nave_derecha:
	defb 008h,006h	; 9a84
	defb 078h,05fh,0c5h,089h,004h,000h	; 9a86
	defb 072h,08fh,08fh,080h,04dh,080h	; 9a8c
	defb 0a7h,047h,01fh,012h,04ch,0f2h	; 9a92
	defb 00fh,0a8h,03fh,024h,098h,07dh	; 9a98
	defb 0ffh,0c6h,0feh,024h,098h,09ah	; 9a9e
	defb 07fh,0f8h,01eh,049h,030h,0e1h	; 9aa4
	defb 07fh,0cfh,0ceh,049h,030h,03eh	; 9aaa
	defb 03fh,0b3h,007h,0ffh,0e0h,000h	; 9ab0

; ----------------------------------------------------------------------
; DATOS dib_casco: El casco, que gira y se rompe a trozos de cuatro puntos:
;   aqui se quita y se corre
;   0x9ab6..0x9ae2  (44 bytes)
DATA_dib_casco:
	defb 007h,006h	; 9ab6
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ab8
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9abe
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ac4
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9aca
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ad0
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ad6
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9adc

; ----------------------------------------------------------------------
; DATOS dib_mega_alas: Las alas del MegaPhoenix: tres dibujos por lado, con la
;   mascara detras
;   0x9ae2..0x9eba  (984 bytes)
DATA_dib_mega_alas:
	defb 014h,004h,000h,000h,000h,0c0h,000h,000h,001h,040h,01eh,000h,002h,040h,0f3h,0edh	; 9ae2  .........@...@..
	defb 084h,020h,000h,000h,0f8h,020h,037h,074h,000h,030h,080h,021h,07bh,01dh,002h,08ch	; 9af2  . ... 7t.0.!{...
	defb 000h,0c0h,000h,00ch,0a8h,01ah,000h,009h,055h,043h,000h,010h,02ah,060h,000h,010h	; 9b02  ........UC..*`..
	defb 004h,0c9h,000h,000h,000h,093h,000h,000h,001h,0abh,000h,000h,001h,056h,000h,000h	; 9b12  .............V..
	defb 001h,024h,000h,000h,001h,00dh,000h,000h,000h,008h,000h,000h,000h,008h,000h,000h	; 9b22  .$..............
	defb 000h,008h,014h,004h,0ffh,0ffh,0fch,01fh,0c0h,0ffh,0f8h,01fh,000h,000h,030h,00fh	; 9b32  ..............0.
	defb 000h,000h,000h,00fh,000h,000h,000h,007h,080h,000h,000h,000h,000h,000h,000h,000h	; 9b42  ................
	defb 0fdh,000h,000h,000h,0ffh,0e0h,000h,000h,0ffh,0c0h,000h,000h,0ffh,0c0h,000h,000h	; 9b52  ................
	defb 0ffh,0c7h,080h,000h,0ffh,0c7h,0f0h,000h,0ffh,0ffh,0fch,000h,0ffh,0ffh,0fch,000h	; 9b62  ................
	defb 0ffh,0ffh,0fch,000h,0ffh,0ffh,0fch,000h,0ffh,0ffh,0fch,060h,0ffh,0ffh,0ffh,0e3h	; 9b72  ...........`....
	defb 0ffh,0ffh,0ffh,0e3h,010h,004h,000h,000h,018h,000h,000h,000h,014h,000h,000h,000h	; 9b82  ................
	defb 012h,036h,000h,000h,011h,0f2h,000h,000h,040h,008h,000h,001h,0cdh,0efh,000h,018h	; 9b92  .6......@.......
	defb 018h,000h,000h,021h,0c2h,0c9h,001h,00fh,004h,0d2h,004h,060h,029h,08bh,009h,0c6h	; 9ba2  ...!.......`)...
	defb 054h,093h,022h,096h,001h,0a9h,04ah,023h,000h,092h,099h,040h,000h,0c3h,01ah,000h	; 9bb2  T."...J#...@....
	defb 000h,041h,010h,000h,000h,020h,010h,004h,0ffh,0ffh,0c1h,0ffh,0ffh,0ffh,0c0h,080h	; 9bc2  .A... ..........
	defb 0ffh,0ffh,0c0h,000h,0ffh,0ffh,000h,000h,0ffh,0fch,000h,000h,0ffh,0c0h,000h,000h	; 9bd2  ................
	defb 0ffh,080h,000h,000h,0fch,000h,000h,000h,0f0h,000h,000h,000h,0e0h,000h,000h,000h	; 9be2  ................
	defb 080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ch,000h,000h,008h,07eh,000h	; 9bf2  ..........|...~.
	defb 000h,01fh,0feh,008h,0c0h,0ffh,0ffh,00ch,018h,004h,000h,000h,000h,000h,000h,000h	; 9c02  ................
	defb 000h,000h,000h,000h,000h,001h,000h,000h,000h,00fh,000h,000h,000h,0d8h,000h,000h	; 9c12  ................
	defb 0e1h,0c0h,000h,000h,09ch,01bh,000h,000h,080h,0e0h,000h,000h,083h,002h,000h,000h	; 9c22  ................
	defb 086h,016h,000h,001h,0b0h,086h,000h,006h,030h,0d3h,000h,00ch,0c2h,0cbh,000h,022h	; 9c32  ........0......"
	defb 014h,0c1h,000h,0c4h,02ah,068h,001h,091h,050h,060h,001h,023h,000h,010h,002h,049h	; 9c42  ....*h..P`.#...I
	defb 000h,008h,002h,0d0h,080h,000h,004h,000h,000h,000h,005h,080h,000h,000h,005h,000h	; 9c52  ................
	defb 000h,000h,005h,000h,000h,000h,001h,000h,000h,000h,018h,004h,0ffh,0ffh,0ffh,0ffh	; 9c62  ................
	defb 0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0e0h,0ffh,0ffh,0feh,000h,0ffh,0feh,00ch,000h	; 9c72  ................
	defb 0ffh,0feh,000h,000h,0ffh,0feh,000h,000h,0ffh,0feh,000h,000h,0ffh,0feh,000h,000h	; 9c82  ................
	defb 0ffh,0fch,000h,000h,0ffh,0f0h,000h,000h,0ffh,0e0h,000h,000h,0ffh,080h,000h,000h	; 9c92  ................
	defb 0feh,000h,000h,000h,0fch,000h,000h,004h,0fch,000h,000h,006h,0f8h,000h,007h,003h	; 9ca2  ................
	defb 0f8h,000h,03fh,0c3h,0f0h,000h,03fh,0e3h,0f0h,006h,03fh,0ffh,0f0h,03fh,0ffh,0ffh	; 9cb2  ..?...?...?..?..
	defb 0f0h,03fh,0ffh,0ffh,0f0h,07fh,0ffh,0ffh,0f0h,07fh,0ffh,0ffh,014h,004h,003h,000h	; 9cc2  .?..............
	defb 000h,000h,002h,080h,000h,000h,002h,040h,000h,078h,004h,021h,0b7h,0cfh,004h,01fh	; 9cd2  .......@.x.!....
	defb 000h,000h,00ch,000h,02eh,0ech,0b8h,0deh,084h,001h,003h,000h,031h,040h,058h,015h	; 9ce2  ............1@X.
	defb 030h,000h,0c2h,0aah,090h,000h,006h,054h,008h,000h,093h,020h,008h,000h,0c9h,000h	; 9cf2  0......T... ....
	defb 000h,000h,0d5h,080h,000h,000h,06ah,080h,000h,000h,024h,080h,000h,000h,0b0h,080h	; 9d02  ......j...$.....
	defb 000h,000h,010h,000h,000h,000h,010h,000h,000h,000h,010h,000h,000h,000h,014h,004h	; 9d12  ................
	defb 0f8h,03fh,0ffh,0ffh,0f8h,01fh,0ffh,003h,0f0h,00ch,000h,000h,0f0h,000h,000h,000h	; 9d22  .?..............
	defb 0e0h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,0bfh	; 9d32  ................
	defb 000h,000h,007h,0ffh,000h,000h,003h,0ffh,000h,000h,003h,0ffh,000h,001h,0e3h,0ffh	; 9d42  ................
	defb 000h,00fh,0e3h,0ffh,000h,03fh,0ffh,0ffh,000h,03fh,0ffh,0ffh,000h,03fh,0ffh,0ffh	; 9d52  .....?...?...?..
	defb 000h,03fh,0ffh,0ffh,006h,03fh,0ffh,0ffh,0c7h,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh,0ffh	; 9d62  .?...?..........
	defb 010h,004h,000h,018h,000h,000h,000h,028h,000h,000h,07ch,044h,000h,000h,04fh,084h	; 9d72  .......(..|D..O.
	defb 000h,000h,010h,002h,000h,000h,0f7h,0b3h,080h,000h,000h,018h,018h,000h,093h,043h	; 9d82  ...............C
	defb 084h,000h,04bh,020h,0f0h,080h,0d1h,094h,006h,020h,0c9h,02ah,063h,090h,095h,080h	; 9d92  ..K ..... .*c...
	defb 069h,044h,049h,000h,0c4h,052h,0c3h,000h,002h,099h,082h,000h,000h,058h,004h,000h	; 9da2  iDI..R.......X..
	defb 000h,008h,010h,004h,0ffh,083h,0ffh,0ffh,001h,001h,0ffh,0ffh,000h,001h,0ffh,0ffh	; 9db2  ................
	defb 000h,000h,0ffh,0ffh,000h,000h,03fh,0ffh,000h,000h,003h,0ffh,000h,000h,001h,0ffh	; 9dc2  ......?.........
	defb 000h,000h,000h,03fh,000h,000h,000h,00fh,000h,000h,000h,007h,000h,000h,000h,001h	; 9dd2  ...?............
	defb 000h,000h,000h,000h,000h,03eh,000h,000h,000h,07eh,010h,000h,010h,07fh,0f8h,000h	; 9de2  .....>...~......
	defb 030h,0ffh,0ffh,003h,018h,004h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h	; 9df2  0...............
	defb 000h,000h,0f0h,000h,000h,000h,01bh,000h,000h,000h,003h,087h,000h,000h,0d8h,039h	; 9e02  ...............9
	defb 000h,000h,007h,001h,000h,000h,040h,0c1h,000h,000h,068h,061h,000h,000h,061h,00dh	; 9e12  ......@...ha..a.
	defb 080h,000h,0cbh,00ch,060h,000h,0d3h,043h,030h,000h,083h,028h,044h,000h,016h,054h	; 9e22  ....`..C0..(D..T
	defb 023h,000h,006h,00ah,089h,080h,008h,000h,0c4h,080h,010h,000h,092h,040h,000h,001h	; 9e32  #............@..
	defb 00bh,040h,000h,000h,000h,020h,000h,000h,001h,0a0h,000h,000h,000h,0a0h,000h,000h	; 9e42  .@... ..........
	defb 000h,0a0h,000h,000h,000h,080h,018h,004h,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh	; 9e52  ............?...
	defb 007h,0ffh,0ffh,0ffh,000h,07fh,0ffh,0ffh,000h,030h,07fh,0ffh,000h,000h,07fh,0ffh	; 9e62  .........0......
	defb 000h,000h,07fh,0ffh,000h,000h,07fh,0ffh,000h,000h,07fh,0ffh,000h,000h,03fh,0ffh	; 9e72  ..............?.
	defb 000h,000h,00fh,0ffh,000h,000h,007h,0ffh,000h,000h,001h,0ffh,000h,000h,000h,07fh	; 9e82  ................
	defb 020h,000h,000h,03fh,060h,000h,000h,03fh,0c0h,0e0h,000h,01fh,0c3h,0fch,000h,01fh	; 9e92   ..?`..?........
	defb 0c7h,0fch,000h,00fh,0ffh,0fch,060h,00fh,0ffh,0ffh,0fch,00fh,0ffh,0ffh,0fch,00fh	; 9ea2  ......`.........
	defb 0ffh,0ffh,0feh,00fh,0ffh,0ffh,0feh,00fh	; 9eb2  ........

; ----------------------------------------------------------------------
; DATOS dib_mega_cuerpo: Su cuerpo: tres dibujos con la mascara detras
;   0x9eba..0xa1c6  (780 bytes)
DATA_dib_mega_cuerpo:
	defb 020h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h	; 9eba   ...............
	defb 080h,000h,000h,000h,080h,000h,000h,001h,0c0h,000h,080h,000h,080h,001h,0e0h,003h	; 9eca  ................
	defb 060h,007h,018h,003h,0e0h,018h,08ch,004h,090h,031h,0c3h,004h,090h,0c3h,023h,062h	; 9eda  `........1....#b
	defb 0a6h,0c4h,091h,06ah,0a6h,089h,019h,0b1h,0cdh,098h,04ch,095h,0c9h,032h,0a1h,011h	; 9eea  ...j......L..2..
	defb 0c8h,085h,053h,098h,099h,0cah,029h,0e8h,097h,094h,004h,062h,0b6h,020h,000h,018h	; 9efa  ..S...)....b. ..
	defb 020h,000h,000h,025h,098h,000h,000h,0d4h,020h,000h,000h,041h,08eh,000h,003h,007h	; 9f0a   ..%.... ..A....
	defb 0e5h,000h,007h,0c8h,011h,040h,00ch,040h,000h,0e0h,01ch,020h,007h,0f0h,028h,000h	; 9f1a  .....@.@... ..(.
	defb 004h,038h,02ch,000h,004h,01ch,016h,000h,000h,032h,008h,000h,001h,024h,000h,000h	; 9f2a  .8,......2...$..
	defb 000h,0c8h,020h,004h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,03fh,0ffh,0ffh,0feh,03fh,0ffh	; 9f3a  .. .......?...?.
	defb 0ffh,0feh,03fh,0ffh,0ffh,0fch,01fh,0ffh,03fh,0fch,01fh,0fch,00fh,0f8h,00fh,0f0h	; 9f4a  ..?.....?.......
	defb 003h,0f8h,00fh,0c0h,001h,0f0h,007h,080h,000h,070h,006h,000h,000h,000h,000h,000h	; 9f5a  .........p......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,001h	; 9f7a  ................
	defb 0f1h,000h,000h,08fh,0feh,000h,003h,0ffh,0feh,000h,000h,0ffh,0f8h,000h,000h,07fh	; 9f8a  ................
	defb 0f0h,000h,000h,01fh,0e0h,000h,000h,00fh,0c0h,003h,0c0h,007h,081h,00fh,0f0h,003h	; 9f9a  ................
	defb 081h,08fh,0f0h,001h,080h,0ffh,0f1h,080h,080h,0ffh,0f0h,000h,0c0h,0ffh,0fch,000h	; 9faa  ................
	defb 0e3h,0ffh,0fch,001h,020h,004h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h	; 9fba  .... ...........
	defb 080h,000h,000h,000h,080h,000h,000h,001h,0c0h,000h,000h,000h,080h,000h,000h,003h	; 9fca  ................
	defb 060h,000h,000h,003h,0e0h,000h,000h,004h,090h,000h,000h,004h,090h,000h,0d7h,062h	; 9fda  `..............b
	defb 0a6h,0ebh,09bh,06ah,0a6h,0d9h,001h,0b1h,0cdh,080h,040h,095h,0c9h,002h,030h,011h	; 9fea  ...j......@...0.
	defb 0c8h,00ch,016h,098h,099h,068h,042h,0e8h,097h,042h,028h,062h,0b6h,014h,055h,018h	; 9ffa  .....hB..B(b..U.
	defb 020h,0aah,028h,025h,098h,014h,040h,0d4h,020h,002h,001h,041h,08eh,000h,003h,007h	; a00a   .(%..@. ..A....
	defb 0e5h,080h,087h,0c8h,011h,041h,00ch,040h,000h,0e0h,01ch,020h,007h,0f0h,028h,000h	; a01a  .....A.@... ..(.
	defb 004h,038h,02ch,000h,004h,01ch,016h,000h,000h,032h,008h,000h,001h,024h,000h,000h	; a02a  .8,......2...$..
	defb 000h,0c8h,000h,000h,000h,000h,020h,004h,0ffh,0feh,03fh,0ffh,0ffh,0feh,03fh,0ffh	; a03a  ...... ...?...?.
	defb 0ffh,0feh,03fh,0ffh,0ffh,0fch,01fh,0ffh,0ffh,0fch,01fh,0ffh,0ffh,0f8h,00fh,0ffh	; a04a  ..?.............
	defb 0ffh,0f8h,00fh,0ffh,0ffh,0f0h,007h,0ffh,0ffh,0f0h,007h,0ffh,000h,000h,000h,000h	; a05a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a06a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a07a  ................
	defb 000h,000h,000h,000h,000h,000h,003h,080h,000h,000h,000h,0c0h,018h,000h,000h,038h	; a08a  ...............8
	defb 030h,000h,000h,01ch,020h,000h,000h,00ch,000h,003h,0c0h,004h,081h,00fh,0f0h,003h	; a09a  0... ...........
	defb 081h,08fh,0f0h,001h,080h,0ffh,0f1h,080h,080h,0ffh,0f0h,000h,0c0h,0ffh,0fch,000h	; a0aa  ................
	defb 0e3h,0ffh,0fch,001h,0ffh,0ffh,0feh,003h,020h,004h,000h,000h,080h,000h,000h,000h	; a0ba  ........ .......
	defb 080h,000h,000h,000h,080h,000h,000h,001h,0c0h,000h,000h,000h,080h,000h,000h,003h	; a0ca  ................
	defb 060h,000h,000h,003h,0e0h,000h,000h,004h,090h,000h,000h,004h,090h,000h,007h,062h	; a0da  `..............b
	defb 0a6h,0e0h,0dbh,06ah,0a6h,0dbh,0edh,0b1h,0cdh,0b7h,000h,095h,0c9h,000h,000h,011h	; a0ea  ...j............
	defb 0c8h,000h,0eeh,098h,099h,077h,002h,0e8h,097h,040h,040h,062h,0b6h,002h,0a8h,018h	; a0fa  .....w...@@b....
	defb 020h,015h,055h,025h,098h,0aah,028h,0d4h,020h,014h,041h,041h,08eh,002h,003h,007h	; a10a   .U%..(. .AA....
	defb 0e5h,080h,087h,0c8h,011h,041h,00ch,040h,000h,0e0h,01ch,020h,007h,0f0h,028h,000h	; a11a  .....A.@... ..(.
	defb 004h,038h,02ch,000h,004h,01ch,016h,000h,000h,032h,008h,000h,001h,024h,000h,000h	; a12a  .8,......2...$..
	defb 000h,0c8h,000h,000h,000h,000h,000h,000h,000h,000h,020h,004h,0ffh,0feh,03fh,0ffh	; a13a  .......... ...?.
	defb 0ffh,0feh,03fh,0ffh,0ffh,0fch,01fh,0ffh,0ffh,0fch,01fh,0ffh,0ffh,0f8h,00fh,0ffh	; a14a  ..?.............
	defb 0ffh,0f8h,00fh,0ffh,0ffh,0f0h,007h,0ffh,0ffh,0f0h,007h,0ffh,0f0h,000h,000h,00fh	; a15a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a16a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a17a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a18a  ................
	defb 010h,000h,000h,018h,020h,000h,000h,00ch,000h,003h,0c0h,004h,081h,00fh,0f0h,003h	; a19a  .... ...........
	defb 081h,08fh,0f0h,001h,080h,0ffh,0f1h,080h,080h,0ffh,0f0h,000h,0c0h,0ffh,0fch,000h	; a1aa  ................
	defb 0e3h,0ffh,0fch,001h,0ffh,0ffh,0feh,003h,0ffh,0ffh,0ffh,0ffh	; a1ba  ............

; ----------------------------------------------------------------------
; DATOS dib_nave: La nave del jugador: cuatro dibujos con su mascara
;   0xa1c6..0xa356  (400 bytes)
DATA_dib_nave:
	defb 010h,003h	; a1c6
	defb 004h,046h,020h,00dh,066h,0b0h,00ch,046h,0b0h,00dh,03dh,0b0h,006h,000h,060h,079h,0ffh,09eh,0f2h,0beh,05dh,0aah,05eh,05dh	; a1c8  .F .f..F..=...`y....].^]
	defb 0b2h,0beh,05dh,0a2h,05eh,05dh,000h,000h,000h,0a2h,05eh,05dh,000h,000h,000h,0b2h,05eh,05dh,041h,000h,082h,038h,0ffh,03ch	; a1e0  ..].^]....^]....^]A..8.<
	defb 010h,003h	; a1f8
	defb 0f0h,000h,00fh,0e0h,000h,007h,0e0h,000h,007h,0e0h,000h,007h,080h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a1fa  ........................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,001h	; a212  ........................
	defb 010h,003h	; a22a
	defb 004h,046h,020h,00dh,066h,0b0h,00ch,046h,0b0h,00dh,03dh,0b0h,006h,000h,060h,037h,0fch,0fch,069h,0f2h,07ah,04ah,0f2h,0fah	; a22c  .F .f..F..=...`7..i.zJ..
	defb 049h,0f2h,07ah,04ah,0f2h,0fah,000h,000h,000h,04ah,0f2h,0fah,000h,000h,000h,04ah,0f2h,0fah,024h,004h,004h,01bh,0f9h,0f8h	; a244  I.zJ.....J.....J..$.....
	defb 010h,003h	; a25c
	defb 0f0h,000h,00fh,0e0h,000h,007h,0e0h,000h,007h,0e0h,000h,007h,0c0h,000h,003h,080h,000h,001h,000h,000h,000h,000h,000h,000h	; a25e  ........................
	defb 000h,000h,000h,000h,000h,000h,080h,000h,001h,000h,000h,000h,080h,000h,001h,000h,000h,000h,080h,000h,001h,0c0h,000h,003h	; a276  ........................
	defb 010h,003h	; a28e
	defb 004h,046h,020h,00dh,066h,0b0h,00ch,046h,0b0h,00dh,03dh,0b0h,006h,000h,060h,01fh,0e7h,0f8h,02bh,05bh,0e4h,027h,095h,0e4h	; a290  .F .f..F..=...`...+[.'..
	defb 02bh,053h,0e4h,027h,095h,0e4h,000h,000h,000h,02fh,095h,0e4h,000h,000h,000h,02fh,095h,0e4h,010h,018h,008h,00fh,0e7h,0f0h	; a2a8  +S.'...../...../........
	defb 010h,003h	; a2c0
	defb 0f0h,000h,00fh,0e0h,000h,007h,0e0h,000h,007h,0e0h,000h,007h,0e0h,000h,007h,0c0h,000h,003h,080h,000h,001h,080h,000h,001h	; a2c2  ........................
	defb 080h,000h,001h,080h,000h,001h,0c0h,000h,003h,080h,000h,001h,0c0h,000h,003h,080h,000h,001h,0c0h,000h,003h,0e0h,000h,007h	; a2da  ........................
	defb 010h,003h	; a2f2
	defb 004h,046h,020h,00dh,066h,0b0h,00ch,046h,0b0h,00dh,03dh,0b0h,006h,000h,060h,03fh,0bfh,0ech,06eh,04fh,096h,05dh,057h,096h	; a2f4  .F .f..F..=...`?..nO.]W.
	defb 04eh,04fh,096h,055h,057h,096h,000h,000h,000h,056h,057h,096h,000h,000h,000h,056h,057h,096h,020h,020h,02ch,01fh,0dfh,0d8h	; a30c  NO.UW....VW....VW.  ,...
	defb 010h,003h	; a324
	defb 0f0h,000h,00fh,0e0h,000h,007h,0e0h,000h,007h,0e0h,000h,007h,0c0h,000h,003h,080h,000h,001h,000h,000h,000h,000h,000h,000h	; a326  ........................
	defb 000h,000h,000h,000h,000h,000h,080h,000h,001h,000h,000h,000h,080h,000h,001h,000h,000h,000h,080h,000h,001h,0c0h,000h,003h	; a33e  ........................

; ----------------------------------------------------------------------
; DATOS dib_canon_centro: El canon del centro: estrecho y ancho
;   0xa356..0xa42e  (216 bytes)
DATA_dib_canon_centro:
	defb 008h,002h,002h,0c0h,000h,000h,002h,0c0h,002h,0c0h,005h,0a0h,028h,034h,053h,0dah,0b4h,0edh	; a356  ............(4S...
	defb 008h,002h,0f8h,01fh,0fch,03fh,0f8h,01fh,0f8h,01fh,0d0h,00bh,080h,001h,000h,000h,000h,000h	; a368  .....?............
	defb 008h,002h,000h,000h,003h,040h,000h,000h,003h,040h,005h,0a0h,028h,034h,053h,0dah,0b4h,0edh	; a37a  .....@...@..(4S...
	defb 008h,002h,0fch,03fh,0f8h,01fh,0fch,03fh,0f8h,01fh,0d0h,00bh,080h,001h,000h,000h,000h,000h	; a38c  ...?...?..........
	defb 008h,002h,000h,000h,000h,000h,003h,080h,000h,000h,005h,0a0h,028h,034h,053h,0dah,0b4h,0edh	; a39e  ............(4S...
	defb 008h,002h,0ffh,0ffh,0fch,07fh,0f8h,03fh,0f8h,05fh,0d0h,00bh,080h,001h,000h,000h,000h,000h	; a3b0  .......?._........
	defb 008h,002h,007h,0e0h,001h,080h,005h,0a0h,021h,084h,027h,0e4h,024h,024h,05bh,0dah,0b4h,0edh	; a3c2  ........!.'.$$[...
	defb 008h,002h,0f0h,00fh,0f8h,01fh,0d8h,01bh,088h,011h,080h,001h,080h,001h,000h,000h,000h,000h	; a3d4  ..................
	defb 008h,002h,000h,000h,007h,0e0h,001h,080h,025h,0a4h,021h,084h,024h,024h,05bh,0dah,0b4h,0edh	; a3e6  ........%.!.$$[...
	defb 008h,002h,0f8h,01fh,0f0h,00fh,0d8h,01bh,088h,011h,088h,011h,080h,001h,000h,000h,000h,000h	; a3f8  ..................
	defb 008h,002h,000h,000h,000h,000h,000h,000h,027h,0e4h,021h,084h,024h,024h,05bh,0dah,0b4h,0edh	; a40a  ........'.!.$$[...
	defb 008h,002h,0ffh,0ffh,0ffh,0ffh,0d8h,01bh,080h,001h,088h,011h,080h,001h,000h,000h,000h,000h	; a41c  ..................

; ----------------------------------------------------------------------
; DATOS dib_canon_estrecho: El canon estrecho de los lados
;   0xa42e..0xa49a  (108 bytes)
DATA_dib_canon_estrecho:
	defb 010h,001h,03ch,000h,02ch,000h,02ch,000h,02ch,0adh,081h,0ffh,05ah,0c1h,0f9h,042h,0bdh,0a5h	; a42e  ..<.,.,.,...Z..B..
	defb 010h,001h,081h,081h,081h,081h,081h,081h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a440  ..................
	defb 010h,001h,000h,03ch,000h,02ch,000h,02ch,000h,0adh,081h,0ffh,05ah,0c1h,0f9h,042h,0bdh,0a5h	; a452  ...<.,.,....Z..B..
	defb 010h,001h,081h,081h,081h,081h,081h,081h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a464  ..................
	defb 010h,001h,000h,000h,000h,03ch,000h,02ch,000h,0adh,081h,0ffh,05ah,0c1h,0f9h,042h,0bdh,0a5h	; a476  .....<.,....Z..B..
	defb 010h,001h,0ffh,0ffh,081h,081h,081h,081h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a488  ..................

; ----------------------------------------------------------------------
; DATOS dib_canon_ancho: El canon ancho de los lados
;   0xa49a..0xa566  (204 bytes)
DATA_dib_canon_ancho:
	defb 010h,002h,000h,000h,03fh,0fch,05dh,0f2h,000h,000h,05dh,0f2h,000h,000h,05dh,0f2h,000h,000h,02ah,0e4h,02dh,0e4h,02ah,0e4h,07fh,0feh,07fh,080h,07fh,03eh,066h,07ch,03ch,000h	; a49a  ....?.]...]...]...*.-.*......>f|<.
	defb 010h,002h,0c0h,003h,080h,001h,000h,000h,080h,001h,000h,000h,080h,001h,000h,000h,080h,001h,080h,001h,080h,001h,080h,001h,000h,000h,000h,001h,000h,000h,000h,001h,081h,083h	; a4bc  ..................................
	defb 010h,002h,000h,000h,000h,000h,03fh,0fch,05dh,0f2h,000h,000h,05dh,0f2h,000h,000h,05dh,0f2h,000h,000h,02ah,0e4h,02dh,0e4h,07fh,0feh,07fh,080h,07fh,03eh,066h,07ch,03ch,000h	; a4de  ......?.]...]...]...*.-......>f|<.
	defb 010h,002h,0ffh,0ffh,0c0h,003h,080h,001h,000h,000h,080h,001h,000h,000h,080h,001h,000h,000h,080h,001h,080h,001h,080h,001h,000h,000h,000h,001h,000h,000h,000h,001h,081h,083h	; a500  ..................................
	defb 010h,002h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,0fch,05dh,0f2h,000h,000h,05dh,0f2h,000h,000h,05dh,0f2h,000h,000h,07fh,0feh,07fh,080h,07fh,03eh,066h,07ch,03ch,000h	; a522  ..........?.]...]...]........>f|<.
	defb 010h,002h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,003h,080h,001h,000h,000h,080h,001h,000h,000h,080h,001h,000h,000h,080h,001h,000h,000h,000h,001h,000h,000h,000h,001h,081h,083h	; a544  ..................................

; ----------------------------------------------------------------------
; DATOS dib_tiros: Los dos tiros: alto, ancho, lo que se pinta y lo que se
;   deja
;   0xa566..0xa56e  (8 bytes)
DATA_dib_tiros:
	defb 008h,002h,018h,0c3h	; a566
	defb 010h,002h,07eh,000h	; a56a

; ----------------------------------------------------------------------
; DATOS dib_pajaros: Los 24 dibujos de los pajaros, de 16 por 16, con la
;   mascara detras
;   0xa56e..0xabce  (1632 bytes)
DATA_dib_pajaros:
	defb 010h,002h,000h,000h,000h,002h,000h,00ch,001h,0bch,007h,018h,00ah,068h,034h,0e0h,072h,0c8h,0ceh,018h,025h,090h,003h,070h,001h,060h,000h,0c0h,001h,040h,000h,080h,000h,000h	; a56e  .............h4.r...%..p.`...@....
	defb 010h,002h,0ffh,0f8h,0ffh,0e0h,0fch,000h,0f0h,001h,0e0h,001h,080h,003h,000h,003h,000h,003h,000h,003h,000h,003h,080h,007h,0f8h,007h,0fch,00fh,0fch,01fh,0fch,01fh,0feh,03fh	; a590  .................................?
	defb 010h,002h,000h,000h,000h,000h,03ch,004h,006h,018h,071h,078h,00ch,030h,072h,0d0h,08dh,0c0h,005h,098h,01ch,04ch,00bh,0a4h,006h,090h,002h,054h,000h,044h,000h,0b0h,000h,080h	; a5b2  ......<...qx.0r......L.....T.D....
	defb 010h,002h,0ffh,0ffh,081h,0f1h,080h,0c1h,000h,001h,000h,003h,000h,003h,000h,007h,000h,003h,000h,001h,0c0h,001h,0c0h,001h,0e0h,001h,0f0h,001h,0f8h,001h,0feh,001h,0feh,007h	; a5d4  ..................................
	defb 010h,002h,03ch,000h,003h,000h,079h,080h,00ch,008h,076h,030h,098h,0f0h,02ch,060h,0f9h,0a6h,01bh,087h,00bh,02bh,038h,059h,016h,093h,00ch,0d6h,004h,092h,001h,0a4h,001h,000h	; a5f6  ..<...y...v0..,`.....+8Y..........
	defb 010h,002h,080h,07fh,000h,03fh,000h,023h,000h,003h,000h,003h,000h,007h,000h,000h,000h,000h,000h,000h,080h,000h,080h,000h,080h,000h,0c0h,000h,0e0h,000h,0f0h,000h,0fch,001h	; a618  .....?.#..........................
	defb 010h,002h,000h,000h,040h,000h,030h,000h,03dh,080h,018h,0e0h,016h,050h,007h,02ch,013h,04eh,018h,073h,009h,0a4h,00eh,0c0h,006h,080h,003h,000h,002h,080h,001h,000h,000h,000h	; a63a  ....@.0.=....P.,.N.s..............
	defb 010h,002h,01fh,0ffh,007h,0ffh,000h,03fh,080h,00fh,080h,007h,0c0h,001h,0c0h,000h,0c0h,000h,0c0h,000h,0c0h,000h,0e0h,001h,0e0h,01fh,0f0h,03fh,0f8h,03fh,0f8h,03fh,0fch,07fh	; a65c  .......?...................?.?.?..
	defb 010h,002h,000h,000h,000h,000h,020h,03ch,018h,060h,01eh,08eh,00ch,030h,00bh,04eh,003h,0b1h,019h,0a0h,032h,038h,025h,0d0h,009h,060h,02ah,040h,022h,000h,00dh,000h,001h,000h	; a67e  ...... <.`...0.N....28%..`*@".....
	defb 010h,002h,0ffh,0ffh,08fh,081h,083h,001h,080h,000h,0c0h,000h,0c0h,000h,0e0h,000h,0c0h,000h,080h,000h,080h,003h,080h,003h,080h,007h,080h,00fh,080h,01fh,080h,07fh,0e0h,07fh	; a6a0  ..................................
	defb 010h,002h,000h,03ch,000h,0c0h,001h,09eh,010h,030h,00ch,06eh,00fh,019h,006h,034h,065h,09fh,0e1h,0d8h,0d4h,0d0h,09ah,01ch,0c9h,068h,06bh,030h,049h,020h,025h,080h,000h,080h	; a6c2  ...<.....0.n...4e........hk0I %...
	defb 010h,002h,0feh,001h,0fch,000h,0c4h,000h,0c0h,000h,0c0h,000h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,001h,000h,001h,000h,003h,000h,007h,000h,00fh,080h,03fh	; a6e4  .................................?
	defb 010h,002h,000h,000h,000h,080h,001h,040h,000h,0c0h,001h,060h,003h,070h,025h,090h,0ceh,018h,072h,0c8h,034h,0e0h,00ah,068h,007h,018h,001h,0bch,000h,00ch,000h,002h,000h,000h	; a706  .......@...`.p%...r.4..h..........
	defb 010h,002h,0feh,03fh,0fch,01fh,0fch,01fh,0fch,00fh,0f8h,007h,080h,007h,000h,003h,000h,003h,000h,003h,000h,003h,080h,003h,0e0h,001h,0f0h,001h,0fch,000h,0ffh,0e0h,0ffh,0f8h	; a728  ...?..............................
	defb 010h,002h,000h,080h,000h,0b0h,000h,044h,002h,054h,006h,090h,00bh,0a4h,01ch,04ch,005h,098h,08dh,0c0h,072h,0d0h,00ch,030h,071h,078h,006h,018h,03ch,004h,000h,000h,000h,000h	; a74a  .......D.T.....L....r..0qx..<.....
	defb 010h,002h,0feh,007h,0feh,001h,0f8h,001h,0f0h,001h,0e0h,001h,0c0h,001h,0c0h,001h,000h,001h,000h,003h,000h,007h,000h,003h,000h,003h,000h,001h,080h,0c1h,081h,0f1h,0ffh,0ffh	; a76c  ..................................
	defb 010h,002h,001h,000h,001h,0a4h,004h,092h,00ch,0d6h,016h,093h,038h,059h,00bh,02bh,01bh,087h,0f9h,0a6h,02ch,060h,098h,0f0h,076h,030h,00ch,008h,079h,080h,003h,000h,03ch,000h	; a78e  ............8Y.+....,`..v0..y...<.
	defb 010h,002h,0fch,001h,0f0h,000h,0e0h,000h,0c0h,000h,080h,000h,080h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,007h,000h,003h,000h,003h,000h,023h,000h,03fh,080h,07fh	; a7b0  .............................#.?..
	defb 010h,002h,000h,000h,001h,000h,002h,080h,003h,000h,006h,080h,00eh,0c0h,009h,0a4h,018h,073h,013h,04eh,007h,02ch,016h,050h,018h,0e0h,03dh,080h,030h,000h,040h,000h,000h,000h	; a7d2  .................s.N.,.P..=.0.@...
	defb 010h,002h,0fch,07fh,0f8h,03fh,0f8h,03fh,0f0h,03fh,0e0h,01fh,0e0h,001h,0c0h,000h,0c0h,000h,0c0h,000h,0c0h,000h,0c0h,001h,080h,007h,080h,00fh,000h,03fh,007h,0ffh,01fh,0ffh	; a7f4  .....?.?.?...................?....
	defb 010h,002h,001h,000h,00dh,000h,022h,000h,02ah,040h,009h,060h,025h,0d0h,032h,038h,019h,0a0h,003h,0b1h,00bh,04eh,00ch,030h,01eh,08eh,018h,060h,020h,03ch,000h,000h,000h,000h	; a816  ......".*@.`%.28.....N.0...` <....
	defb 010h,002h,0e0h,07fh,080h,07fh,080h,01fh,080h,00fh,080h,007h,080h,003h,080h,003h,080h,000h,0c0h,000h,0e0h,000h,0c0h,000h,0c0h,000h,080h,000h,083h,001h,08fh,081h,0ffh,0ffh	; a838  ..................................
	defb 010h,002h,000h,080h,025h,080h,049h,020h,06bh,030h,0c9h,068h,09ah,01ch,0d4h,0d0h,0e1h,0d8h,065h,09fh,006h,034h,00fh,019h,00ch,06eh,010h,030h,001h,09eh,000h,0c0h,000h,03ch	; a85a  ....%.I k0.h......e..4...n.0.....<
	defb 010h,002h,080h,03fh,000h,00fh,000h,007h,000h,003h,000h,001h,000h,001h,000h,001h,000h,000h,000h,000h,000h,000h,0e0h,000h,0c0h,000h,0c0h,000h,0c4h,000h,0fch,000h,0feh,001h	; a87c  ...?..............................
	defb 010h,002h,000h,080h,000h,080h,001h,0c0h,005h,0d0h,004h,090h,005h,0d0h,005h,0d0h,004h,090h,00eh,0b8h,00ah,0b8h,016h,02ch,017h,074h,005h,050h,003h,060h,000h,000h,000h,000h	; a89e  .......................,.t.P.`....
	defb 010h,002h,0feh,03fh,0fch,01fh,0f0h,007h,0f0h,007h,0f0h,007h,0f0h,007h,0f0h,007h,0e0h,003h,0e0h,003h,0c0h,001h,0c0h,001h,0c0h,001h,0c0h,001h,0f0h,007h,0f8h,00fh,0ffh,0ffh	; a8c0  ...?..............................
	defb 010h,002h,000h,000h,000h,080h,000h,080h,005h,0d0h,009h,0c8h,004h,090h,009h,0c8h,015h,0d4h,01ch,09ch,008h,088h,016h,0b4h,00ah,028h,01dh,03ch,007h,070h,006h,030h,000h,000h	; a8e2  .........................(.<.p.0..
	defb 010h,002h,0feh,03fh,0feh,03fh,0f0h,007h,0e0h,003h,0e0h,003h,0e0h,003h,0c0h,001h,0c0h,001h,0c0h,001h,0c0h,001h,0c0h,001h,0c0h,001h,0c0h,001h,0c0h,001h,0f0h,007h,0f0h,087h	; a904  ...?.?............................
	defb 010h,002h,000h,000h,000h,000h,000h,080h,000h,080h,039h,0dch,049h,0c2h,098h,09dh,029h,0d6h,0ddh,0dbh,094h,084h,020h,096h,068h,09bh,05ah,02ah,03fh,05ch,022h,044h,000h,000h	; a926  ..........9.I...)..... .h.Z*?\"D..
	defb 010h,002h,0ffh,0ffh,0feh,03fh,0feh,03fh,080h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,001h,088h,011h	; a948  .....?.?..........................
	defb 010h,002h,000h,000h,000h,000h,003h,060h,005h,050h,017h,074h,016h,02ch,00ah,0b8h,00eh,0b8h,004h,090h,005h,0d0h,005h,0d0h,004h,090h,005h,0d0h,001h,0c0h,000h,080h,000h,080h	; a96a  .......`.P.t.,....................
	defb 010h,002h,0ffh,0ffh,0f8h,00fh,0f0h,007h,0c0h,001h,0c0h,001h,0c0h,001h,0c0h,001h,0e0h,003h,0e0h,003h,0f0h,007h,0f0h,007h,0f0h,007h,0f0h,007h,0f0h,007h,0fch,01fh,0feh,03fh	; a98c  .................................?
	defb 010h,002h,000h,000h,006h,030h,007h,070h,01dh,03ch,00ah,028h,016h,0b4h,008h,088h,01ch,09ch,015h,0d4h,009h,0c8h,004h,090h,009h,0c8h,005h,0d0h,000h,080h,000h,080h,000h,000h	; a9ae  .....0.p.<.(......................
	defb 010h,002h,0f0h,087h,0f0h,007h,0c0h,001h,0c0h,001h,0c0h,001h,0c0h,001h,0c0h,001h,0c0h,001h,0c0h,001h,0c0h,001h,0e0h,003h,0e0h,003h,0e0h,003h,0f0h,007h,0feh,03fh,0feh,03fh	; a9d0  ...............................?.?
	defb 010h,002h,000h,000h,022h,044h,03fh,05ch,05ah,02ah,068h,09bh,020h,096h,094h,084h,0ddh,0dbh,029h,0d6h,098h,09dh,049h,0c2h,039h,0dch,000h,080h,000h,080h,000h,000h,000h,000h	; a9f2  ...."D?\Z*h. .....)...I.9.........
	defb 010h,002h,088h,011h,080h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,001h,0feh,03fh,0feh,03fh,0ffh,0ffh	; aa14  .............................?.?..
	defb 010h,002h,000h,000h,000h,000h,000h,000h,00ah,000h,00fh,060h,008h,000h,01ch,0d8h,013h,0ffh,008h,0d8h,010h,000h,00fh,060h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa36  ...........`...........`..........
	defb 010h,002h,0ffh,0ffh,0ffh,0ffh,0e0h,0ffh,0e0h,00fh,0e0h,00fh,0c0h,003h,0c0h,000h,0c0h,000h,0c0h,000h,0c0h,003h,0c0h,00fh,0e0h,00fh,0e1h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa58  ..................................
	defb 010h,002h,000h,000h,019h,000h,032h,0c0h,00fh,020h,004h,0a0h,010h,000h,039h,0b0h,027h,0feh,011h,0b0h,038h,000h,002h,060h,00ch,0c0h,013h,080h,01ah,000h,000h,000h,000h,000h	; aa7a  ......2.. ....9.'...8..`..........
	defb 010h,002h,0c0h,07fh,080h,01fh,080h,00fh,080h,00fh,0c0h,00fh,080h,007h,080h,000h,080h,000h,080h,000h,080h,007h,080h,00fh,0c0h,00fh,0c0h,01fh,0c0h,03fh,0c0h,0ffh,0ffh,0ffh	; aa9c  .............................?....
	defb 010h,002h,00ah,040h,01dh,0a0h,066h,050h,039h,070h,01ch,0b0h,020h,000h,073h,060h,04fh,0fch,023h,060h,078h,000h,013h,020h,019h,0f0h,032h,050h,04ch,090h,019h,020h,001h,040h	; aabe  ...@..fP9p.. .s`O.#`x.. ..2PL.. .@
	defb 010h,002h,0c0h,00fh,000h,007h,000h,007h,000h,007h,080h,007h,000h,007h,000h,001h,000h,001h,000h,001h,000h,00fh,000h,007h,080h,007h,000h,007h,000h,007h,000h,007h,0c0h,00fh	; aae0  ..................................
	defb 010h,002h,000h,000h,000h,000h,000h,000h,000h,050h,006h,0f0h,000h,010h,01bh,038h,0ffh,0c8h,01bh,010h,000h,008h,006h,0f0h,000h,030h,000h,000h,000h,000h,000h,000h,000h,000h	; ab02  .........P.....8.........0........
	defb 010h,002h,0ffh,0ffh,0ffh,0ffh,0ffh,007h,0f0h,007h,0f0h,007h,0c0h,003h,000h,003h,000h,003h,000h,003h,0c0h,003h,0f0h,003h,0f0h,007h,0ffh,087h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab24  ..................................
	defb 010h,002h,000h,000h,000h,098h,003h,04ch,004h,0f0h,005h,020h,000h,008h,00dh,09ch,07fh,0e4h,00dh,088h,000h,01ch,006h,040h,003h,030h,001h,0c8h,000h,058h,000h,000h,000h,000h	; ab46  .......L... ...........@.0...X....
	defb 010h,002h,0feh,003h,0f8h,001h,0f0h,001h,0f0h,001h,0f0h,003h,0e0h,001h,000h,001h,000h,001h,000h,001h,0e0h,001h,0f0h,001h,0f0h,003h,0f8h,003h,0fch,003h,0ffh,003h,0ffh,0ffh	; ab68  ..................................
	defb 010h,002h,002h,050h,005h,0b8h,00ah,066h,00eh,09ch,00dh,038h,000h,004h,006h,0ceh,03fh,0f2h,006h,0c4h,000h,01eh,004h,0c8h,00fh,098h,00ah,04ch,009h,032h,004h,098h,002h,080h	; ab8a  ...P...f...8....?..........L.2....
	defb 010h,002h,0f0h,003h,0e0h,000h,0e0h,000h,0e0h,000h,0e0h,001h,0e0h,000h,080h,000h,080h,000h,080h,000h,0f0h,000h,0e0h,000h,0e0h,001h,0e0h,000h,0e0h,000h,0e0h,000h,0f0h,003h	; abac  ..................................

; ----------------------------------------------------------------------
; DATOS dib_explosion: Los nueve de la explosion
;   0xabce..0xae32  (612 bytes)
DATA_dib_explosion:
	defb 010h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0c0h,003h,0e0h,003h,0e0h,003h,0e0h,001h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abce  ..................................
	defb 010h,002h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,01fh,0f8h,00fh,0f8h,00fh,0f8h,00fh,0f8h,00fh,0f8h,00fh,0fch,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abf0  ..................................
	defb 010h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,080h,007h,0e0h,007h,0e0h,00fh,0f0h,00fh,0f0h,007h,0e0h,007h,0e0h,001h,080h,000h,000h,000h,000h,000h,000h	; ac12  ..................................
	defb 010h,002h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,03fh,0f0h,00fh,0f0h,00fh,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0f0h,00fh,0f0h,00fh,0fch,03fh,0ffh,0ffh,0ffh,0ffh	; ac34  ...........?.................?....
	defb 010h,002h,000h,000h,000h,000h,000h,000h,007h,0e0h,00fh,0f8h,01fh,0f8h,01fh,0fch,03fh,0fch,03fh,0fch,03fh,0fch,03fh,0fch,03fh,0fch,01fh,0f8h,00fh,0f0h,003h,0c0h,000h,000h	; ac56  ................?.?.?.?.?.........
	defb 010h,002h,0ffh,0ffh,0ffh,0ffh,0f0h,00fh,0e0h,003h,0c0h,003h,0c0h,001h,080h,001h,080h,001h,080h,001h,080h,001h,080h,001h,080h,001h,080h,001h,0c0h,003h,0e0h,007h,0f8h,01fh	; ac78  ..................................
	defb 010h,002h,000h,020h,000h,004h,016h,070h,00fh,0f8h,00fh,0f8h,01fh,0fch,01fh,0feh,03fh,0feh,07fh,0feh,07fh,0feh,07fh,0fch,03fh,0feh,01fh,0fch,02fh,0f2h,013h,0c0h,004h,010h	; ac9a  ... ...p........?.......?.../.....
	defb 010h,002h,0ffh,0dfh,0c4h,003h,0c0h,003h,0c0h,003h,0c0h,001h,0c0h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,080h,000h,080h,000h,0c0h,00fh	; acbc  ..................................
	defb 010h,002h,001h,038h,006h,07ch,00fh,07ch,02fh,07ch,006h,038h,053h,0d6h,00fh,0f7h,03fh,0fbh,07fh,0ffh,07fh,0fah,07fh,0f4h,03fh,0feh,019h,0deh,066h,02dh,023h,0f3h,001h,0c0h	; acde  ...8.|.|/|.8S...?.......?...f-#...
	defb 010h,002h,0f8h,003h,0e0h,001h,0c0h,001h,0c0h,001h,080h,000h,000h,000h,080h,000h,0c0h,000h,080h,000h,080h,000h,080h,001h,0c0h,000h,080h,000h,000h,000h,080h,000h,0d8h,00ch	; ad00  ..................................
	defb 010h,002h,001h,000h,004h,058h,02eh,03ch,075h,0ach,056h,0a4h,008h,058h,03bh,0b6h,07fh,0d2h,0ffh,0e8h,0fbh,0d9h,0ffh,0e4h,07dh,0ceh,01ah,00ah,007h,0c4h,013h,080h,000h,001h	; ad22  .....X.<u.V..X;.........}.........
	defb 010h,002h,0f0h,027h,0c0h,003h,080h,001h,000h,001h,000h,001h,080h,000h,0c0h,000h,080h,000h,000h,002h,000h,000h,000h,000h,000h,000h,080h,000h,0c0h,011h,0c0h,03ah,0ech,07ch	; ad44  ...'...........................:.|
	defb 010h,002h,000h,000h,000h,040h,004h,000h,031h,098h,016h,088h,00bh,060h,021h,034h,0bbh,090h,07fh,0a0h,07dh,098h,07dh,068h,039h,0e0h,004h,0c8h,003h,080h,010h,000h,000h,000h	; ad66  .....@..1....`!4....}.}h9.........
	defb 010h,002h,0ffh,0bfh,0f1h,01fh,080h,003h,080h,003h,080h,003h,080h,003h,000h,003h,000h,007h,000h,003h,000h,003h,000h,003h,000h,003h,080h,007h,0e0h,01fh,0c0h,03fh,0efh,0ffh	; ad88  ...............................?..
	defb 010h,002h,000h,000h,000h,000h,000h,000h,005h,080h,012h,090h,005h,060h,022h,030h,019h,090h,02ch,0a0h,024h,018h,01bh,068h,005h,0a0h,004h,080h,003h,000h,000h,000h,000h,000h	; adaa  .............`"0..,.$..h..........
	defb 010h,002h,0ffh,0ffh,0ffh,0ffh,0f0h,03fh,0f0h,007h,0e0h,007h,080h,007h,080h,007h,080h,007h,080h,003h,080h,003h,080h,003h,0c0h,003h,0f0h,00fh,0f0h,03fh,0f8h,07fh,0ffh,0ffh	; adcc  .......?.....................?....
	defb 010h,002h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,002h,000h,000h,060h,001h,020h,018h,000h,008h,010h,000h,040h,003h,000h,001h,000h,000h,000h,000h,000h,000h,000h	; adee  ...............`. .....@..........
	defb 010h,002h,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0fah,03fh,0fch,07fh,0d8h,09fh,0fch,00fh,0e4h,00fh,0c2h,0cfh,0e3h,087h,0f6h,00fh,0e8h,03fh,0f4h,05fh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae10  .........?...............?._......

; ----------------------------------------------------------------------
; DATOS dib_huevo: El huevo que cae: alto, ancho, lo que se pinta y lo que se
;   deja
;   0xae32..0xae36  (4 bytes)
DATA_dib_huevo:
	defb 008h,002h,018h,0c3h	; ae32

; ----------------------------------------------------------------------
; DATOS dib_aguila: Las piezas del aguila y del huevo, la bomba (0xAF82) y los
;   trozos que saltan (0xB06E)
;   0xae36..0xb0f6  (704 bytes)
DATA_dib_aguila:
	defb 010h,002h,00bh,0a0h,00ch,0a0h,014h,0d0h,012h,094h,051h,016h,08bh,0abh,084h,0e6h,089h,0f3h,050h,0f5h,051h,0f6h,010h,0e0h,009h,0ech,048h,0d4h,0a4h,0cah,0aah,0aah,009h,020h	; ae36  ..........Q.......P.Q.....H...... 
	defb 010h,002h,0e0h,00fh,0c0h,007h,0c0h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,001h	; ae58  ..................................
	defb 008h,002h,000h,000h,000h,000h,0fch,000h,067h,0f0h,018h,03fh,007h,007h,000h,0e1h	; ae7a  ........g..?....
	defb 000h,01ch,000h,003h,000h,000h,008h,002h,0ffh,0ffh,001h,0ffh,000h,007h,000h,000h	; ae8a  ................
	defb 080h,000h,0c0h,000h,0f0h,000h,0feh,000h,0ffh,0c0h,0ffh,0f8h,008h,002h,000h,000h	; ae9a  ................
	defb 000h,000h,000h,03fh,00fh,0e6h,0fch,018h,0e0h,0e0h,087h,000h,038h,000h,0c0h,000h	; aeaa  ...?........8...
	defb 000h,000h,008h,002h,0ffh,0ffh,0ffh,080h,0e0h,000h,000h,000h,000h,000h,000h,003h	; aeba  ................
	defb 000h,00fh,000h,07fh,003h,0ffh,01fh,0ffh,008h,002h,000h,000h,000h,00fh,000h,079h	; aeca  ...............y
	defb 003h,080h,01eh,07eh,0f7h,081h,078h,000h,000h,000h,008h,002h,0ffh,0e0h,0ffh,000h	; aeda  ...~..x.........
	defb 0f8h,000h,0c0h,000h,000h,000h,000h,000h,000h,03ch,003h,0ffh,008h,002h,000h,000h	; aeea  .........<......
	defb 0f0h,000h,09eh,000h,001h,0c0h,07eh,078h,081h,0efh,000h,01eh,000h,000h,008h,002h	; aefa  ......~x........
	defb 007h,0ffh,000h,0ffh,000h,01fh,000h,003h,000h,000h,000h,000h,03ch,000h,0ffh,0c0h	; af0a  ............<...
	defb 00ch,002h,000h,000h,000h,00fh,000h,039h,000h,060h,000h,0cfh,000h,0b0h,001h,040h	; af1a  .......9.`.....@
	defb 001h,080h,001h,080h,002h,080h,003h,000h,003h,000h,00ch,002h,0ffh,0e0h,0ffh,080h	; af2a  ................
	defb 0ffh,000h,0feh,000h,0feh,000h,0fch,000h,0fch,007h,0fch,01fh,0f8h,03eh,0f8h,03eh	; af3a  .............>.>
	defb 0f8h,03eh,0f8h,07fh,00ch,002h,000h,000h,0f0h,000h,09ch,000h,006h,000h,0f3h,000h	; af4a  .>..............
	defb 00dh,000h,002h,080h,001h,080h,001h,080h,001h,040h,000h,0c0h,000h,0c0h,00ch,002h	; af5a  .........@......
	defb 007h,0ffh,001h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,03fh,0e0h,03fh,0f8h,03fh	; af6a  ...........?.?.?
	defb 0fch,01fh,0fch,01fh,0fch,01fh,0feh,01fh,010h,002h,000h,000h,000h,000h,000h,000h	; af7a  ................
	defb 000h,000h,007h,0e0h,01fh,0f8h,037h,0fch,04fh,0feh,047h,0feh,04ah,0fah,021h,054h	; af8a  ......7.O.G.J.!T
	defb 010h,018h,007h,0e0h,000h,000h,000h,000h,000h,000h,010h,002h,0ffh,0ffh,0ffh,0ffh	; af9a  ................
	defb 0ffh,0ffh,0f8h,01fh,0e0h,007h,0c0h,003h,080h,001h,000h,000h,000h,000h,000h,000h	; afaa  ................
	defb 080h,001h,0c0h,003h,0e0h,007h,0f8h,01fh,0ffh,0ffh,0ffh,0ffh,010h,002h,000h,000h	; afba  ................
	defb 000h,000h,000h,000h,00fh,0f0h,03fh,0fch,057h,0feh,0efh,0ffh,097h,0fdh,08ah,0ffh	; afca  ......?.W.......
	defb 005h,055h,040h,0a2h,030h,004h,00eh,050h,000h,000h,000h,000h,000h,000h,010h,002h	; afda  .U@.0..P........
	defb 0ffh,0ffh,0ffh,0ffh,0f0h,00fh,0c0h,003h,080h,001h,000h,000h,000h,000h,000h,000h	; afea  ................
	defb 000h,000h,000h,000h,000h,000h,080h,001h,0c0h,003h,0f0h,00fh,0ffh,0ffh,0ffh,0ffh	; affa  ................
	defb 010h,003h,000h,000h,000h,000h,0ffh,000h,007h,07fh,0e0h,01ah,0ffh,0d8h,025h,0ffh	; b00a  ..............%.
	defb 0f4h,022h,0ffh,0ech,045h,07fh,0f6h,042h,0ffh,0eah,041h,05fh,0d2h,040h,0aah,0a2h	; b01a  ."..E..B..A_.@..
	defb 020h,015h,004h,020h,000h,004h,018h,000h,018h,007h,000h,0e0h,000h,0ffh,000h,000h	; b02a   .. ............
	defb 000h,000h,010h,003h,0ffh,000h,0ffh,0f8h,000h,01fh,0e0h,000h,007h,0c0h,000h,003h	; b03a  ................
	defb 080h,000h,001h,080h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b04a  ................
	defb 000h,000h,080h,000h,001h,080h,000h,001h,0c0h,000h,003h,0e0h,000h,007h,0f8h,000h	; b05a  ................
	defb 01fh,0ffh,000h,0ffh,010h,002h,000h,000h,000h,078h,003h,0f0h,00eh,0c0h,015h,0b0h	; b06a  .........x......
	defb 012h,0f8h,021h,0fch,022h,0b8h,020h,050h,020h,080h,010h,008h,010h,004h,00ch,002h	; b07a  ..!.". P .......
	defb 003h,084h,000h,078h,000h,000h,010h,002h,0ffh,087h,0fch,003h,0f0h,007h,0e0h,00fh	; b08a  ...x............
	defb 0c0h,007h,0c0h,003h,080h,001h,080h,003h,080h,007h,080h,007h,0c0h,003h,0c0h,001h	; b09a  ................
	defb 0e0h,000h,0f0h,001h,0fch,003h,0ffh,087h,010h,002h,000h,000h,00eh,000h,01fh,0c0h	; b0aa  ................
	defb 03fh,070h,01fh,0d8h,00fh,0a8h,003h,0d4h,00ch,0ach,017h,054h,009h,084h,004h,008h	; b0ba  ?p.........T....
	defb 008h,008h,008h,030h,011h,0c0h,01eh,000h,000h,000h,010h,002h,0f1h,0ffh,0e0h,03fh	; b0ca  ...0...........?
	defb 0c0h,00fh,080h,007h,0c0h,003h,0e0h,003h,0f0h,001h,0e0h,001h,0c0h,001h,0e0h,001h	; b0da  ................
	defb 0f0h,003h,0e0h,003h,0e0h,007h,0c0h,00fh,0c0h,03fh,0e1h,0ffh	; b0ea  .........?..

; ----------------------------------------------------------------------
; DATOS dib_premio: Los cuatro dibujos del premio
;   0xb0f6..0xb1c6  (208 bytes)
DATA_dib_premio:
	defb 008h,003h,000h,000h,000h,02eh,0bah,0a8h,061h,0bah,04ch,06fh,0c6h,0ech,07fh,0ffh,0fch,07fh,0ffh,0fch,07fh,0ffh,0fch,03fh,0ffh,0f8h	; b0f6  ........a.Lo...........?..
	defb 008h,003h,0c0h,000h,007h,080h,000h,003h,000h,000h,001h,000h,000h,001h,000h,000h,001h,000h,000h,001h,000h,000h,001h,080h,000h,003h	; b110  ..........................
	defb 008h,003h,000h,000h,000h,03fh,0ffh,0f8h,061h,0c6h,0ech,06eh,0bah,0ech,06eh,0bah,0ach,061h,0bah,04ch,06fh,0c6h,0ech,03fh,0ffh,0f8h	; b12a  .....?..a..n..n..a.Lo..?..
	defb 008h,003h,0c0h,000h,007h,080h,000h,003h,000h,000h,001h,000h,000h,001h,000h,000h,001h,000h,000h,001h,000h,000h,001h,080h,000h,003h	; b144  ..........................
	defb 008h,003h,000h,000h,000h,03fh,0ffh,0f8h,07fh,0ffh,0fch,07fh,0ffh,0fch,07fh,0ffh,0fch,061h,0c6h,0ech,06eh,0bah,0ech,02eh,0bah,0a8h	; b15e  .....?...........a..n.....
	defb 008h,003h,0c0h,000h,007h,080h,000h,003h,000h,000h,001h,000h,000h,001h,000h,000h,001h,000h,000h,001h,000h,000h,001h,080h,000h,003h	; b178  ..........................
	defb 008h,003h,000h,000h,000h,03fh,0ffh,0f8h,07fh,0ffh,0fch,07fh,0ffh,0fch,07fh,0ffh,0fch,07fh,0ffh,0fch,07fh,0ffh,0fch,03fh,0ffh,0f8h	; b192  .....?.................?..
	defb 008h,003h,0c0h,000h,007h,080h,000h,003h,000h,000h,001h,000h,000h,001h,000h,000h,001h,000h,000h,001h,000h,000h,001h,080h,000h,003h	; b1ac  ..........................

; ----------------------------------------------------------------------
; DATOS dib_marcador: Las dos filas de arriba de la pantalla, por lineas de 32
;   bytes
;   0xb1c6..0xb3c6  (512 bytes)
DATA_dib_marcador:
	defb 000h,01ch,000h,01eh,0efh,0f0h,07eh,07eh,07eh,07eh,07eh,07eh,000h,074h,0aeh,08eh,000h,097h,032h,000h,07eh,07eh,07eh,07eh,07eh,07eh,00fh,0fbh,0fch,000h,01ch,000h	; b1c6  ......~~~~~~.t....2.~~~~~~......
	defb 000h,01ch,000h,012h,0aah,008h,042h,066h,066h,066h,066h,060h,004h,044h,0a8h,089h,000h,0f4h,045h,020h,066h,066h,066h,066h,060h,042h,008h,02ah,082h,000h,01ch,000h	; b1e6  ......Bffff`.D....E ffff`B.*....
	defb 000h,03eh,000h,01ah,0aah,0e8h,056h,060h,060h,066h,066h,060h,004h,044h,0a8h,089h,000h,094h,045h,020h,060h,060h,066h,066h,060h,056h,00fh,0aah,0bah,000h,03eh,000h	; b206  .>....V``ff`.D....E ``ff`V....>.
	defb 000h,0e3h,080h,00ah,0aah,008h,04ah,07eh,060h,066h,07ch,07ch,00ch,077h,0ach,089h,000h,096h,057h,030h,07eh,060h,066h,07ch,07ch,04ah,008h,02ah,082h,000h,0e3h,080h	; b226  ......J~`f||.w....W0~`f||J.*....
	defb 008h,0f1h,088h,00ah,0bah,0f0h,056h,006h,060h,066h,066h,060h,00ch,014h,0a8h,089h,000h,094h,055h,030h,006h,060h,066h,066h,060h,056h,00bh,0eeh,0bch,008h,0f1h,088h	; b246  ......V.`ff`......U0.`ff`V......
	defb 00bh,0d1h,0e8h,00ah,082h,080h,04ah,066h,066h,066h,066h,060h,01ch,014h,0a8h,089h,000h,094h,055h,038h,066h,066h,066h,066h,060h,04ah,008h,020h,0a0h,00bh,0d1h,0e8h	; b266  ......Jffff`......U8ffff`J. ....
	defb 00eh,041h,038h,00eh,0ffh,080h,07eh,07eh,07eh,07eh,066h,07eh,01ch,074h,0aeh,0eeh,000h,097h,035h,038h,07eh,07eh,07eh,066h,07eh,07eh,00fh,0ffh,0e0h,00eh,041h,038h	; b286  .A8...~~~~f~.t....58~~~f~~....A8
	defb 00eh,063h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03ch,000h,000h,000h,000h,000h,000h,03ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,00eh,063h,038h	; b2a6  .c8.........<......<..........c8
	defb 00bh,0bdh,0e8h,07fh,000h,000h,07fh,07fh,07fh,07fh,07fh,07fh,03ch,000h,000h,000h,000h,000h,000h,03ch,07fh,07fh,07fh,07fh,07fh,07fh,000h,000h,07fh,00bh,0bdh,0e8h	; b2c6  ............<......<............
	defb 000h,0c3h,000h,001h,03fh,0feh,041h,041h,041h,041h,041h,041h,01ch,000h,000h,000h,000h,000h,000h,038h,041h,041h,041h,041h,041h,041h,03fh,0feh,001h,000h,0c3h,000h	; b2e6  ....?.AAAAAA.......8AAAAAA?.....
	defb 005h,02ch,0e0h,001h,020h,002h,041h,041h,041h,041h,041h,041h,01ch,000h,000h,000h,000h,000h,000h,038h,041h,041h,041h,041h,041h,041h,020h,002h,001h,005h,02ch,0e0h	; b306  .,.. .AAAAAA.......8AAAAAA ...,.
	defb 00ah,05eh,070h,07fh,02ah,0aah,041h,041h,041h,041h,041h,041h,00ch,000h,000h,000h,000h,000h,000h,030h,041h,041h,041h,041h,041h,041h,02ah,0aah,07fh,00ah,05eh,070h	; b326  .^p.*.AAAAAA.......0AAAAAA*...^p
	defb 00ah,05eh,070h,001h,025h,056h,041h,041h,041h,041h,041h,041h,00ch,000h,000h,000h,000h,000h,000h,030h,041h,041h,041h,041h,041h,041h,025h,056h,001h,00ah,05eh,070h	; b346  .^p.%VAAAAAA.......0AAAAAA%V..^p
	defb 00ah,05eh,070h,001h,02ah,0aah,041h,041h,041h,041h,041h,041h,004h,000h,000h,000h,000h,000h,000h,020h,041h,041h,041h,041h,041h,041h,02ah,0aah,001h,00ah,05eh,070h	; b366  .^p.*.AAAAAA....... AAAAAA*...^p
	defb 000h,000h,000h,07fh,025h,056h,07fh,07fh,07fh,07fh,07fh,07fh,004h,000h,000h,000h,000h,000h,000h,020h,07fh,07fh,07fh,07fh,07fh,07fh,025h,056h,07fh,000h,000h,000h	; b386  ....%V............. ......%V....
	defb 00ah,05eh,070h,000h,03fh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,0feh,000h,00ah,05eh,070h	; b3a6  .^p.?.....................?...^p

; ----------------------------------------------------------------------
; DATOS sin_uso_6: Dos bytes sueltos
;   0xb3c6..0xb3c8  (2 bytes)
DATA_sin_uso_6:
	defb 066h,000h	; b3c6

; ----------------------------------------------------------------------
; DATOS letra: La letra: 26 letras, las diez cifras y un hueco, a partir de la
;   A
;   0xb3c8..0xb4f0  (296 bytes)
DATA_letra:
	defb 07eh,066h,066h,07eh,066h,066h,066h,000h	; b3c8  ~ff~fff.
	defb 07eh,066h,066h,07ch,066h,066h,07eh,000h	; b3d0  ~ff|ff~.
	defb 07eh,066h,060h,060h,060h,066h,07eh,000h	; b3d8  ~f```f~.
	defb 07eh,066h,066h,066h,066h,066h,07eh,000h	; b3e0  ~fffff~.
	defb 07eh,060h,060h,07ch,060h,060h,07eh,000h	; b3e8  ~``|``~.
	defb 07eh,060h,060h,07ch,060h,060h,060h,000h	; b3f0  ~``|```.
	defb 07eh,066h,060h,06eh,066h,066h,07eh,000h	; b3f8  ~f`nff~.
	defb 066h,066h,066h,07eh,066h,066h,066h,000h	; b400  fff~fff.
	defb 03ch,018h,018h,018h,018h,018h,03ch,000h	; b408  <.....<.
	defb 006h,006h,006h,006h,006h,066h,07eh,000h	; b410  .....f~.
	defb 066h,066h,066h,07ch,066h,066h,066h,000h	; b418  fff|fff.
	defb 060h,060h,060h,060h,060h,060h,07eh,000h	; b420  ``````~.
	defb 066h,07eh,07eh,066h,066h,066h,066h,000h	; b428  f~~ffff.
	defb 066h,076h,07eh,06eh,066h,066h,066h,000h	; b430  fv~nfff.
	defb 07eh,066h,066h,066h,066h,066h,07eh,000h	; b438  ~fffff~.
	defb 07eh,066h,066h,07eh,060h,060h,060h,000h	; b440  ~ff~```.
	defb 07eh,066h,066h,066h,066h,06ah,074h,000h	; b448  ~ffffjt.
	defb 07eh,066h,066h,07ch,066h,066h,066h,000h	; b450  ~ff|fff.
	defb 07eh,066h,060h,07eh,006h,066h,07eh,000h	; b458  ~f`~.f~.
	defb 07eh,018h,018h,018h,018h,018h,018h,000h	; b460  ~.......
	defb 066h,066h,066h,066h,066h,066h,07eh,000h	; b468  ffffff~.
	defb 066h,066h,066h,066h,066h,03ch,018h,000h	; b470  fffff<..
	defb 066h,066h,066h,066h,07eh,07eh,066h,000h	; b478  ffff~~f.
	defb 066h,07eh,03ch,018h,03ch,07eh,066h,000h	; b480  f~<.<~f.
	defb 066h,066h,066h,07eh,018h,018h,018h,000h	; b488  fff~....
	defb 07eh,066h,006h,07eh,060h,066h,07eh,000h	; b490  ~f.~`f~.
	defb 07fh,041h,041h,041h,041h,041h,07fh,000h	; b498  .AAAAA..
	defb 008h,008h,008h,008h,008h,008h,008h,000h	; b4a0  ........
	defb 07fh,001h,001h,07fh,040h,040h,07fh,000h	; b4a8  ....@@..
	defb 07fh,001h,001h,07fh,001h,001h,07fh,000h	; b4b0  ........
	defb 041h,041h,041h,07fh,001h,001h,001h,000h	; b4b8  AAA.....
	defb 07fh,040h,040h,07fh,001h,001h,07fh,000h	; b4c0  .@@.....
	defb 07fh,040h,040h,07fh,041h,041h,07fh,000h	; b4c8  .@@.AA..
	defb 07fh,001h,001h,001h,001h,001h,001h,000h	; b4d0  ........
	defb 07fh,041h,041h,07fh,041h,041h,07fh,000h	; b4d8  .AA.AA..
	defb 07fh,041h,041h,07fh,001h,001h,001h,000h	; b4e0  .AA.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b4e8  ........

; ----------------------------------------------------------------------
; DATOS resto_1: Restos: grupos de cinco bytes. No se ha visto que nadie los
;   lea
;   0xb4f0..0xb536  (70 bytes)

; ----------------------------------------------------------------------
; ----- LO QUE QUEDO EN LA MEMORIA -----
; Entre la letra y la tabla de la interrupcion solo se usan 288 bytes, los de los rectangulos. Lo demas son restos de cuando se hizo el programa: en
; 0xB538 y 0xB640 hay trozos de una version anterior de este mismo codigo (0x6D19 y 0x6E1B), en otras direcciones, y en 0xB801, el final de una
; rutina de interrupcion.
; ----------------------------------------------------------------------
DATA_resto_1:
	defb 001h,002h,000h,08ah,001h	; b4f0
	defb 003h,005h,000h,08ah,002h	; b4f5
	defb 006h,014h,000h,08ah,002h	; b4fa
	defb 00ah,00fh,000h,08ah,001h	; b4ff
	defb 00bh,064h,000h,08ah,002h	; b504
	defb 00fh,091h,000h,08ah,001h	; b509
	defb 01eh,07bh,000h,08ah,002h	; b50e
	defb 024h,0a0h,000h,08ah,001h	; b513
	defb 026h,00fh,000h,08ah,002h	; b518
	defb 028h,030h,000h,08ah,002h	; b51d
	defb 02eh,024h,000h,08ah,001h	; b522
	defb 030h,05ah,000h,08ah,002h	; b527
	defb 032h,036h,000h,08ah,002h	; b52c
	defb 036h,054h,000h,08ah,001h	; b531

; ----------------------------------------------------------------------
; DATOS pon_rectangulo: Donde se apunta el siguiente rectangulo
;   0xb536..0xb538  (2 bytes)
DATA_pon_rectangulo:
	defb 039h,0b5h	; b536

; ----------------------------------------------------------------------
; DATOS rectangulos_ahora: Cuantos y los rectangulos de esta vuelta: alto,
;   ancho, x y altura. En la cinta, restos de codigo
;   0xb538..0xb5c5  (141 bytes)
DATA_rectangulos_ahora:
	defb 0b5h	; b538
	defb 0c1h,03ah,07bh,0cbh	; b539
	defb 0a7h,020h,003h,0cdh	; b53d
	defb 073h,0a8h,0c9h,0ddh	; b541
	defb 0e5h,0cdh,097h,0b4h	; b545
	defb 0ddh,0e1h,03eh,001h	; b549
	defb 032h,05ch,0c4h,032h	; b54d
	defb 05eh,0c4h,032h,05fh	; b551
	defb 0c4h,0ddh,07eh,000h	; b555
	defb 021h,09bh,0c3h,0c6h	; b559
	defb 0fch,04fh,077h,0ddh	; b55d
	defb 07eh,001h,03ch,047h	; b561
	defb 023h,077h,023h,07eh	; b565
	defb 021h,01eh,0c4h,0ddh	; b569
	defb 021h,09bh,0c3h,0f5h	; b56d
	defb 03eh,018h,032h,05dh	; b571
	defb 0c4h,03eh,0ffh,032h	; b575
	defb 0b5h,0b5h,0f1h,0cdh	; b579
	defb 0b6h,0b5h,03ah,07bh	; b57d
	defb 0cbh,0a7h,020h,009h	; b581
	defb 0c5h,0d5h,0e5h,0cdh	; b585
	defb 0e3h,0a7h,0e1h,0d1h	; b589
	defb 0c1h,03eh,00ah,081h	; b58d
	defb 04fh,03ah,05fh,0c4h	; b591
	defb 0a7h,020h,013h,0c5h	; b595
	defb 03eh,00bh,032h,05eh	; b599
	defb 0c4h,0ddh,021h,09bh	; b59d
	defb 0c3h,03eh,018h,032h	; b5a1
	defb 05dh,0c4h,0cdh,0f0h	; b5a5
	defb 0b5h,0c1h,03ah,07bh	; b5a9
	defb 0cbh,0a7h,020h,003h	; b5ad
	defb 0cdh,0e3h,0a7h,0c9h	; b5b1
	defb 000h,0c5h,0cbh,027h	; b5b5
	defb 0cbh,027h,006h,000h	; b5b9
	defb 0c0h,0b5h,05eh,023h	; b5bd
	defb 056h,023h,07eh,023h	; b5c1

; ----------------------------------------------------------------------
; DATOS fin_rectangulos: Donde acaban los de la vuelta anterior
;   0xb5c5..0xb5c7  (2 bytes)
DATA_fin_rectangulos:
	defb 0c8h,0b5h	; b5c5

; ----------------------------------------------------------------------
; DATOS rectangulos_antes: Los de la vuelta anterior. En la cinta, restos de
;   codigo
;   0xb5c7..0xb654  (141 bytes)
DATA_rectangulos_antes:
	defb 0ddh	; b5c7
	defb 07eh,003h,0a7h,028h	; b5c8
	defb 021h,0ddh,07eh,002h	; b5cc
	defb 0ddh,046h,004h,03ch	; b5d0
	defb 0b8h,020h,011h,03ah	; b5d4
	defb 0b5h,0b5h,0a7h,0fah	; b5d8
	defb 0e1h,0b5h,0cdh,090h	; b5dc
	defb 0deh,0cdh,0f0h,0b5h	; b5e0
	defb 0afh,032h,05fh,0c4h	; b5e4
	defb 0ddh,077h,002h,0ddh	; b5e8
	defb 077h,003h,0c1h,0c9h	; b5ec
	defb 0d5h,0e5h,0cdh,059h	; b5f0
	defb 0b6h,020h,01ch,0ddh	; b5f4
	defb 04eh,000h,03ah,05eh	; b5f8
	defb 0c4h,081h,077h,023h	; b5fc
	defb 03ah,05dh,0c4h,04fh	; b600
	defb 03eh,0b0h,091h,077h	; b604
	defb 023h,036h,0f0h,023h	; b608
	defb 03ah,05ch,0c4h,077h	; b60c
	defb 023h,036h,001h,0e1h	; b610
	defb 0d1h,0c9h,006h,003h	; b614
	defb 0ddh,021h,03eh,0c4h	; b618
	defb 0c5h,0ddh,0e5h,0ddh	; b61c
	defb 07eh,004h,0a7h,028h	; b620
	defb 029h,0afh,0ddh,04eh	; b624
	defb 000h,0ddh,046h,001h	; b628
	defb 078h,0ddh,086h,002h	; b62c
	defb 0feh,008h,038h,004h	; b630
	defb 0feh,0c0h,038h,004h	; b634
	defb 0afh,0ddh,077h,004h	; b638
	defb 0ddh,077h,001h,011h	; b63c
	defb 02fh,0edh,0ddh,07eh	; b640
	defb 003h,0a7h,028h,003h	; b644
	defb 011h,033h,0edh,0cdh	; b648
	defb 02fh,0a9h,0ddh,0e1h	; b64c
	defb 0c1h,011h,005h,000h	; b650

; ----------------------------------------------------------------------
; DATOS resto_2: Restos de la memoria
;   0xb654..0xbe00  (1964 bytes)
DATA_resto_2:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b654  ................................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b674  ................................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b694  ................................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0edh,000h,0ffh	; b6b4  ................................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b6d4  ................................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h	; b6f4  ................................
	defb 0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h	; b714  ................................
	defb 0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h	; b734  ................................
	defb 0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h	; b754  ................................
	defb 0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h	; b774  ................................
	defb 0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h	; b794  ................................
	defb 0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h	; b7b4  ................................
	defb 0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h	; b7d4  ................................
	defb 0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0b8h,0f1h,0bdh,001h,002h,0e0h,006h,0ffh,003h,036h,007h,001h,0cdh,0c9h,092h,0f1h,008h,0fdh,0e1h,0ddh	; b7f4  .....................6..........
	defb 0e1h,0e1h,0d1h,0c1h,0f1h,0fbh,0c9h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b814  ................................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0b6h,0ffh,000h	; b834  ................................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b854  ................................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b874  ................................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b894  ................................
	defb 000h,0ffh,000h,0ffh,0f3h,0f5h,0dbh,099h,0a7h,0f2h,018h,0b8h,0c5h,0d5h,0e5h,0ddh,0e5h,0fdh,0e5h,008h,0f5h,0cdh,0a0h,052h,0cdh,021h,053h,02ah,001h,0b8h,023h,022h	; b8b4  .......................R.!S*..#"
	defb 001h,0b8h,03ah,003h,0b8h,03ch,032h,003h,0b8h,0c3h,00ch,0b8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b8d4  ..:..<2.........................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8f4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b914  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b934  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b954  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b974  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b994  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9b4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9d4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9f4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba14  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba34  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba54  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba74  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba94  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bab4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bad4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baf4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb14  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,000h	; bb34  ............................ ...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb54  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb74  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb94  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbb4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h	; bbd4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbf4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc14  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc34  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc54  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc74  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc94  .......@........................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcb4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcd4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcf4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd14  ............... ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd34  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0d5h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd54  ................................
	defb 000h,000h,000h,000h,040h,000h,000h,000h,000h,00fh,0f5h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd74  ....@...........................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0d2h,0a8h,000h,000h,000h,008h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd94  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,0ffh,0f4h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdb4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07dh,0f7h,076h,080h,000h,000h,000h,020h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdd4  ........}.v.... ................
	defb 000h,000h,000h,001h,010h,000h,000h,003h,0ffh,0ffh,0fch,040h	; bdf4  ...........@

; ----------------------------------------------------------------------
; DATOS vectores: 257 veces 0xBF. Valga lo que valga el bus, se salta a 0xBFBF
;   0xbe00..0xbf01  (257 bytes)

; ----------------------------------------------------------------------
; ===== LA INTERRUPCION =====
; ----------------------------------------------------------------------
DATA_vectores:
	defb 0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh	; be00  ................................
	defb 0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh	; be20  ................................
	defb 0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh	; be40  ................................
	defb 0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh	; be60  ................................
	defb 0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh	; be80  ................................
	defb 0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh	; bea0  ................................
	defb 0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh	; bec0  ................................
	defb 0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh	; bee0  ................................
	defb 0bfh	; bf00

; ----------------------------------------------------------------------
; DATOS var_interrupcion: El numero al azar y las interrupciones que han
;   pasado
;   0xbf01..0xbf04  (3 bytes)
DATA_var_interrupcion:
	defb 000h,000h	; bf01
	defb 000h	; bf03

; ----------------------------------------------------------------------
; DATOS registros_vdp: Los ocho registros del VDP: SCREEN 2, sin sprites
;   0xbf04..0xbf0c  (8 bytes)
DATA_registros_vdp:
	defb 002h,0e0h,006h,0ffh,003h,036h,007h,001h	; bf04  .....6..

; ======================================================================
; CODIGO 0xbf0c..0xbf29  (29 bytes)
; ======================================================================


interrupcion_acaba:		; Cuenta la interrupcion, y el sonido
	ld hl,(0bf01h)		;bf0c   ; el azar avanza en cada interrupcion
	inc hl			;bf0f
	ld (0bf01h),hl		;bf10   ; guarda el numero al azar
	ld a,(0bf03h)		;bf13   ; las interrupciones que han pasado
	inc a			;bf16
	ld (0bf03h),a		;bf17   ; guarda las interrupciones que han pasado
	call suena		;bf1a   ; los efectos, la musica y los registros del PSG
	pop af			;bf1d
	ex af,af'			;bf1e
	pop iy		;bf1f
	pop ix		;bf21
	pop hl			;bf23
	pop de			;bf24
	pop bc			;bf25
interrupcion_sale:
	pop af			;bf26   ; no era la del VDP
	ei			;bf27
	ret			;bf28

; ----------------------------------------------------------------------
; DATOS resto_3: Restos de la memoria
;   0xbf29..0xbfbf  (150 bytes)
DATA_resto_3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,007h,0f1h,0f0h,07fh,0ffh,0ffh,010h,000h,000h,000h,000h,080h,000h,000h,000h,000h	; bf29  ................................
	defb 000h,000h,000h,000h,000h,020h,004h,000h,000h,000h,000h,001h,008h,000h,020h,000h,00fh,053h,0e8h,0b7h,07fh,075h,0bah,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf49  ..... ........ ..S...u..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,01bh,0d7h,0f4h,06fh,0ffh,0edh,0c4h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf69  .............@.....o............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,092h,010h,000h,000h,03dh,04dh,0e2h,065h,05dh,049h,08ah,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf89  ................=M.e]I..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,038h,000h,000h,000h,07fh,0f0h,0f0h,074h,05fh,0feh	; bfa9  ............8......t_.

; ======================================================================
; CODIGO 0xbfbf..0xbfd9  (26 bytes)
; ======================================================================


interrupcion:		; La interrupcion, que solo hace caso a la del VDP
	di			;bfbf
	push af			;bfc0
	in a,(099h)		;bfc1   ; el estado del VDP; el puerto lo pone 0x4D43
	and a			;bfc3   ; la de la imagen?
	jp p,interrupcion_sale		;bfc4
	push bc			;bfc7
	push de			;bfc8
	push hl			;bfc9
	push ix		;bfca
	push iy		;bfcc
	ex af,af'			;bfce
	push af			;bfcf
	call lee_teclado		;bfd0   ; las nueve filas del teclado y las dos palancas
	call traduce_mandos		;bfd3   ; HALT y ABORT, y los cuatro mandos del jugador que juega
	jp interrupcion_acaba		;bfd6   ; cuenta la interrupcion, y el sonido

; ----------------------------------------------------------------------
; DATOS resto_4: Restos de la memoria
;   0xbfd9..0xc000  (39 bytes)
DATA_resto_4:
	defb 0f5h,063h,06ah,035h,0b7h,036h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,00bh,020h,000h,000h,001h	; bfd9  .cj5.6 ..................... ...
	defb 0f1h,0c7h,060h,01dh,0ffh,014h,000h	; bff9
