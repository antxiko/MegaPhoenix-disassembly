; ==========================================================================
; MEGA PHOENIX - MSX (Dinamic) - lleva el juego a su sitio
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d000


; ======================================================================
; CODIGO 0xd000..0xd03c  (60 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LLEVA EL JUEGO A SU SITIO =====
; Se carga sin arrancar. phoe0 y phoe1, los dos ficheros grandes, no llevan programa que los mueva: su arranque apunta aqui. El juego acaba en
; 0x4000-0xBFFF, encima de la ROM del BASIC y de donde el BASIC lee la cinta, y por eso va en dos veces.
; ----------------------------------------------------------------------
trozo_1:		; El arranque de phoe0
	call ram_en_pagina_1		;d000   ; la RAM en la pagina 1, con la BIOS en su sitio
	ld hl,08800h		;d003   ; donde carga
	ld de,04000h		;d006   ; a la pagina 1
	ld bc,04000h		;d009   ; 0x4000 bytes; el fichero trae uno mas, que se queda donde estaba
	ldir		;d00c   ; copia 16384 bytes
	call ranuras_basic		;d00e   ; y sigue el BASIC con la cinta
	ret			;d011
trozo_2:		; El arranque de phoe1
	ld a,002h		;d012   ; SCREEN 2
	call 0005fh		;d014   ; BIOS CHGMOD - Switches to given screen mode | CHGMOD
	call ram_en_pagina_1		;d017   ; la RAM en la pagina 1, con la BIOS en su sitio
	ld hl,08800h		;d01a   ; donde carga
	ld de,08000h		;d01d   ; a la pagina 2, encima de lo que se ha cargado
	ld bc,04000h		;d020   ; otros 0x4000; el byte de mas de este fichero tampoco se copia
	ldir		;d023   ; copia 16384 bytes
	jp 04d38h		;d025   ; al juego
ram_en_pagina_1:		; La RAM en la pagina 1, con la BIOS en su sitio
	di			;d028
	ld a,(0fa78h)		;d029   ; 0xFA78
	out (0a8h),a		;d02c
	ld a,(0fa76h)		;d02e   ; 0xFA76
	ld (0ffffh),a		;d031
	ret			;d034
ranuras_basic:		; Vuelve a las ranuras del BASIC
	ld a,(0fa75h)		;d035   ; 0xFA75
	out (0a8h),a		;d038
	ei			;d03a
	ret			;d03b

; ----------------------------------------------------------------------
; DATOS sobra_un_byte: Un byte detras del ret
;   0xd03c..0xd03d  (1 bytes)
DATA_sobra_un_byte:
	defb 0dah	; d03c
