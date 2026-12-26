; ==========================================================================
; MEGA PHOENIX - MSX (Dinamic) - busca donde esta la RAM
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09000


; ======================================================================
; CODIGO 0x9000..0x909f  (159 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== BUSCA LA RAM =====
; El primer fichero de la cinta, que el cargador llama con USR. Busca en que ranura hay RAM para las paginas 0 y 1 y apunta tres
; configuraciones: la del BASIC (0xFA75), la de toda la RAM (0xFA77, y 0xFA76 para las subranuras) y la del BASIC con la RAM de la pagina 2 puesta
; tambien en la 1 (0xFA78), que es la que usa este juego. Sabe de ranuras ampliadas.
; ----------------------------------------------------------------------
busca_ram:
	di			;9000
	in a,(0a8h)		;9001   ; las ranuras de ahora
	ld b,a			;9003
	ex af,af'			;9004   ; las guarda en A'
	ld a,b			;9005
	and 030h		;9006   ; la de la pagina 2, que no se toca
	ld b,a			;9008
	in a,(0a8h)		;9009
	and 0f0h		;900b   ; las paginas 0 y 1, en la ranura 0
	dec a			;900d
	ld hl,00000h		;900e   ; una direccion de la pagina 0
prueba_pagina0:
	inc a			;9011   ; la ranura siguiente
	out (0a8h),a		;9012
	ld c,a			;9014
	ld a,(hl)			;9015   ; le da la vuelta a un byte
	cpl			;9016
	ld (hl),a			;9017
	cp (hl)			;9018   ; cambia?
	ld a,c			;9019
	jr z,busca_pagina1		;901a   ; si: hay RAM
	ld e,000h		;901c   ; la subranura
prueba_sub0:
	ld a,c			;901e
	rrca			;901f   ; esa ranura, en la pagina 3
	rrca			;9020
	and 0c0h		;9021
	or b			;9023   ; con la de siempre en la 2
	out (0a8h),a		;9024
	ld a,(0ffffh)		;9026   ; el registro de subranuras se lee al reves
	cpl			;9029
	and 0f0h		;902a   ; la subranura, para las paginas 0 y 1
	or e			;902c
	ld (0ffffh),a		;902d
	ld a,c			;9030
	out (0a8h),a		;9031   ; vuelve a la configuracion de prueba
	ld a,(hl)			;9033   ; y prueba otra vez
	cpl			;9034
	ld (hl),a			;9035
	cp (hl)			;9036
	ld a,c			;9037
	jr z,busca_pagina1		;9038   ; aqui si
	inc e			;903a   ; la siguiente
	ld a,e			;903b
	cp 004h		;903c   ; cuatro
	jr nz,prueba_sub0		;903e
	ld a,c			;9040   ; ninguna: otra ranura
	jr prueba_pagina0		;9041
busca_pagina1:
	sub 004h		;9043   ; para empezar en la misma ranura
	ld hl,04000h		;9045   ; una direccion de la pagina 1
prueba_pagina1:
	add a,004h		;9048   ; la ranura siguiente
	out (0a8h),a		;904a
	ld c,a			;904c
	ld a,(hl)			;904d   ; le da la vuelta a un byte
	cpl			;904e
	ld (hl),a			;904f
	cp (hl)			;9050   ; cambia?
	ld a,c			;9051
	jr z,apunta		;9052   ; si: hay RAM
	ld e,000h		;9054   ; la subranura
prueba_sub1:
	ld a,c			;9056
	rrca			;9057   ; esa ranura, en la pagina 3
	rrca			;9058
	rrca			;9059
	rrca			;905a
	and 0c0h		;905b
	or b			;905d   ; con la de siempre en la 2
	out (0a8h),a		;905e
	ld a,(0ffffh)		;9060
	cpl			;9063
	and 0f3h		;9064   ; la subranura, para la pagina 1
	or e			;9066
	ld (0ffffh),a		;9067
	ld a,c			;906a
	out (0a8h),a		;906b   ; vuelve a la configuracion de prueba
	ld a,(hl)			;906d
	cpl			;906e
	ld (hl),a			;906f
	cp (hl)			;9070
	ld a,c			;9071
	jr z,apunta		;9072   ; aqui si
	ld a,e			;9074
	add a,004h		;9075   ; de cuatro en cuatro: son los bits 2 y 3
	ld e,a			;9077
	cp 010h		;9078   ; cuatro
	jr nz,prueba_sub1		;907a
	ld a,c			;907c   ; ninguna: otra ranura
	jr prueba_pagina1		;907d
apunta:
	ex af,af'			;907f   ; las del BASIC
	ld (0fa75h),a		;9080   ; 0xFA75
	out (0a8h),a		;9083   ; vuelve a ellas
	ex af,af'			;9085
	ld (0fa77h),a		;9086   ; 0xFA77: con RAM en las cuatro paginas
	ld a,(0ffffh)		;9089
	cpl			;908c
	ld (0fa76h),a		;908d   ; 0xFA76: las subranuras
	in a,(0a8h)		;9090   ; vuelve a leer las ranuras del BASIC
	ld c,a			;9092
	srl a		;9093
	srl a		;9095
	and 00ch		;9097   ; los bits de la pagina 2 bajan a los de la pagina 1
	or c			;9099
	ld (0fa78h),a		;909a   ; 0xFA78: el BASIC, con la RAM en la pagina 1
	ei			;909d
	ret			;909e

; ----------------------------------------------------------------------
; DATOS separa: Un byte suelto
;   0x909f..0x90a0  (1 bytes)
DATA_separa:
	defb 0aah	; 909f

; ======================================================================
; CODIGO 0x90a0..0x90d0  (48 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ----- LO QUE QUEDA DE UNA PANTALLA DE CARGA -----
; Nadie ejecuta lo que sigue. El fichero se llama "screen" y aqui empezaba el programa que ensenaba una pantalla: baja a la RAM los 0x1B00 bytes que
; tenia detras (6912, lo que ocupa una pantalla del Spectrum: 6144 de puntos y 768 de color) y los pasa casilla a casilla, con la tabla 0x90D2 para
; cambiar los ocho colores del Spectrum por los del MSX. La cinta corta el fichero en 0x9100: ni el final del programa ni la pantalla estan.
; ----------------------------------------------------------------------
ensena_pantalla:
	di			;90a0
	ld a,002h		;90a1   ; SCREEN 2
	call 0005fh		;90a3   ; BIOS CHGMOD - Switches to given screen mode
	call busca_ram		;90a6   ; busca la RAM
	ld a,(0fa77h)		;90a9   ; toda la RAM
	out (0a8h),a		;90ac
	ld a,(0fa76h)		;90ae
	ld (0ffffh),a		;90b1
	ld hl,09194h		;90b4   ; lo que venia detras del programa
	ld de,04000h		;90b7
	ld bc,01b00h		;90ba   ; 6912 bytes
	ldir		;90bd   ; copia 6912 bytes
	ld hl,04000h		;90bf
	ld b,018h		;90c2   ; 24 filas
	ld c,020h		;90c4   ; de 32 casillas
	call pasa_casillas		;90c6   ; pasa las casillas
	ld a,(0fa75h)		;90c9   ; las del BASIC
	out (0a8h),a		;90cc
	ei			;90ce
	ret			;90cf

; ----------------------------------------------------------------------
; DATOS sitio_color: Donde guarda la direccion del color
;   0x90d0..0x90d2  (2 bytes)
DATA_sitio_color:
	defb 000h,000h	; 90d0

; ----------------------------------------------------------------------
; DATOS papeles: Los ocho colores del Spectrum como papel del MSX: negro,
;   azul, rojo, magenta, verde, cian, amarillo y blanco
;   0x90d2..0x90da  (8 bytes)
DATA_papeles:
	defb 010h,040h,060h,0d0h,020h,070h,0a0h,0f0h	; 90d2  .@`. p..

; ----------------------------------------------------------------------
; DATOS tintas: Los mismos como tinta, en su version clara
;   0x90da..0x90e2  (8 bytes)
DATA_tintas:
	defb 001h,004h,006h,00dh,002h,007h,00ah,00fh	; 90da  ........

; ======================================================================
; CODIGO 0x90e2..0x9101  (31 bytes)
; ======================================================================


pasa_casillas:
	push hl			;90e2
	res 7,h		;90e3   ; de aqui sale el sitio de su color
	ld a,l			;90e5
	srl a		;90e6   ; entre 32, la fila
	srl a		;90e8
	srl a		;90ea
	srl a		;90ec
	srl a		;90ee
	or h			;90f0
	ld (090d0h),hl		;90f1   ; lo guarda
	pop hl			;90f4
	or 040h		;90f5   ; pone en pagina 1
	ld d,a			;90f7
	ld a,l			;90f8   ; la columna
	and 01fh		;90f9
	sla a		;90fb   ; por ocho lineas
	sla a		;90fd
	sla a		;90ff   ; aqui se corta el fichero
