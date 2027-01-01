; ==========================================================================
; High Way Star - ROM de 16 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS cabecera: "AB" y la direccion de INIT, 0x8010
;   0x8000..0x8010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,010h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8000  AB..............

; ======================================================================
; CODIGO 0x8010..0x80e8  (216 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL JUEGO, DE PRINCIPIO A FIN =====
; ----------------------------------------------------------------------
inicio:
	call pone_la_pantalla		;8010
	call presentacion		;8013
	jp partida_nueva		;8016
vuelta_del_juego:		; Una espera, y a quien le toque
	ld hl,(0e390h)		;8019   ; la espera de cada vuelta
espera_de_la_vuelta:
	dec hl			;801c
	ld a,l			;801d
	or h			;801e
	jr nz,espera_de_la_vuelta		;801f
	ld a,(0e000h)		;8021   ; lo que falta para que se mueva el jugador
	dec a			;8024
	ld (0e000h),a		;8025   ; lo que falta para que se mueva el jugador
	jr nz,primer_perseguidor		;8028
	ld a,010h		;802a   ; el coche, cada 16 vueltas
	ld (0e000h),a		;802c   ; lo que falta para que se mueva el jugador
	ld a,(0e012h)		;802f   ; el coche: su columna en el mapa
	ld b,a			;8032
	ld a,(0e013h)		;8033   ; el coche: su fila en el mapa
	ld c,a			;8036
	ld a,(0e014h)		;8037   ; hacia donde va el coche: 0, arriba; 1, derecha; 2, abajo; 3, izquierda; FFh, parado
	call mira_alrededor		;803a   ; de la columna B, fila C: arriba, abajo y a los lados, segun los caracteres del mapa
	call elige_direccion		;803d   ; Dentro de un tunel no se puede girar
	call reposta_o_gasta		;8040   ; Las dos gasolineras estan en (8, 25) y (86, 25)
	call mira_si_choca		;8043   ; Si un perseguidor esta en su sitio y los dos van por arriba, o los dos por el tunel; o si no queda gasolina
	call pinta_el_punto_del_coche		;8046   ; en el plano, a la mitad de tamano
	call pinta_la_ventana		;8049   ; 24 filas de 24 caracteres, directas del mapa
	call mira_las_bolsas		;804c   ; Las pinta si se ven; si el coche toca una, mil puntos; si es una calavera, se estrella
	call mira_la_bandera		;804f   ; Solo hay una cada vez; el punto blanco del plano dice donde
	ld a,000h		;8052
	call pinta_a_un_perseguidor		;8054   ; si cae dentro de la ventana
	ld a,001h		;8057
	call pinta_a_un_perseguidor		;8059   ; si cae dentro de la ventana
	ld a,002h		;805c
	call pinta_a_un_perseguidor		;805e   ; si cae dentro de la ventana
	call escribe_el_panel		;8061   ; El record, los puntos y la aguja de la gasolina
primer_perseguidor:
	ld a,(0e001h)		;8064   ; lo que falta para que se mueva el primer perseguidor
	dec a			;8067
	ld (0e001h),a		;8068   ; lo que falta para que se mueva el primer perseguidor
	jr nz,segundo_perseguidor		;806b
	ld a,016h		;806d   ; cada 22
	ld (0e001h),a		;806f   ; lo que falta para que se mueva el primer perseguidor
	ld a,(0e016h)		;8072   ; el primer perseguidor: columna, fila, direccion, color y lo que le queda de tunel
	ld b,a			;8075
	ld a,(0e017h)		;8076   ; el primer perseguidor: columna, fila, direccion, color y lo que le queda de tunel
	ld c,a			;8079
	ld a,(0e018h)		;807a   ; el primer perseguidor: columna, fila, direccion, color y lo que le queda de tunel
	call mira_alrededor		;807d   ; de la columna B, fila C: arriba, abajo y a los lados, segun los caracteres del mapa
	ld a,000h		;8080   ; el primero
	call mueve_a_un_perseguidor		;8082   ; A, cual
	call mira_si_choca		;8085   ; Si un perseguidor esta en su sitio y los dos van por arriba, o los dos por el tunel; o si no queda gasolina
segundo_perseguidor:
	ld a,(0e002h)		;8088   ; lo que falta para que se mueva el segundo
	dec a			;808b
	ld (0e002h),a		;808c   ; lo que falta para que se mueva el segundo
	jr nz,tercer_perseguidor		;808f
	ld a,018h		;8091   ; cada 24
	ld (0e002h),a		;8093   ; lo que falta para que se mueva el segundo
	ld a,(0e020h)		;8096   ; el segundo perseguidor: lo mismo
	ld b,a			;8099
	ld a,(0e021h)		;809a   ; el segundo perseguidor: lo mismo
	ld c,a			;809d
	ld a,(0e022h)		;809e   ; el segundo perseguidor: lo mismo
	call mira_alrededor		;80a1   ; de la columna B, fila C: arriba, abajo y a los lados, segun los caracteres del mapa
	ld a,001h		;80a4   ; el segundo
	call mueve_a_un_perseguidor		;80a6   ; A, cual
	call mira_si_choca		;80a9   ; Si un perseguidor esta en su sitio y los dos van por arriba, o los dos por el tunel; o si no queda gasolina
tercer_perseguidor:
	ld a,(0e003h)		;80ac   ; lo que falta para que se mueva el tercero
	dec a			;80af
	ld (0e003h),a		;80b0   ; lo que falta para que se mueva el tercero
	jr nz,otra_vuelta		;80b3
	ld a,014h		;80b5   ; cada 20
	ld (0e003h),a		;80b7   ; lo que falta para que se mueva el tercero
	ld a,(0e030h)		;80ba   ; el tercer perseguidor: lo mismo
	ld b,a			;80bd
	ld a,(0e031h)		;80be   ; el tercer perseguidor: lo mismo
	ld c,a			;80c1
	ld a,(0e032h)		;80c2   ; el tercer perseguidor: lo mismo
	call mira_alrededor		;80c5   ; de la columna B, fila C: arriba, abajo y a los lados, segun los caracteres del mapa
	ld a,002h		;80c8   ; el tercero
	call mueve_a_un_perseguidor		;80ca   ; A, cual
	call mira_si_choca		;80cd   ; Si un perseguidor esta en su sitio y los dos van por arriba, o los dos por el tunel; o si no queda gasolina
otra_vuelta:
	jp vuelta_del_juego		;80d0   ; Una espera, y a quien le toque
pone_la_pantalla:
	ld c,080h		;80d3   ; con el bit 7, el valor va a un registro
	ld hl,080e8h		;80d5   ; registros del video
otro_registro:
	ld a,(hl)			;80d8
	ld b,a			;80d9
	push bc			;80da
	call 00047h		;80db   ; BIOS WRTVDP - Writes data in the VDP-register
	pop bc			;80de
	inc c			;80df
	inc hl			;80e0
	ld a,088h		;80e1
	cp c			;80e3   ; ¿los ocho?
	jr z,$+12		;80e4
	jr otro_registro		;80e6

; ----------------------------------------------------------------------
; DATOS registros_del_video: Los ocho registros
;   0x80e8..0x80f0  (8 bytes)
DATA_registros_del_video:
	defb 002h,0e2h,00eh,0ffh,003h,076h,003h,000h	; 80e8  .....v..

; ======================================================================
; CODIGO 0x80f0..0x822b  (315 bytes)
; ======================================================================


carga_los_dibujos:
	ld hl,09703h		;80f0   ; dibujos de los caracteres
	ld de,00000h		;80f3   ; los tres tercios, iguales
	ld bc,00800h		;80f6   ; 256 caracteres, aunque hay 186: los demas son colores tomados por dibujos
	call 0005ch		;80f9   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,09703h		;80fc   ; dibujos de los caracteres
	ld de,00800h		;80ff
	ld bc,00800h		;8102
	call 0005ch		;8105   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,09703h		;8108   ; dibujos de los caracteres
	ld de,01000h		;810b
	ld bc,00800h		;810e
	call 0005ch		;8111   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,09cd3h		;8114   ; colores de los primeros
	ld de,02000h		;8117   ; y sus colores
	ld bc,002d0h		;811a   ; 90 caracteres
	call 0005ch		;811d   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,09cd3h		;8120   ; colores de los primeros
	ld de,02800h		;8123
	ld bc,002d0h		;8126
	call 0005ch		;8129   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,09cd3h		;812c   ; colores de los primeros
	ld de,03000h		;812f
	ld bc,002d0h		;8132
	call 0005ch		;8135   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,022d0h		;8138   ; los colores de los caracteres, tercio 1
	call colores_de_las_letras		;813b
	ld hl,02ad0h		;813e   ; los colores de los caracteres, tercio 2
	call colores_de_las_letras		;8141
	ld hl,032d0h		;8144   ; los colores de los caracteres, tercio 3
	call colores_de_las_letras		;8147
	ld hl,09fa3h		;814a   ; colores de los ultimos
	ld de,02410h		;814d
	ld bc,003e8h		;8150   ; 125, aunque hay 56
	call 0005ch		;8153   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,09fa3h		;8156   ; colores de los ultimos
	ld de,02c10h		;8159
	ld bc,003e8h		;815c
	call 0005ch		;815f   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,09fa3h		;8162   ; colores de los ultimos
	ld de,03410h		;8165
	ld bc,003e8h		;8168
	call 0005ch		;816b   ; BIOS LDIRVM - Block transfers to VRAM from memory
	jp carga_los_sprites		;816e
colores_de_las_letras:
	ld bc,00140h		;8171   ; 40 caracteres
otro_color:
	ld a,0e1h		;8174   ; gris sobre negro
	call 0004dh		;8176   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;8179
	dec bc			;817a
	ld a,b			;817b
	or c			;817c
	jr nz,otro_color		;817d
	ret			;817f
carga_los_sprites:
	ld hl,0a163h		;8180
	ld de,01800h		;8183
	ld bc,00240h		;8186
	call 0005ch		;8189   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,03800h		;818c   ; el dibujo del sprite 0
	ld bc,00300h		;818f
	ld a,082h		;8192   ; un cuadro negro
	call 00056h		;8194   ; BIOS FILVRM - Fills VRAM with value
	call prepara_el_sonido		;8197   ; Engancha la interrupcion y calla el PSG
	ret			;819a
presentacion:
	ld b,0ffh		;819b   ; los 32 sprites
	ld hl,03b00h		;819d   ; el dibujo del sprite 24
quita_los_sprites:
	ld a,0d1h		;81a0
	call 0004dh		;81a2   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;81a5
	djnz quita_los_sprites		;81a6
	ld hl,0960eh		;81a8   ; musica de la presentacion a
	ld de,0967fh		;81ab   ; musica de la presentacion b
	ld bc,096aeh		;81ae   ; musica de la presentacion c
	call toca_tres_voces		;81b1   ; HL, DE y BC, las tres partituras
	ld de,0822bh		;81b4   ; "HIGH WAY", "STAR", "WAY LIMIT PRESENTS", "1983 COPYRIGHT", "BY", "Y.ITAKURA" y "R.TOKUDA"
	ld hl,038c8h		;81b7   ; el dibujo del sprite 6
	ld b,008h		;81ba   ; "HIGH WAY"
	call escribe_separado		;81bc   ; letra a letra, con un hueco en medio
	ld hl,0390ch		;81bf   ; el dibujo del sprite 8
	ld b,004h		;81c2   ; "STAR"
	call escribe_separado		;81c4   ; letra a letra, con un hueco en medio
	ld hl,039a7h		;81c7   ; el dibujo del sprite 13
	ld b,013h		;81ca   ; "WAY LIMIT PRESENTS"
	call escribe_seguido		;81cc   ; letra a letra
	ld hl,03a29h		;81cf   ; el dibujo del sprite 17
	ld b,00eh		;81d2   ; "1983 COPYRIGHT"
	call escribe_seguido		;81d4   ; letra a letra
	ld hl,03a6fh		;81d7   ; el dibujo del sprite 19
	ld b,002h		;81da   ; "BY"
	call escribe_seguido		;81dc   ; letra a letra
	ld hl,03aabh		;81df   ; el dibujo del sprite 21
	ld b,009h		;81e2   ; "Y.ITAKURA"
	call escribe_seguido		;81e4   ; letra a letra
	ld hl,03aech		;81e7   ; el dibujo del sprite 23
	ld b,008h		;81ea   ; "R.TOKUDA"
	call escribe_seguido		;81ec   ; letra a letra
espera_el_boton:
	ld a,000h		;81ef
	call 000d8h		;81f1   ; BIOS GTTRIG - Returns current trigger status
	cp 000h		;81f4
	jp nz,calla_y_empieza		;81f6
	ld a,001h		;81f9
	call 000d8h		;81fb   ; BIOS GTTRIG - Returns current trigger status
	cp 000h		;81fe
	jp z,espera_el_boton		;8200
calla_y_empieza:
	call calla_las_tres_voces		;8203
	ret			;8206
escribe_separado:		; letra a letra, con un hueco en medio
	ld a,(de)			;8207
	inc de			;8208
	call 0004dh		;8209   ; BIOS WRTVRM - Writes data in VRAM
	call espera_entre_letras		;820c
	inc hl			;820f   ; un hueco entre letra y letra
	inc hl			;8210
	djnz escribe_separado		;8211
	ret			;8213
escribe_seguido:		; letra a letra
	ld a,(de)			;8214
	inc de			;8215
	call 0004dh		;8216   ; BIOS WRTVRM - Writes data in VRAM
	call espera_entre_letras		;8219
	inc hl			;821c
	djnz escribe_seguido		;821d
	ret			;821f
espera_entre_letras:
	exx			;8220
	ld hl,02000h		;8221   ; los colores de los caracteres, tercio 1
otra_espera:
	dec hl			;8224
	ld a,l			;8225
	or h			;8226   ; 8.192 vueltas por letra
	jr nz,otra_espera		;8227
	exx			;8229
	ret			;822a

; ----------------------------------------------------------------------
; DATOS letreros_de_la_presentacion: "HIGH WAY", "STAR", "WAY LIMIT PRESENTS",
;   "1983 COPYRIGHT", "BY", "Y.ITAKURA" y "R.TOKUDA"
;   0x822b..0x826b  (64 bytes)
DATA_letreros_de_la_presentacion:
	defb 06bh,06ch,06ah,06bh,082h,079h,064h,07bh,075h,076h,064h,074h,079h,064h,07bh,082h	; 822b  kljk.yd{uvdtyd{.
	defb 06fh,06ch,070h,06ch,076h,082h,073h,074h,068h,075h,068h,071h,076h,075h,082h,05bh	; 823b  olplv.sthuhqvu.[
	defb 063h,062h,05dh,082h,066h,072h,073h,07bh,074h,06ch,06ah,06bh,076h,065h,07bh,07bh	; 824b  cb].frs{tljkve{{
	defb 07fh,06ch,076h,064h,06eh,077h,074h,064h,074h,07fh,076h,072h,06eh,077h,067h,064h	; 825b  .lvdnwtdt.vrnwgd

; ======================================================================
; CODIGO 0x826b..0x82ce  (99 bytes)
; ======================================================================


partida_nueva:
	ld hl,0e000h		;826b   ; lo que falta para que se mueva el jugador
	ld de,01000h		;826e   ; 4.096 bytes de variables a cero
borra_otra:
	ld a,000h		;8271
	ld (hl),a			;8273   ; lo que falta para que se mueva el jugador
	inc hl			;8274
	dec de			;8275
	ld a,d			;8276
	or e			;8277
	jp nz,borra_otra		;8278
	ld hl,00000h		;827b
	ld (0e202h),hl		;827e   ; el record
	ld (0e200h),hl		;8281   ; los puntos
	ld hl,003e8h		;8284   ; 1000 de gasolina
	ld (0e20dh),hl		;8287   ; la gasolina
	ld hl,03800h		;828a   ; el dibujo del sprite 0
	ld bc,00300h		;828d
	ld a,07dh		;8290   ; todo en blanco
	call 00056h		;8292   ; BIOS FILVRM - Fills VRAM with value
	ld hl,03818h		;8295   ; las ocho columnas de la derecha
	ld b,018h		;8298
	ld de,082ceh		;829a   ; panel de la derecha
otra_fila_del_panel:
	push bc			;829d
	ld b,008h		;829e
otro_caracter_del_panel:
	ld a,(de)			;82a0
	call 0004dh		;82a1   ; BIOS WRTVRM - Writes data in VRAM
	inc de			;82a4
	inc hl			;82a5
	djnz otro_caracter_del_panel		;82a6
	ld bc,00018h		;82a8
	add hl,bc			;82ab   ; a la fila de abajo
	pop bc			;82ac
	djnz otra_fila_del_panel		;82ad
	ld a,040h		;82af   ; el punto del coche en el plano
	ld hl,03b42h		;82b1   ; el dibujo del sprite 26
	call 0004dh		;82b4   ; BIOS WRTVRM - Writes data in VRAM
	ld a,006h		;82b7
	inc hl			;82b9
	call 0004dh		;82ba   ; BIOS WRTVRM - Writes data in VRAM
	ld a,044h		;82bd   ; y el de la bandera
	ld hl,03b52h		;82bf   ; el dibujo del sprite 26
	call 0004dh		;82c2   ; BIOS WRTVRM - Writes data in VRAM
	ld a,00fh		;82c5
	inc hl			;82c7
	call 0004dh		;82c8   ; BIOS WRTVRM - Writes data in VRAM
	jp con_tres_coches		;82cb

; ----------------------------------------------------------------------
; DATOS panel_de_la_derecha: 24 filas de 8: HI-SCORE, SCORE, FUEL, MAP, CAR y
;   las banderas
;   0x82ce..0x838e  (192 bytes)
DATA_panel_de_la_derecha:
	defb 082h,082h,082h,082h,082h,082h,082h,082h,06bh,06ch,07eh,075h,066h,072h,074h,068h	; 82ce  ........kl~ufrth
	defb 082h,082h,082h,082h,082h,082h,082h,05ah,082h,082h,082h,082h,082h,082h,082h,082h	; 82de  .......Z........
	defb 082h,082h,082h,075h,066h,072h,074h,068h,082h,082h,082h,082h,082h,082h,082h,05ah	; 82ee  ...ufrth.......Z
	defb 082h,082h,082h,082h,082h,082h,082h,082h,083h,087h,087h,087h,087h,087h,087h,084h	; 82fe  ................
	defb 08ah,082h,082h,082h,082h,082h,082h,088h,086h,089h,089h,089h,089h,089h,089h,085h	; 830e  ................
	defb 082h,082h,069h,077h,068h,06fh,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h	; 831e  ..iwho..........
	defb 083h,087h,087h,087h,087h,087h,087h,084h,08ah,017h,017h,017h,017h,017h,017h,088h	; 832e  ................
	defb 08ah,017h,017h,017h,017h,017h,017h,088h,08ah,017h,017h,017h,017h,017h,017h,088h	; 833e  ................
	defb 08ah,017h,017h,017h,017h,017h,017h,088h,08ah,017h,017h,017h,017h,017h,017h,088h	; 834e  ................
	defb 086h,089h,089h,089h,089h,089h,089h,085h,082h,082h,070h,064h,073h,082h,082h,082h	; 835e  ..........pds...
	defb 082h,082h,082h,082h,082h,082h,082h,082h,082h,066h,064h,074h,082h,05ah,082h,082h	; 836e  .........fdt.Z..
	defb 082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h	; 837e  ................

; ======================================================================
; CODIGO 0x838e..0x83c6  (56 bytes)
; ======================================================================


con_tres_coches:
	ld hl,00190h		;838e   ; la espera del principio
	ld (0e390h),hl		;8391   ; la espera de cada vuelta
	ld hl,00000h		;8394
	ld (0e200h),hl		;8397   ; los puntos
	ld hl,00003h		;839a   ; tres coches
	ld (0e211h),hl		;839d   ; los coches que quedan
	ld a,000h		;83a0
	ld (0e220h),a		;83a2   ; el reparto de la ronda, de 0 a 4
	ld (0e221h),a		;83a5   ; la ronda
otra_ronda:
	ld a,(0e220h)		;83a8   ; el reparto de la ronda, de 0 a 4
	sla a		;83ab   ; dos bytes por reparto
	ld hl,083c6h		;83ad   ; donde empieza cada reparto
	ld e,a			;83b0
	ld d,000h		;83b1
	add hl,de			;83b3   ; de la tabla de donde empieza
	ld e,(hl)			;83b4
	inc hl			;83b5
	ld d,(hl)			;83b6
	ld hl,0a3a3h		;83b7
	add hl,de			;83ba   ; y el reparto
	ld de,0e090h		;83bb   ; las bolsas y las calaveras: doce, de cuatro bytes: si esta, columna, fila y clase
	ld bc,0003ch		;83be   ; 60 bytes
	ldir		;83c1
	jp coloca_a_todos		;83c3   ; Los cuatro coches, en su sitio, y el deposito lleno

; ----------------------------------------------------------------------
; DATOS donde_empieza_cada_reparto: Cinco, contados desde el primero
;   0x83c6..0x83d0  (10 bytes)
DATA_donde_empieza_cada_reparto:
	defb 000h,000h,03bh,000h,076h,000h,0b1h,000h,0ech,000h	; 83c6  ..;.v.....

; ======================================================================
; CODIGO 0x83d0..0x84cd  (253 bytes)
; ======================================================================


coloca_a_todos:		; Los cuatro coches, en su sitio, y el deposito lleno
	ld hl,003e8h		;83d0
	ld (0e20dh),hl		;83d3   ; la gasolina
	ld a,000h		;83d6
	ld (0e057h),a		;83d8   ; lo que le queda al coche de tunel
	ld hl,084cdh		;83db   ; sitios del principio
	ld a,(hl)			;83de
	inc hl			;83df
	ld (0e016h),a		;83e0   ; el primer perseguidor: columna, fila, direccion, color y lo que le queda de tunel
	ld a,(hl)			;83e3
	inc hl			;83e4
	ld (0e017h),a		;83e5   ; el primer perseguidor: columna, fila, direccion, color y lo que le queda de tunel
	ld a,(hl)			;83e8
	inc hl			;83e9
	ld (0e019h),a		;83ea   ; el primer perseguidor: columna, fila, direccion, color y lo que le queda de tunel
	ld a,(hl)			;83ed
	inc hl			;83ee
	ld (0e01ah),a		;83ef   ; el primer perseguidor: columna, fila, direccion, color y lo que le queda de tunel
	ld a,(hl)			;83f2
	inc hl			;83f3
	ld (0e020h),a		;83f4   ; el segundo perseguidor: lo mismo
	ld a,(hl)			;83f7
	inc hl			;83f8
	ld (0e021h),a		;83f9   ; el segundo perseguidor: lo mismo
	ld a,(hl)			;83fc
	inc hl			;83fd
	ld (0e023h),a		;83fe   ; el segundo perseguidor: lo mismo
	ld a,(hl)			;8401
	inc hl			;8402
	ld (0e024h),a		;8403   ; el segundo perseguidor: lo mismo
	ld a,(hl)			;8406
	inc hl			;8407
	ld (0e030h),a		;8408   ; el tercer perseguidor: lo mismo
	ld a,(hl)			;840b
	inc hl			;840c
	ld (0e031h),a		;840d   ; el tercer perseguidor: lo mismo
	ld a,(hl)			;8410
	inc hl			;8411
	ld (0e033h),a		;8412   ; el tercer perseguidor: lo mismo
	ld a,(hl)			;8415
	inc hl			;8416
	ld (0e034h),a		;8417   ; el tercer perseguidor: lo mismo
	ld a,(hl)			;841a
	inc hl			;841b
	ld (0e010h),a		;841c   ; la primera columna del mapa que se ve
	ld a,(hl)			;841f
	inc hl			;8420
	ld (0e011h),a		;8421   ; la primera fila del mapa que se ve
	ld a,(hl)			;8424
	inc hl			;8425
	ld (0e012h),a		;8426   ; el coche: su columna en el mapa
	ld a,(hl)			;8429
	inc hl			;842a
	ld (0e013h),a		;842b   ; el coche: su fila en el mapa
	ld a,(hl)			;842e
	inc hl			;842f
	ld (0e015h),a		;8430   ; el color del coche: 6, rojo; 0, va por debajo de un puente
	ld a,(hl)			;8433
	inc hl			;8434
	ld (0e014h),a		;8435   ; hacia donde va el coche: 0, arriba; 1, derecha; 2, abajo; 3, izquierda; FFh, parado
	ld a,(hl)			;8438
	inc hl			;8439
	ld (0e050h),a		;843a   ; lo que hay arriba: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	ld (0e053h),a		;843d   ; lo que hay a la derecha: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	ld (0e051h),a		;8440   ; lo que hay abajo: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	ld (0e052h),a		;8443   ; lo que hay a la izquierda: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	ld hl,0ffffh		;8446
espera_un_poco:
	dec hl			;8449
	ld a,l			;844a
	or h			;844b
	jp nz,espera_un_poco		;844c
	ld hl,(0e211h)		;844f   ; los coches que quedan
	ld a,l			;8452
	dec a			;8453
	add a,05ah		;8454   ; el caracter "0"
	ld hl,03abeh		;8456   ; el dibujo del sprite 21
	call 0004dh		;8459   ; BIOS WRTVRM - Writes data in VRAM
	ld hl,(0e221h)		;845c   ; la ronda
	ld b,l			;845f
	inc b			;8460
	ld hl,03adfh		;8461   ; el dibujo del sprite 22
	ld de,00020h		;8464   ; 32 bytes
otra_banderita:		; La ronda, en banderas
	ld a,02fh		;8467   ; la banderita
	call 0004dh		;8469   ; BIOS WRTVRM - Writes data in VRAM
	ld a,030h		;846c   ; y su palo
	add hl,de			;846e
	call 0004dh		;846f   ; BIOS WRTVRM - Writes data in VRAM
	sbc hl,de		;8472
	dec hl			;8474
	djnz otra_banderita		;8475
	ld hl,03800h		;8477   ; el dibujo del sprite 0
	ld de,00008h		;847a
	ld b,018h		;847d
borra_la_ventana:
	push bc			;847f
	ld b,018h		;8480   ; 24 por 24
borra_otro_caracter:
	ld a,082h		;8482
	call 0004dh		;8484   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;8487
	djnz borra_otro_caracter		;8488
	add hl,de			;848a
	pop bc			;848b
	djnz borra_la_ventana		;848c
	ld de,038c8h		;848e
	ld hl,084e0h		;8491   ; "ROUND" y "START"
	ld bc,00005h		;8494
	call 0005ch		;8497   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld de,03929h		;849a
	ld hl,084e5h		;849d
	ld bc,00005h		;84a0
	call 0005ch		;84a3   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld a,(0e221h)		;84a6   ; la ronda
	inc a			;84a9
	add a,05ah		;84aa   ; la cifra de la ronda
	ld hl,038ceh		;84ac   ; el dibujo del sprite 6
	call 0004dh		;84af   ; BIOS WRTVRM - Writes data in VRAM
	ld hl,00000h		;84b2
espera_a_arrancar:
	dec hl			;84b5
	ld b,005h		;84b6
espera_dentro:
	djnz espera_dentro		;84b8
	ld a,l			;84ba
	or h			;84bb
	jr nz,espera_a_arrancar		;84bc
	ld hl,09564h		;84be   ; musica de empezar a
	ld de,095cfh		;84c1   ; musica de empezar b
	ld bc,095f2h		;84c4   ; musica de empezar c
	call toca_tres_voces		;84c7   ; HL, DE y BC, las tres partituras
	jp primer_perseguidor		;84ca

; ----------------------------------------------------------------------
; DATOS sitios_del_principio: Los tres perseguidores y el coche
;   0x84cd..0x84e0  (19 bytes)
DATA_sitios_del_principio:
	defb 001h,003h,001h,000h,02fh,003h,001h,000h,05dh,003h,001h,000h,023h,031h,02fh,03dh	; 84cd  ..../...]...#1/=
	defb 006h,000h,000h	; 84dd

; ----------------------------------------------------------------------
; DATOS letreros_round_y_start: "ROUND" y "START"
;   0x84e0..0x84ea  (10 bytes)
DATA_letreros_round_y_start:
	defb 074h,072h,077h,071h,067h,075h,076h,064h,074h,076h	; 84e0  trwqguvdtv

; ======================================================================
; CODIGO 0x84ea..0x8e38  (2382 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL COCHE =====
; ----------------------------------------------------------------------
elige_direccion:		; Dentro de un tunel no se puede girar
	ld a,(0e014h)		;84ea   ; hacia donde va el coche: 0, arriba; 1, derecha; 2, abajo; 3, izquierda; FFh, parado
	ld b,a			;84ed
	ld a,(0e015h)		;84ee   ; el color del coche: 6, rojo; 0, va por debajo de un puente
	cp 006h		;84f1   ; ¿se le ve?
	jr z,lee_los_mandos		;84f3   ; Cursores o la palanca del puerto 1
	ld a,(0e057h)		;84f5   ; lo que le queda al coche de tunel
	dec a			;84f8
	ld (0e057h),a		;84f9   ; lo que le queda al coche de tunel
	ret nz			;84fc
	ld a,006h		;84fd
	ld (0e015h),a		;84ff   ; el color del coche: 6, rojo; 0, va por debajo de un puente
	ret			;8502
lee_los_mandos:		; Cursores o la palanca del puerto 1
	ld a,000h		;8503
	call 000d5h		;8505   ; BIOS GTSTCK - Returns the joystick status
	cp 000h		;8508
	jr nz,segun_la_palanca		;850a
	ld a,001h		;850c
	call 000d5h		;850e   ; BIOS GTSTCK - Returns the joystick status
segun_la_palanca:
	ld (0e056h),a		;8511   ; la palanca
	cp 001h		;8514
	jp z,quiere_subir		;8516
	cp 003h		;8519
	jp z,quiere_ir_a_la_derecha		;851b
	cp 005h		;851e
	jp z,quiere_bajar		;8520
	cp 007h		;8523
	jp z,quiere_ir_a_la_izquierda		;8525
	jp sigue_como_iba		;8528
quiere_subir:
	ld a,(0e050h)		;852b   ; lo que hay arriba: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	ld b,000h		;852e
	jr puede_por_ahi		;8530
quiere_ir_a_la_derecha:
	ld a,(0e053h)		;8532   ; lo que hay a la derecha: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	ld b,001h		;8535
	jr puede_por_ahi		;8537
quiere_bajar:
	ld a,(0e051h)		;8539   ; lo que hay abajo: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	ld b,002h		;853c
	jr puede_por_ahi		;853e
quiere_ir_a_la_izquierda:
	ld a,(0e052h)		;8540   ; lo que hay a la izquierda: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	ld b,003h		;8543
puede_por_ahi:
	cp 000h		;8545   ; ¿calle?
	jr z,gira		;8547
	cp 001h		;8549   ; ¿un tunel?
	jr z,gira		;854b
sigue_como_iba:
	ld a,(0e014h)		;854d   ; hacia donde va el coche: 0, arriba; 1, derecha; 2, abajo; 3, izquierda; FFh, parado
	cp 0ffh		;8550   ; ¿parado?
	jr nz,mira_si_cabe		;8552
	ret			;8554
gira:
	ld a,b			;8555
mira_si_cabe:
	cp 000h		;8556
	jr z,cabe_arriba		;8558
	cp 001h		;855a
	jr z,cabe_a_la_derecha		;855c
	cp 002h		;855e
	jr z,cabe_abajo		;8560
	ld b,a			;8562
	ld a,(0e052h)		;8563   ; lo que hay a la izquierda: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	jr segun_lo_que_haya		;8566
cabe_abajo:
	ld b,a			;8568
	ld a,(0e051h)		;8569   ; lo que hay abajo: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	jr segun_lo_que_haya		;856c
cabe_a_la_derecha:
	ld b,a			;856e
	ld a,(0e053h)		;856f   ; lo que hay a la derecha: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	jr segun_lo_que_haya		;8572
cabe_arriba:
	ld b,a			;8574
	ld a,(0e050h)		;8575   ; lo que hay arriba: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
segun_lo_que_haya:
	cp 000h		;8578   ; ¿calle?
	jr z,apunta_la_direccion		;857a
	cp 001h		;857c   ; ¿un tunel?
	jr z,se_mete_en_el_tunel		;857e
	jp se_para		;8580
apunta_la_direccion:
	ld a,(0e014h)		;8583   ; hacia donde va el coche: 0, arriba; 1, derecha; 2, abajo; 3, izquierda; FFh, parado
	cp b			;8586
	call nz,llama_mal_a_la_BIOS		;8587   ; Llama a la BIOS; no hace nada que se note
	ld a,b			;858a
	ld (0e014h),a		;858b   ; hacia donde va el coche: 0, arriba; 1, derecha; 2, abajo; 3, izquierda; FFh, parado
	ret			;858e
se_mete_en_el_tunel:
	ld a,000h		;858f   ; no se le ve
	ld (0e015h),a		;8591   ; el color del coche: 6, rojo; 0, va por debajo de un puente
	ld a,005h		;8594   ; cinco pasos por debajo
	ld (0e057h),a		;8596   ; lo que le queda al coche de tunel
	jr apunta_la_direccion		;8599
se_para:
	ld a,0ffh		;859b
	ld (0e014h),a		;859d   ; hacia donde va el coche: 0, arriba; 1, derecha; 2, abajo; 3, izquierda; FFh, parado
	ret			;85a0
llama_mal_a_la_BIOS:		; Salta a 003Dh, en mitad de la entrada INITIO: acaba en INIFNK, que deja las teclas de funcion como de fabrica
	exx			;85a1
	push af			;85a2
	call 0003dh		;85a3   ; queria ser 003Eh, o 003Bh
	pop af			;85a6
	exx			;85a7
	ret			;85a8
reposta_o_gasta:		; Las dos gasolineras estan en (8, 25) y (86, 25)
	ld a,(0e012h)		;85a9   ; el coche: su columna en el mapa
	cp 008h		;85ac
	jr nz,mira_la_otra_gasolinera		;85ae
	ld a,(0e013h)		;85b0   ; el coche: su fila en el mapa
	cp 019h		;85b3
	jr nz,mira_la_otra_gasolinera		;85b5
echa_gasolina:
	ld de,0000ah		;85b7   ; diez por paso
	ld hl,(0e20dh)		;85ba   ; la gasolina
	ld a,h			;85bd
	cp 005h		;85be   ; hasta 1.280
	jp nc,mueve_el_coche		;85c0
	add hl,de			;85c3
	ld (0e20dh),hl		;85c4   ; la gasolina
	ld de,096fbh		;85c7   ; ruido de repostar
	ld (0e320h),de		;85ca   ; la pila de la voz B de la musica
	ld de,0e320h		;85ce   ; la pila de la voz B de la musica
	ld a,002h		;85d1
	call empieza_a_tocar		;85d3   ; A, que voces; HL, DE y BC, donde estan sus datos
	jp mueve_el_coche		;85d6
mira_la_otra_gasolinera:
	ld a,(0e012h)		;85d9   ; el coche: su columna en el mapa
	cp 056h		;85dc
	jr nz,gasta		;85de   ; Dos por paso, tambien parado
	ld a,(0e013h)		;85e0   ; el coche: su fila en el mapa
	cp 019h		;85e3
	jr nz,gasta		;85e5   ; Dos por paso, tambien parado
	jp echa_gasolina		;85e7
gasta:		; Dos por paso, tambien parado
	ld hl,(0e20dh)		;85ea   ; la gasolina
	dec hl			;85ed
	dec hl			;85ee
	ld (0e20dh),hl		;85ef   ; la gasolina
mueve_el_coche:
	ld a,(0e014h)		;85f2   ; hacia donde va el coche: 0, arriba; 1, derecha; 2, abajo; 3, izquierda; FFh, parado
	cp 000h		;85f5   ; ¿arriba?
	jr z,un_paso_arriba		;85f7
	cp 001h		;85f9   ; ¿a la derecha?
	jr z,un_paso_a_la_derecha		;85fb
	cp 002h		;85fd   ; ¿abajo?
	jr z,un_paso_abajo		;85ff
	cp 003h		;8601   ; ¿a la izquierda?
	jr z,un_paso_a_la_izquierda		;8603
	ret			;8605
un_paso_arriba:
	ld hl,0e013h		;8606   ; el coche: su fila en el mapa
	dec (hl)			;8609   ; el coche: su fila en el mapa
	jr corre_la_ventana		;860a   ; El coche, en el centro, menos en los bordes de la ciudad
un_paso_a_la_derecha:
	ld hl,0e012h		;860c   ; el coche: su columna en el mapa
	inc (hl)			;860f   ; el coche: su columna en el mapa
	jr corre_la_ventana		;8610   ; El coche, en el centro, menos en los bordes de la ciudad
un_paso_abajo:
	ld hl,0e013h		;8612   ; el coche: su fila en el mapa
	inc (hl)			;8615   ; el coche: su fila en el mapa
	jr corre_la_ventana		;8616   ; El coche, en el centro, menos en los bordes de la ciudad
un_paso_a_la_izquierda:
	ld hl,0e012h		;8618   ; el coche: su columna en el mapa
	dec (hl)			;861b   ; el coche: su columna en el mapa
corre_la_ventana:		; El coche, en el centro, menos en los bordes de la ciudad
	ld a,(0e012h)		;861c   ; el coche: su columna en el mapa
	sub 00ch		;861f   ; media ventana
	ld (0e010h),a		;8621   ; la primera columna del mapa que se ve
	ld a,(0e013h)		;8624   ; el coche: su fila en el mapa
	sub 00ch		;8627
	ld (0e011h),a		;8629   ; la primera fila del mapa que se ve
	ld a,(0e012h)		;862c   ; el coche: su columna en el mapa
	cp 00ch		;862f
	jr nc,tope_de_la_derecha		;8631
	ld a,000h		;8633
	ld (0e010h),a		;8635   ; la primera columna del mapa que se ve
	jp corre_las_filas		;8638
tope_de_la_derecha:
	cp 054h		;863b
	jr c,corre_las_filas		;863d
	ld a,048h		;863f   ; 72: lo mas a la derecha que llega
	ld (0e010h),a		;8641   ; la primera columna del mapa que se ve
corre_las_filas:
	ld a,(0e013h)		;8644   ; el coche: su fila en el mapa
	cp 00ch		;8647
	jr nc,tope_de_abajo		;8649
	ld a,000h		;864b
	ld (0e011h),a		;864d   ; la primera fila del mapa que se ve
	jp suma_el_paso		;8650   ; Cada paso, diez puntos, aunque no se mueva
tope_de_abajo:
	cp 03ch		;8653
	jr c,suma_el_paso		;8655   ; Cada paso, diez puntos, aunque no se mueva
	ld a,030h		;8657   ; 48: lo mas abajo
	ld (0e011h),a		;8659   ; la primera fila del mapa que se ve
suma_el_paso:		; Cada paso, diez puntos; parado, ninguno
	ld hl,(0e200h)		;865c   ; los puntos
	inc hl			;865f
	ld (0e200h),hl		;8660   ; los puntos
	ld de,(0e202h)		;8663   ; el record
	call 00020h		;8667   ; BIOS DCOMPR - Compares HL with DE | compara HL con DE
	jp c,pinta_el_coche		;866a
	ld (0e202h),hl		;866d   ; el record
pinta_el_coche:
	ld a,(0e014h)		;8670   ; hacia donde va el coche: 0, arriba; 1, derecha; 2, abajo; 3, izquierda; FFh, parado
	sla a		;8673   ; cuatro caracteres por dibujo
	sla a		;8675
	ld hl,03b00h		;8677   ; el dibujo del sprite 24
	inc hl			;867a
	inc hl			;867b
	call 0004dh		;867c   ; BIOS WRTVRM - Writes data in VRAM
	ld de,00003h		;867f
	ld a,(0e015h)		;8682   ; el color del coche: 6, rojo; 0, va por debajo de un puente
	ld hl,03b00h		;8685   ; el dibujo del sprite 24
	add hl,de			;8688
	call 0004dh		;8689   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(0e010h)		;868c   ; la primera columna del mapa que se ve
	ld b,a			;868f
	ld a,(0e011h)		;8690   ; la primera fila del mapa que se ve
	ld c,a			;8693
	ld a,(0e012h)		;8694   ; el coche: su columna en el mapa
	sub b			;8697
	sla a		;8698
	sla a		;869a
	sla a		;869c
	ld b,a			;869e
	ld a,(0e013h)		;869f   ; el coche: su fila en el mapa
	sub c			;86a2
	sla a		;86a3
	sla a		;86a5
	sla a		;86a7
	ld c,a			;86a9
	ld hl,03b00h		;86aa   ; el dibujo del sprite 24
	ld a,c			;86ad
	call 0004dh		;86ae   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;86b1
	ld a,b			;86b2
	call 0004dh		;86b3   ; BIOS WRTVRM - Writes data in VRAM
	ret			;86b6
pinta_el_punto_del_coche:		; en el plano, a la mitad de tamano
	ld a,(0e012h)		;86b7   ; el coche: su columna en el mapa
	srl a		;86ba   ; dos caracteres por punto
	add a,0c8h		;86bc
	ld hl,03b40h		;86be   ; el dibujo del sprite 26
	inc hl			;86c1
	call 0004dh		;86c2   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(0e013h)		;86c5   ; el coche: su fila en el mapa
	srl a		;86c8
	add a,068h		;86ca
	ld hl,03b40h		;86cc   ; el dibujo del sprite 26
	call 0004dh		;86cf   ; BIOS WRTVRM - Writes data in VRAM
	ret			;86d2
pinta_la_ventana:		; 24 filas de 24 caracteres, directas del mapa
	ld hl,0a4cah		;86d3
	ld de,00060h		;86d6   ; 96 caracteres por fila
	and a			;86d9
	sbc hl,de		;86da
	ld a,(0e011h)		;86dc   ; la primera fila del mapa que se ve
	ld b,a			;86df
	inc b			;86e0
busca_la_fila:
	add hl,de			;86e1
	djnz busca_la_fila		;86e2
	ld a,(0e010h)		;86e4   ; la primera columna del mapa que se ve
	ld e,a			;86e7
	ld d,000h		;86e8
	add hl,de			;86ea
	ld de,03800h		;86eb
	ld a,018h		;86ee
otra_fila_de_la_ventana:
	ld bc,00018h		;86f0   ; 24 caracteres
	push de			;86f3
	push hl			;86f4
	push af			;86f5
	call 0005ch		;86f6   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop af			;86f9
	pop hl			;86fa
	pop de			;86fb
	ld bc,00060h		;86fc   ; la fila siguiente del mapa
	add hl,bc			;86ff
	ld bc,00020h		;8700   ; y la de la pantalla
	ex de,hl			;8703
	add hl,bc			;8704
	ex de,hl			;8705
	dec a			;8706
	jr nz,otra_fila_de_la_ventana		;8707
	ret			;8709

; ----------------------------------------------------------------------
; ===== POR DONDE SE PUEDE IR =====
; ----------------------------------------------------------------------
mira_alrededor:		; de la columna B, fila C: arriba, abajo y a los lados, segun los caracteres del mapa
	push af			;870a
	ld hl,0a4cah		;870b
	ld de,00060h		;870e   ; 96 caracteres por fila
	and a			;8711
	sbc hl,de		;8712
	inc c			;8714
busca_la_fila_2:
	add hl,de			;8715
	dec c			;8716
	jr nz,busca_la_fila_2		;8717
	ld c,b			;8719
	ld a,000h		;871a
	ld b,a			;871c
	add hl,bc			;871d
	push hl			;871e
	pop hl			;871f
	pop af			;8720
	push hl			;8721
	push af			;8722
	and a			;8723
	ld de,00060h		;8724
	sbc hl,de		;8727
	ld a,(hl)			;8729   ; lo que hay una fila mas arriba
	inc hl			;872a
	ld b,(hl)			;872b   ; y su vecino: el coche ocupa dos
	cp 028h		;872c   ; ¿la boca de un tunel, por arriba?
	jr z,tunel_arriba		;872e
	cp 02ah		;8730   ; ¿la boca, por abajo?
	jr z,boca_arriba		;8732
	cp 016h		;8734   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_arriba		;8736
	cp 017h		;8738   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_arriba		;873a
	cp 018h		;873c   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_arriba		;873e
	cp 01ch		;8740   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_arriba		;8742
	cp 01fh		;8744   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_arriba		;8746
	cp 01dh		;8748   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_arriba		;874a
	cp 019h		;874c   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_arriba		;874e
	cp 020h		;8750   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_arriba		;8752
cerrado_arriba:
	ld a,0ffh		;8754
	ld (0e050h),a		;8756   ; lo que hay arriba: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	jr mira_abajo		;8759
mira_el_otro_arriba:
	ld a,b			;875b
	cp 016h		;875c   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_arriba		;875e
	cp 017h		;8760   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_arriba		;8762
	cp 018h		;8764   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_arriba		;8766
	cp 01ch		;8768   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_arriba		;876a
	cp 01fh		;876c   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_arriba		;876e
	cp 01dh		;8770   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_arriba		;8772
	cp 019h		;8774   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_arriba		;8776
	cp 020h		;8778   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_arriba		;877a
	jp cerrado_arriba		;877c
calle_arriba:
	ld a,000h		;877f
	ld (0e050h),a		;8781   ; lo que hay arriba: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	jr mira_abajo		;8784
tunel_arriba:
	ld a,001h		;8786
	ld (0e050h),a		;8788   ; lo que hay arriba: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	jr mira_abajo		;878b
boca_arriba:
	ld a,002h		;878d
	ld (0e050h),a		;878f   ; lo que hay arriba: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
mira_abajo:
	pop af			;8792
	pop hl			;8793
	push hl			;8794
	push af			;8795
	ld de,000c0h		;8796   ; dos filas mas abajo: el coche ocupa dos
	add hl,de			;8799
	ld a,(hl)			;879a
	inc hl			;879b
	ld b,(hl)			;879c
	cp 02ah		;879d   ; ¿la boca, por abajo?
	jr z,tunel_abajo		;879f
	cp 028h		;87a1   ; ¿la boca de un tunel, por arriba?
	jr z,boca_abajo		;87a3
	cp 016h		;87a5   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_abajo		;87a7
	cp 017h		;87a9   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_abajo		;87ab
	cp 018h		;87ad   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_abajo		;87af
	cp 01ch		;87b1   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_abajo		;87b3
	cp 01fh		;87b5   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_abajo		;87b7
	cp 019h		;87b9   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_abajo		;87bb
	cp 01dh		;87bd   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_abajo		;87bf
cerrado_abajo:
	ld a,0ffh		;87c1
	ld (0e051h),a		;87c3   ; lo que hay abajo: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	jr mira_a_la_izquierda		;87c6
mira_el_otro_abajo:
	ld a,b			;87c8
	cp 016h		;87c9   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_abajo		;87cb
	cp 017h		;87cd   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_abajo		;87cf
	cp 018h		;87d1   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_abajo		;87d3
	cp 01ch		;87d5   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_abajo		;87d7
	cp 01fh		;87d9   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_abajo		;87db
	cp 019h		;87dd   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_abajo		;87df
	cp 01dh		;87e1   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_abajo		;87e3
	jp cerrado_abajo		;87e5
calle_abajo:
	ld a,000h		;87e8
	ld (0e051h),a		;87ea   ; lo que hay abajo: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	jr mira_a_la_izquierda		;87ed
tunel_abajo:
	ld a,001h		;87ef
	ld (0e051h),a		;87f1   ; lo que hay abajo: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	jr mira_a_la_izquierda		;87f4
boca_abajo:
	ld a,002h		;87f6
	ld (0e051h),a		;87f8   ; lo que hay abajo: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
mira_a_la_izquierda:
	pop af			;87fb
	pop hl			;87fc
	push hl			;87fd
	push af			;87fe
	dec hl			;87ff
	ld a,(hl)			;8800   ; lo que hay a la izquierda
	ld de,00060h		;8801
	add hl,de			;8804
	ld b,(hl)			;8805   ; y debajo
	cp 02bh		;8806   ; ¿la boca, por la derecha?
	jr z,tunel_a_la_izquierda		;8808
	cp 029h		;880a   ; ¿la boca, por la izquierda?
	jr z,boca_a_la_izquierda		;880c
	cp 019h		;880e   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_a_la_izquierda		;8810
	cp 01ah		;8812   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_a_la_izquierda		;8814
	cp 017h		;8816   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_a_la_izquierda		;8818
	cp 01bh		;881a   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_a_la_izquierda		;881c
	cp 023h		;881e   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_a_la_izquierda		;8820
	cp 01dh		;8822   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_a_la_izquierda		;8824
	cp 016h		;8826   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_a_la_izquierda		;8828
	cp 000h		;882a   ; ¿calle sin nada?
	jr z,mira_el_otro_a_la_izquierda		;882c
cerrado_a_la_izquierda:
	ld a,0ffh		;882e
	ld (0e052h),a		;8830   ; lo que hay a la izquierda: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	jr mira_a_la_derecha		;8833
mira_el_otro_a_la_izquierda:
	ld a,b			;8835
	cp 019h		;8836   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_a_la_izquierda		;8838
	cp 01ah		;883a   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_a_la_izquierda		;883c
	cp 017h		;883e   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_a_la_izquierda		;8840
	cp 01bh		;8842   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_a_la_izquierda		;8844
	cp 023h		;8846   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_a_la_izquierda		;8848
	cp 01dh		;884a   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_a_la_izquierda		;884c
	cp 016h		;884e   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_a_la_izquierda		;8850
	cp 000h		;8852   ; ¿calle sin nada?
	jr z,calle_a_la_izquierda		;8854
	jp cerrado_a_la_izquierda		;8856
calle_a_la_izquierda:
	ld a,000h		;8859
	ld (0e052h),a		;885b   ; lo que hay a la izquierda: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	jr mira_a_la_derecha		;885e
tunel_a_la_izquierda:
	ld a,001h		;8860
	ld (0e052h),a		;8862   ; lo que hay a la izquierda: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	jr mira_a_la_derecha		;8865
boca_a_la_izquierda:
	ld a,002h		;8867
	ld (0e052h),a		;8869   ; lo que hay a la izquierda: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
mira_a_la_derecha:
	pop af			;886c
	pop hl			;886d
	inc hl			;886e
	inc hl			;886f
	ld a,(hl)			;8870   ; lo que hay a la derecha
	ld de,00060h		;8871
	add hl,de			;8874
	ld b,(hl)			;8875
	cp 029h		;8876   ; ¿la boca, por la izquierda?
	jr z,tunel_a_la_derecha		;8878
	cp 02bh		;887a   ; ¿la boca, por la derecha?
	jr z,boca_a_la_derecha		;887c
	cp 01ah		;887e   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_a_la_derecha		;8880
	cp 019h		;8882   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_a_la_derecha		;8884
	cp 017h		;8886   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_a_la_derecha		;8888
	cp 01bh		;888a   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_a_la_derecha		;888c
	cp 023h		;888e   ; ¿uno de los bordes que dejan pasar?
	jr z,mira_el_otro_a_la_derecha		;8890
cerrado_a_la_derecha:
	ld a,0ffh		;8892
	ld (0e053h),a		;8894   ; lo que hay a la derecha: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	jr ya_esta		;8897
mira_el_otro_a_la_derecha:
	ld a,b			;8899
	cp 01ah		;889a   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_a_la_derecha		;889c
	cp 019h		;889e   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_a_la_derecha		;88a0
	cp 017h		;88a2   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_a_la_derecha		;88a4
	cp 01bh		;88a6   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_a_la_derecha		;88a8
	cp 023h		;88aa   ; ¿uno de los bordes que dejan pasar?
	jr z,calle_a_la_derecha		;88ac
	jp cerrado_a_la_derecha		;88ae
calle_a_la_derecha:
	ld a,000h		;88b1
	ld (0e053h),a		;88b3   ; lo que hay a la derecha: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	jr ya_esta		;88b6
tunel_a_la_derecha:
	ld a,001h		;88b8
	ld (0e053h),a		;88ba   ; lo que hay a la derecha: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	jr ya_esta		;88bd
boca_a_la_derecha:
	ld a,002h		;88bf
	ld (0e053h),a		;88c1   ; lo que hay a la derecha: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
ya_esta:
	ret			;88c4

; ----------------------------------------------------------------------
; ===== LOS PERSEGUIDORES =====
; ----------------------------------------------------------------------
mueve_a_un_perseguidor:		; A, cual
	cp 000h		;88c5   ; ¿el primero?
	jp z,el_primero		;88c7
	cp 001h		;88ca   ; ¿el segundo?
	jp z,el_segundo		;88cc
	cp 002h		;88cf   ; ¿el tercero?
	jp z,el_tercero		;88d1
	ret			;88d4
el_primero:
	ld ix,0e016h		;88d5   ; el primer perseguidor: columna, fila, direccion, color y lo que le queda de tunel
	jr mira_si_va_por_debajo		;88d9
el_segundo:
	ld ix,0e020h		;88db   ; el segundo perseguidor: lo mismo
	jr mira_si_va_por_debajo		;88df
el_tercero:
	ld ix,0e030h		;88e1   ; el tercer perseguidor: lo mismo
mira_si_va_por_debajo:
	ld a,(ix+004h)		;88e5   ; el perseguidor: lo que le queda de tunel
	cp 000h		;88e8
	jr z,elige_por_donde		;88ea   ; Si puede, sigue; en los cruces, va hacia el coche
	dec a			;88ec
	ld (ix+004h),a		;88ed   ; el perseguidor: lo que le queda de tunel
	jr nz,sigue_recto		;88f0
	ld a,011h		;88f2   ; otra vez a la vista
	ld (ix+003h),a		;88f4   ; el perseguidor: su color: 0, va por debajo
sigue_recto:
	ld a,(ix+002h)		;88f7   ; el perseguidor: hacia donde va
	cp 000h		;88fa
	jr z,sube		;88fc
	cp 001h		;88fe
	jr z,a_la_derecha		;8900
	cp 002h		;8902
	jr z,baja		;8904
	dec (ix+000h)		;8906   ; el perseguidor: su columna
	ret			;8909
baja:
	inc (ix+001h)		;890a   ; el perseguidor: su fila
	ret			;890d
a_la_derecha:
	inc (ix+000h)		;890e   ; el perseguidor: su columna
	ret			;8911
sube:
	dec (ix+001h)		;8912   ; el perseguidor: su fila
	ret			;8915
elige_por_donde:		; Si puede, sigue; en los cruces, va hacia el coche
	ld a,(ix+002h)		;8916   ; el perseguidor: hacia donde va
	cp 000h		;8919
	jp z,iba_hacia_arriba		;891b
	cp 001h		;891e
	jp z,iba_a_la_derecha		;8920
	cp 002h		;8923
	jp z,iba_hacia_abajo		;8925
	ld a,0ffh		;8928
	ld (0e053h),a		;892a   ; lo que hay a la derecha: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	ld a,(0e052h)		;892d   ; lo que hay a la izquierda: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 0ffh		;8930   ; ¿no se pasa?
	jp z,donde_esta_el_coche		;8932   ; En que cuarto lo tiene, y a que lado esta mas lejos
	cp 002h		;8935   ; ¿la otra boca?
	jp z,donde_esta_el_coche		;8937   ; En que cuarto lo tiene, y a que lado esta mas lejos
	ld a,(0e050h)		;893a   ; lo que hay arriba: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 000h		;893d   ; ¿calle?
	jp z,donde_esta_el_coche		;893f   ; En que cuarto lo tiene, y a que lado esta mas lejos
	cp 001h		;8942   ; ¿un tunel?
	jp z,donde_esta_el_coche		;8944   ; En que cuarto lo tiene, y a que lado esta mas lejos
	ld a,(0e051h)		;8947   ; lo que hay abajo: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 000h		;894a   ; ¿calle?
	jp z,donde_esta_el_coche		;894c   ; En que cuarto lo tiene, y a que lado esta mas lejos
	cp 001h		;894f   ; ¿un tunel?
	jp z,donde_esta_el_coche		;8951   ; En que cuarto lo tiene, y a que lado esta mas lejos
	ld a,(0e052h)		;8954   ; lo que hay a la izquierda: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 000h		;8957   ; ¿calle?
	jr z,sigue_a_la_izquierda		;8959
se_mete_en_un_tunel_por_la_izquierda:
	ld a,000h		;895b
	ld (ix+003h),a		;895d   ; el perseguidor: su color: 0, va por debajo
	ld a,004h		;8960
	ld (ix+004h),a		;8962   ; el perseguidor: lo que le queda de tunel
sigue_a_la_izquierda:
	dec (ix+000h)		;8965   ; el perseguidor: su columna
	ret			;8968
iba_hacia_abajo:
	ld a,0ffh		;8969
	ld (0e050h),a		;896b   ; lo que hay arriba: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	ld a,(0e051h)		;896e   ; lo que hay abajo: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 0ffh		;8971   ; ¿no se pasa?
	jp z,donde_esta_el_coche		;8973   ; En que cuarto lo tiene, y a que lado esta mas lejos
	cp 002h		;8976   ; ¿la otra boca?
	jp z,donde_esta_el_coche		;8978   ; En que cuarto lo tiene, y a que lado esta mas lejos
	ld a,(0e052h)		;897b   ; lo que hay a la izquierda: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 000h		;897e   ; ¿calle?
	jp z,donde_esta_el_coche		;8980   ; En que cuarto lo tiene, y a que lado esta mas lejos
	cp 001h		;8983   ; ¿un tunel?
	jp z,donde_esta_el_coche		;8985   ; En que cuarto lo tiene, y a que lado esta mas lejos
	ld a,(0e053h)		;8988   ; lo que hay a la derecha: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 000h		;898b   ; ¿calle?
	jp z,donde_esta_el_coche		;898d   ; En que cuarto lo tiene, y a que lado esta mas lejos
	cp 001h		;8990   ; ¿un tunel?
	jp z,donde_esta_el_coche		;8992   ; En que cuarto lo tiene, y a que lado esta mas lejos
	ld a,(0e051h)		;8995   ; lo que hay abajo: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 000h		;8998   ; ¿calle?
	jr z,sigue_hacia_abajo		;899a
se_mete_en_un_tunel_por_abajo:
	ld a,000h		;899c
	ld (ix+003h),a		;899e   ; el perseguidor: su color: 0, va por debajo
	ld a,004h		;89a1
	ld (ix+004h),a		;89a3   ; el perseguidor: lo que le queda de tunel
sigue_hacia_abajo:
	inc (ix+001h)		;89a6   ; el perseguidor: su fila
	ret			;89a9
iba_a_la_derecha:
	ld a,0ffh		;89aa
	ld (0e052h),a		;89ac   ; lo que hay a la izquierda: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	ld a,(0e053h)		;89af   ; lo que hay a la derecha: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 0ffh		;89b2   ; ¿no se pasa?
	jp z,donde_esta_el_coche		;89b4   ; En que cuarto lo tiene, y a que lado esta mas lejos
	cp 002h		;89b7   ; ¿la otra boca?
	jp z,donde_esta_el_coche		;89b9   ; En que cuarto lo tiene, y a que lado esta mas lejos
	ld a,(0e050h)		;89bc   ; lo que hay arriba: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 000h		;89bf   ; ¿calle?
	jp z,donde_esta_el_coche		;89c1   ; En que cuarto lo tiene, y a que lado esta mas lejos
	cp 001h		;89c4   ; ¿un tunel?
	jp z,donde_esta_el_coche		;89c6   ; En que cuarto lo tiene, y a que lado esta mas lejos
	ld a,(0e051h)		;89c9   ; lo que hay abajo: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 000h		;89cc   ; ¿calle?
	jp z,donde_esta_el_coche		;89ce   ; En que cuarto lo tiene, y a que lado esta mas lejos
	cp 001h		;89d1   ; ¿un tunel?
	jp z,donde_esta_el_coche		;89d3   ; En que cuarto lo tiene, y a que lado esta mas lejos
	ld a,(0e053h)		;89d6   ; lo que hay a la derecha: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 000h		;89d9   ; ¿calle?
	jr z,sigue_a_la_derecha		;89db
se_mete_en_un_tunel_por_la_derecha:
	ld a,000h		;89dd
	ld (ix+003h),a		;89df   ; el perseguidor: su color: 0, va por debajo
	ld a,004h		;89e2
	ld (ix+004h),a		;89e4   ; el perseguidor: lo que le queda de tunel
sigue_a_la_derecha:
	inc (ix+000h)		;89e7   ; el perseguidor: su columna
	ret			;89ea
iba_hacia_arriba:
	ld a,0ffh		;89eb
	ld (0e051h),a		;89ed   ; lo que hay abajo: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	ld a,(0e050h)		;89f0   ; lo que hay arriba: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 0ffh		;89f3   ; ¿no se pasa?
	jp z,donde_esta_el_coche		;89f5   ; En que cuarto lo tiene, y a que lado esta mas lejos
	cp 002h		;89f8   ; ¿la otra boca?
	jp z,donde_esta_el_coche		;89fa   ; En que cuarto lo tiene, y a que lado esta mas lejos
	ld a,(0e053h)		;89fd   ; lo que hay a la derecha: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 000h		;8a00   ; ¿calle?
	jp z,donde_esta_el_coche		;8a02   ; En que cuarto lo tiene, y a que lado esta mas lejos
	cp 001h		;8a05   ; ¿un tunel?
	jp z,donde_esta_el_coche		;8a07   ; En que cuarto lo tiene, y a que lado esta mas lejos
	ld a,(0e052h)		;8a0a   ; lo que hay a la izquierda: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 000h		;8a0d   ; ¿calle?
	jp z,donde_esta_el_coche		;8a0f   ; En que cuarto lo tiene, y a que lado esta mas lejos
	cp 001h		;8a12   ; ¿un tunel?
	jp z,donde_esta_el_coche		;8a14   ; En que cuarto lo tiene, y a que lado esta mas lejos
	ld a,(0e050h)		;8a17   ; lo que hay arriba: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 000h		;8a1a   ; ¿calle?
	jp z,sigue_hacia_arriba		;8a1c
se_mete_en_un_tunel_por_arriba:
	ld a,000h		;8a1f
	ld (ix+003h),a		;8a21   ; el perseguidor: su color: 0, va por debajo
	ld a,004h		;8a24
	ld (ix+004h),a		;8a26   ; el perseguidor: lo que le queda de tunel
sigue_hacia_arriba:
	dec (ix+001h)		;8a29   ; el perseguidor: su fila
	ret			;8a2c
donde_esta_el_coche:		; En que cuarto lo tiene, y a que lado esta mas lejos
	ld a,(0e012h)		;8a2d   ; el coche: su columna en el mapa
	ld b,a			;8a30
	ld a,(0e013h)		;8a31   ; el coche: su fila en el mapa
	ld c,a			;8a34
	ld a,(ix+000h)		;8a35   ; el perseguidor: su columna
	cp b			;8a38   ; ¿esta mas a la izquierda que el coche?
	jp c,lo_tiene_a_la_derecha		;8a39
	ld a,(ix+001h)		;8a3c   ; el perseguidor: su fila
	cp c			;8a3f   ; ¿esta mas arriba?
	jp c,abajo_a_la_izquierda		;8a40
	ld a,004h		;8a43
	jp segun_el_cuarto		;8a45
lo_tiene_a_la_derecha:
	ld a,(ix+001h)		;8a48   ; el perseguidor: su fila
	cp c			;8a4b
	jp c,abajo_a_la_derecha		;8a4c
	ld a,001h		;8a4f
	jp segun_el_cuarto		;8a51
abajo_a_la_izquierda:
	ld a,003h		;8a54
	jp segun_el_cuarto		;8a56
abajo_a_la_derecha:
	ld a,002h		;8a59
segun_el_cuarto:
	cp 001h		;8a5b
	jp z,cuarto_1		;8a5d
	cp 002h		;8a60
	jp z,cuarto_2		;8a62
	cp 003h		;8a65
	jp z,cuarto_3		;8a67
	ld a,(ix+000h)		;8a6a   ; el perseguidor: su columna
	sub b			;8a6d
	ld d,a			;8a6e
	ld a,(ix+001h)		;8a6f   ; el perseguidor: su fila
	sub c			;8a72
	sub d			;8a73   ; ¿mas lejos de lado que de alto?
	jp c,mas_lejos_a_la_izquierda		;8a74
	ld a,000h		;8a77
	jp prueba_esa_direccion		;8a79   ; si no hay paso, la siguiente: izquierda, abajo, derecha y arriba
mas_lejos_a_la_izquierda:
	ld a,003h		;8a7c
	jp prueba_esa_direccion		;8a7e   ; si no hay paso, la siguiente: izquierda, abajo, derecha y arriba
cuarto_3:
	ld a,(ix+000h)		;8a81   ; el perseguidor: su columna
	sub b			;8a84
	ld d,a			;8a85
	ld a,(ix+001h)		;8a86   ; el perseguidor: su fila
	ld e,a			;8a89
	ld a,c			;8a8a
	sub e			;8a8b
	sub d			;8a8c
	jp c,mas_a_la_izquierda_3		;8a8d
	ld a,002h		;8a90
	jp prueba_esa_direccion		;8a92   ; si no hay paso, la siguiente: izquierda, abajo, derecha y arriba
mas_a_la_izquierda_3:
	ld a,003h		;8a95
	jp prueba_esa_direccion		;8a97   ; si no hay paso, la siguiente: izquierda, abajo, derecha y arriba
cuarto_2:
	ld a,(ix+000h)		;8a9a   ; el perseguidor: su columna
	ld d,a			;8a9d
	ld a,b			;8a9e
	sub d			;8a9f
	ld d,a			;8aa0
	ld a,(ix+001h)		;8aa1   ; el perseguidor: su fila
	ld e,a			;8aa4
	ld a,c			;8aa5
	sub e			;8aa6
	sub d			;8aa7
	jp c,mas_a_la_derecha_2		;8aa8
	ld a,002h		;8aab
	jp prueba_esa_direccion		;8aad   ; si no hay paso, la siguiente: izquierda, abajo, derecha y arriba
mas_a_la_derecha_2:
	ld a,001h		;8ab0
	jp prueba_esa_direccion		;8ab2   ; si no hay paso, la siguiente: izquierda, abajo, derecha y arriba
cuarto_1:
	ld a,(ix+000h)		;8ab5   ; el perseguidor: su columna
	ld d,a			;8ab8
	ld a,b			;8ab9
	sub d			;8aba
	ld d,a			;8abb
	ld a,(ix+001h)		;8abc   ; el perseguidor: su fila
	sub c			;8abf
	sub d			;8ac0
	jp c,mas_a_la_derecha_1		;8ac1
	ld a,000h		;8ac4
	jp prueba_esa_direccion		;8ac6   ; si no hay paso, la siguiente: izquierda, abajo, derecha y arriba
mas_a_la_derecha_1:
	ld a,001h		;8ac9
prueba_esa_direccion:		; si no hay paso, la siguiente: izquierda, abajo, derecha y arriba
	cp 000h		;8acb   ; arriba
	jp z,prueba_arriba		;8acd
	cp 001h		;8ad0   ; a la derecha
	jp z,prueba_la_derecha		;8ad2
	cp 002h		;8ad5   ; abajo
	jp z,prueba_abajo		;8ad7
	jp prueba_la_izquierda		;8ada
prueba_la_izquierda:
	ld a,(0e052h)		;8add   ; lo que hay a la izquierda: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 0ffh		;8ae0   ; ¿no se pasa?
	jp z,prueba_abajo		;8ae2
	cp 002h		;8ae5   ; ¿la otra boca?
	jp z,prueba_abajo		;8ae7
	cp 001h		;8aea   ; ¿un tunel?
	jp z,tunel_por_la_izquierda		;8aec
	ld a,003h		;8aef
	jp da_el_paso		;8af1
tunel_por_la_izquierda:
	ld a,003h		;8af4
	ld (ix+002h),a		;8af6   ; el perseguidor: hacia donde va
	jp se_mete_en_un_tunel_por_la_izquierda		;8af9
prueba_abajo:
	ld a,(0e051h)		;8afc   ; lo que hay abajo: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 0ffh		;8aff   ; ¿no se pasa?
	jp z,prueba_la_derecha		;8b01
	cp 002h		;8b04   ; ¿la otra boca?
	jp z,prueba_la_derecha		;8b06
	cp 001h		;8b09   ; ¿un tunel?
	jp z,tunel_por_abajo		;8b0b
	ld a,002h		;8b0e
	jp da_el_paso		;8b10
tunel_por_abajo:
	ld a,002h		;8b13
	ld (ix+002h),a		;8b15   ; el perseguidor: hacia donde va
	jp se_mete_en_un_tunel_por_abajo		;8b18
prueba_la_derecha:
	ld a,(0e053h)		;8b1b   ; lo que hay a la derecha: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 0ffh		;8b1e   ; ¿no se pasa?
	jp z,prueba_arriba		;8b20
	cp 002h		;8b23   ; ¿la otra boca?
	jp z,prueba_arriba		;8b25
	cp 001h		;8b28   ; ¿un tunel?
	jp z,tunel_por_la_derecha		;8b2a
	ld a,001h		;8b2d
	jp da_el_paso		;8b2f
tunel_por_la_derecha:
	ld a,001h		;8b32
	ld (ix+002h),a		;8b34   ; el perseguidor: hacia donde va
	jp se_mete_en_un_tunel_por_la_derecha		;8b37
prueba_arriba:
	ld a,(0e050h)		;8b3a   ; lo que hay arriba: 0, calle; 1, un tunel; 2, la boca por el otro lado; FFh, no se pasa
	cp 0ffh		;8b3d   ; ¿no se pasa?
	jp z,prueba_la_izquierda		;8b3f
	cp 002h		;8b42   ; ¿la otra boca?
	jp z,prueba_la_izquierda		;8b44
	cp 001h		;8b47   ; ¿un tunel?
	jp z,tunel_por_arriba		;8b49
	ld a,000h		;8b4c
	jp da_el_paso		;8b4e
tunel_por_arriba:
	ld a,000h		;8b51
	ld (ix+002h),a		;8b53   ; el perseguidor: hacia donde va
	jp se_mete_en_un_tunel_por_arriba		;8b56
da_el_paso:
	ld (ix+002h),a		;8b59   ; el perseguidor: hacia donde va
	cp 000h		;8b5c
	jr z,paso_arriba		;8b5e
	cp 001h		;8b60
	jr z,paso_a_la_derecha		;8b62
	cp 002h		;8b64
	jr z,paso_abajo		;8b66
	dec (ix+000h)		;8b68   ; el perseguidor: su columna
	ret			;8b6b
paso_abajo:
	inc (ix+001h)		;8b6c   ; el perseguidor: su fila
	ret			;8b6f
paso_a_la_derecha:
	inc (ix+000h)		;8b70   ; el perseguidor: su columna
	ret			;8b73
paso_arriba:
	dec (ix+001h)		;8b74   ; el perseguidor: su fila
	ret			;8b77
pinta_a_un_perseguidor:		; si cae dentro de la ventana
	cp 000h		;8b78
	jr z,pinta_el_primero		;8b7a
	cp 001h		;8b7c
	jr z,pinta_el_segundo		;8b7e
	ld ix,0e030h		;8b80   ; el tercer perseguidor: lo mismo
	ld hl,03b30h		;8b84   ; el dibujo del sprite 25
	ld d,030h		;8b87
	jr esta_a_la_vista		;8b89
pinta_el_segundo:
	ld ix,0e020h		;8b8b   ; el segundo perseguidor: lo mismo
	ld hl,03b20h		;8b8f   ; el dibujo del sprite 25
	ld d,020h		;8b92
	jr esta_a_la_vista		;8b94
pinta_el_primero:
	ld ix,0e016h		;8b96   ; el primer perseguidor: columna, fila, direccion, color y lo que le queda de tunel
	ld hl,03b10h		;8b9a   ; el dibujo del sprite 24
	ld d,010h		;8b9d
esta_a_la_vista:
	ld a,(ix+000h)		;8b9f   ; el perseguidor: su columna
	ld b,a			;8ba2
	ld a,(ix+001h)		;8ba3   ; el perseguidor: su fila
	ld c,a			;8ba6
	ld a,(0e010h)		;8ba7   ; la primera columna del mapa que se ve
	cp b			;8baa
	jp nc,no_se_ve		;8bab
	ld a,(0e011h)		;8bae   ; la primera fila del mapa que se ve
	cp c			;8bb1
	jp nc,no_se_ve		;8bb2
	ld a,(0e010h)		;8bb5   ; la primera columna del mapa que se ve
	add a,016h		;8bb8   ; 22 columnas mas alla
	cp b			;8bba
	jp c,no_se_ve		;8bbb
	ld a,(0e011h)		;8bbe   ; la primera fila del mapa que se ve
	add a,016h		;8bc1
	cp c			;8bc3
	jp c,no_se_ve		;8bc4
	ld a,(0e010h)		;8bc7   ; la primera columna del mapa que se ve
	ld b,a			;8bca
	ld a,(0e011h)		;8bcb   ; la primera fila del mapa que se ve
	ld c,a			;8bce
	ld a,(ix+000h)		;8bcf   ; el perseguidor: su columna
	sub b			;8bd2
	sla a		;8bd3
	sla a		;8bd5
	sla a		;8bd7
	inc hl			;8bd9
	call 0004dh		;8bda   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(ix+001h)		;8bdd   ; el perseguidor: su fila
	sub c			;8be0
	sla a		;8be1
	sla a		;8be3
	sla a		;8be5
	dec hl			;8be7
	call 0004dh		;8be8   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(ix+002h)		;8beb   ; el perseguidor: hacia donde va
	sla a		;8bee
	sla a		;8bf0
	add a,d			;8bf2
	inc hl			;8bf3
	inc hl			;8bf4
	call 0004dh		;8bf5   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(ix+003h)		;8bf8   ; el perseguidor: su color: 0, va por debajo
	inc hl			;8bfb
	call 0004dh		;8bfc   ; BIOS WRTVRM - Writes data in VRAM
	ret			;8bff
no_se_ve:
	ld a,0d1h		;8c00   ; fuera de la pantalla
	call 0004dh		;8c02   ; BIOS WRTVRM - Writes data in VRAM
	ret			;8c05

; ----------------------------------------------------------------------
; ===== LAS BOLSAS, LAS CALAVERAS Y LAS BANDERAS =====
; ----------------------------------------------------------------------
mira_las_bolsas:		; Las pinta si se ven; si el coche toca una, mil puntos; si es una calavera, se estrella
	ld ix,0e090h		;8c06   ; las bolsas y las calaveras: doce, de cuatro bytes: si esta, columna, fila y clase
	ld b,00ch		;8c0a
mira_otra_bolsa:
	push bc			;8c0c
	ld a,(ix+000h)		;8c0d   ; la bolsa: FFh, sigue ahi
	cp 000h		;8c10   ; ¿ya cogida?
	jp z,siguiente_bolsa		;8c12
	ld a,(0e010h)		;8c15   ; la primera columna del mapa que se ve
	ld d,a			;8c18
	ld a,(ix+001h)		;8c19   ; la bolsa: su columna
	cp d			;8c1c
	jp c,siguiente_bolsa		;8c1d
	ld a,(0e011h)		;8c20   ; la primera fila del mapa que se ve
	ld e,a			;8c23
	ld a,(ix+002h)		;8c24   ; la bolsa: su fila
	cp e			;8c27
	jp c,siguiente_bolsa		;8c28
	ld a,(0e010h)		;8c2b   ; la primera columna del mapa que se ve
	add a,017h		;8c2e   ; 23 columnas mas alla
	ld d,a			;8c30
	ld a,(ix+001h)		;8c31   ; la bolsa: su columna
	cp d			;8c34
	jp nc,siguiente_bolsa		;8c35
	ld a,(0e011h)		;8c38   ; la primera fila del mapa que se ve
	add a,017h		;8c3b
	ld e,a			;8c3d
	ld a,(ix+002h)		;8c3e   ; la bolsa: su fila
	cp e			;8c41
	jp nc,siguiente_bolsa		;8c42
	ld a,(ix+001h)		;8c45   ; la bolsa: su columna
	ld d,a			;8c48
	ld a,(ix+002h)		;8c49   ; la bolsa: su fila
	ld e,a			;8c4c
	ld a,(0e012h)		;8c4d   ; el coche: su columna en el mapa
	cp d			;8c50   ; ¿esta el coche justo ahi?
	jp nz,pinta_la_bolsa		;8c51   ; Cuatro caracteres
	ld a,(0e013h)		;8c54   ; el coche: su fila en el mapa
	cp e			;8c57
	jp nz,pinta_la_bolsa		;8c58   ; Cuatro caracteres
	ld a,000h		;8c5b
	ld (ix+000h),a		;8c5d   ; la bolsa: FFh, sigue ahi
	ld a,(ix+003h)		;8c60   ; la bolsa: su clase: 0 y 1, bolsas; 2, calavera
	cp 001h		;8c63
	jp z,coge_una_bolsa		;8c65
	cp 000h		;8c68
	jp z,coge_una_bolsa		;8c6a
	pop bc			;8c6d
	jp se_estrella		;8c6e
coge_una_bolsa:
	ld hl,(0e200h)		;8c71   ; los puntos
	ld bc,00064h		;8c74   ; cien, que con el cero de la derecha son mil
	add hl,bc			;8c77
	ld (0e200h),hl		;8c78   ; los puntos
	ld de,096deh		;8c7b   ; ruido de bolsa
	ld (0e320h),de		;8c7e   ; la pila de la voz B de la musica
	ld a,002h		;8c82
	ld de,0e320h		;8c84   ; la pila de la voz B de la musica
	call empieza_a_tocar		;8c87   ; A, que voces; HL, DE y BC, donde estan sus datos
	jp siguiente_bolsa		;8c8a
pinta_la_bolsa:		; Cuatro caracteres
	ld a,(0e010h)		;8c8d   ; la primera columna del mapa que se ve
	ld d,a			;8c90
	ld a,(ix+001h)		;8c91   ; la bolsa: su columna
	sub d			;8c94
	ld c,a			;8c95
	ld a,(0e011h)		;8c96   ; la primera fila del mapa que se ve
	ld d,a			;8c99
	ld a,(ix+002h)		;8c9a   ; la bolsa: su fila
	sub d			;8c9d
	ld b,a			;8c9e
	ld hl,03800h		;8c9f   ; el dibujo del sprite 0
	ld de,00020h		;8ca2   ; 32 bytes
	and a			;8ca5
	sbc hl,de		;8ca6
	inc b			;8ca8
busca_la_fila_de_la_bolsa:
	add hl,de			;8ca9
	djnz busca_la_fila_de_la_bolsa		;8caa
	add hl,bc			;8cac
	ld a,(ix+003h)		;8cad   ; la bolsa: su clase: 0 y 1, bolsas; 2, calavera
	sla a		;8cb0
	sla a		;8cb2
	add a,046h		;8cb4   ; el primer caracter de su clase
	push af			;8cb6
	call 0004dh		;8cb7   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;8cba
	inc a			;8cbb   ; el de debajo
	add hl,de			;8cbc
	push af			;8cbd
	call 0004dh		;8cbe   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;8cc1
	inc a			;8cc2
	and a			;8cc3
	sbc hl,de		;8cc4
	inc hl			;8cc6   ; la otra columna
	push af			;8cc7
	call 0004dh		;8cc8   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;8ccb
	inc a			;8ccc
	add hl,de			;8ccd
	call 0004dh		;8cce   ; BIOS WRTVRM - Writes data in VRAM
siguiente_bolsa:
	ld de,00004h		;8cd1   ; el siguiente: cuatro bytes mas alla
	add ix,de		;8cd4
	pop bc			;8cd6
	dec b			;8cd7
	jp nz,mira_otra_bolsa		;8cd8
	ret			;8cdb
ronda_hecha:		; Mas deprisa
	pop hl			;8cdc
	ld de,00030h		;8cdd   ; 48 vueltas menos de espera
	ld hl,(0e390h)		;8ce0   ; la espera de cada vuelta
	ld a,h			;8ce3
	cp 000h		;8ce4
	jr z,pasa_de_ronda		;8ce6
	and a			;8ce8
	sbc hl,de		;8ce9
	ld (0e390h),hl		;8ceb   ; la espera de cada vuelta
pasa_de_ronda:
	call calla_las_tres_voces		;8cee
	ld a,(0e220h)		;8cf1   ; el reparto de la ronda, de 0 a 4
	cp 004h		;8cf4   ; ¿el ultimo reparto?
	jp nz,siguiente_reparto		;8cf6
	ld a,0ffh		;8cf9
siguiente_reparto:
	inc a			;8cfb
	ld (0e220h),a		;8cfc   ; el reparto de la ronda, de 0 a 4
	ld a,(0e221h)		;8cff   ; la ronda
	inc a			;8d02
	ld (0e221h),a		;8d03   ; la ronda
cuenta_la_gasolina:		; Lo que quede, a los puntos
	ld hl,(0e20dh)		;8d06   ; la gasolina
	dec hl			;8d09
	ld a,l			;8d0a
	or h			;8d0b
	jp z,a_la_otra_ronda		;8d0c
	ld (0e20dh),hl		;8d0f   ; la gasolina
	ld de,096fbh		;8d12   ; ruido de repostar
	ld (0e320h),de		;8d15   ; la pila de la voz B de la musica
	ld de,0e320h		;8d19   ; la pila de la voz B de la musica
	ld a,002h		;8d1c
	call empieza_a_tocar		;8d1e   ; A, que voces; HL, DE y BC, donde estan sus datos
	call escribe_el_panel		;8d21   ; El record, los puntos y la aguja de la gasolina
	ld hl,(0e200h)		;8d24   ; los puntos
	inc hl			;8d27   ; por cada una, diez puntos
	ld (0e200h),hl		;8d28   ; los puntos
	ld b,0ffh		;8d2b
espera_al_contar:
	djnz espera_al_contar		;8d2d
	call escribe_el_panel		;8d2f   ; El record, los puntos y la aguja de la gasolina
	jp cuenta_la_gasolina		;8d32   ; Lo que quede, a los puntos
a_la_otra_ronda:
	jp otra_ronda		;8d35
mira_si_choca:		; Si un perseguidor esta en su sitio y los dos van por arriba, o los dos por el tunel; o si no queda gasolina
	ld a,(0e012h)		;8d38   ; el coche: su columna en el mapa
	ld b,a			;8d3b
	ld a,(0e013h)		;8d3c   ; el coche: su fila en el mapa
	ld c,a			;8d3f
	ld a,(0e016h)		;8d40   ; el primer perseguidor: columna, fila, direccion, color y lo que le queda de tunel
	cp b			;8d43
	jp nz,mira_al_segundo		;8d44
	ld a,(0e017h)		;8d47   ; el primer perseguidor: columna, fila, direccion, color y lo que le queda de tunel
	cp c			;8d4a
	jp nz,mira_al_segundo		;8d4b
	ld a,(0e019h)		;8d4e   ; el primer perseguidor: columna, fila, direccion, color y lo que le queda de tunel
	cp 000h		;8d51   ; ¿va por debajo?
	jp nz,el_primero_se_ve		;8d53
	ld a,(0e015h)		;8d56   ; el color del coche: 6, rojo; 0, va por debajo de un puente
	cp 000h		;8d59   ; ¿va por debajo?
	jp nz,mira_al_segundo		;8d5b
	jp se_estrella		;8d5e
el_primero_se_ve:
	ld a,(0e015h)		;8d61   ; el color del coche: 6, rojo; 0, va por debajo de un puente
	cp 000h		;8d64   ; ¿va por debajo?
	jp z,mira_al_segundo		;8d66
	jp se_estrella		;8d69
mira_al_segundo:
	ld a,(0e020h)		;8d6c   ; el segundo perseguidor: lo mismo
	cp b			;8d6f
	jp nz,mira_al_tercero		;8d70
	ld a,(0e021h)		;8d73   ; el segundo perseguidor: lo mismo
	cp c			;8d76
	jp nz,mira_al_tercero		;8d77
	ld a,(0e023h)		;8d7a   ; el segundo perseguidor: lo mismo
	cp 000h		;8d7d   ; ¿va por debajo?
	jp nz,el_segundo_se_ve		;8d7f
	ld a,(0e015h)		;8d82   ; el color del coche: 6, rojo; 0, va por debajo de un puente
	cp 000h		;8d85   ; ¿va por debajo?
	jp nz,mira_al_tercero		;8d87
	jp se_estrella		;8d8a
el_segundo_se_ve:
	ld a,(0e015h)		;8d8d   ; el color del coche: 6, rojo; 0, va por debajo de un puente
	cp 000h		;8d90   ; ¿va por debajo?
	jp z,mira_al_tercero		;8d92
	jp se_estrella		;8d95
mira_al_tercero:
	ld a,(0e030h)		;8d98   ; el tercer perseguidor: lo mismo
	cp b			;8d9b
	jp nz,mira_la_gasolina		;8d9c
	ld a,(0e031h)		;8d9f   ; el tercer perseguidor: lo mismo
	cp c			;8da2
	jp nz,mira_la_gasolina		;8da3
	ld a,(0e033h)		;8da6   ; el tercer perseguidor: lo mismo
	cp 000h		;8da9   ; ¿va por debajo?
	jp nz,el_tercero_se_ve		;8dab
	ld a,(0e015h)		;8dae   ; el color del coche: 6, rojo; 0, va por debajo de un puente
	cp 000h		;8db1   ; ¿va por debajo?
	jp nz,mira_la_gasolina		;8db3
	jp se_estrella		;8db6
el_tercero_se_ve:
	ld a,(0e015h)		;8db9   ; el color del coche: 6, rojo; 0, va por debajo de un puente
	cp 000h		;8dbc   ; ¿va por debajo?
	jp z,mira_la_gasolina		;8dbe
	jp se_estrella		;8dc1
mira_la_gasolina:
	ld hl,(0e20dh)		;8dc4   ; la gasolina
	ld de,00007h		;8dc7
	call 00020h		;8dca   ; BIOS DCOMPR - Compares HL with DE | compara HL con DE
	jp c,se_estrella		;8dcd
	ret			;8dd0
se_estrella:
	pop hl			;8dd1
	call calla_las_tres_voces		;8dd2
	ld de,096e9h		;8dd5   ; ruido de choque
	ld (0e320h),de		;8dd8   ; la pila de la voz B de la musica
	ld de,0e320h		;8ddc   ; la pila de la voz B de la musica
	ld a,002h		;8ddf
	call empieza_a_tocar		;8de1   ; A, que voces; HL, DE y BC, donde estan sus datos
	ld a,(0e010h)		;8de4   ; la primera columna del mapa que se ve
	ld d,a			;8de7
	ld a,(0e011h)		;8de8   ; la primera fila del mapa que se ve
	ld e,a			;8deb
	ld a,(0e012h)		;8dec   ; el coche: su columna en el mapa
	sub d			;8def
	sub 001h		;8df0   ; el choque es mayor que el coche: empieza un caracter antes
	ld c,a			;8df2
	ld a,(0e013h)		;8df3   ; el coche: su fila en el mapa
	sub e			;8df6
	sub 001h		;8df7
	ld b,a			;8df9
	ld hl,03800h		;8dfa   ; el dibujo del sprite 0
	ld de,00020h		;8dfd   ; 32 bytes
	and a			;8e00
	sbc hl,de		;8e01
	inc b			;8e03
busca_la_fila_del_choque:
	add hl,de			;8e04
	djnz busca_la_fila_del_choque		;8e05
	add hl,bc			;8e07
	ld de,08e38h		;8e08   ; caracteres del choque
	ld b,004h		;8e0b
otra_fila_del_choque:
	push bc			;8e0d
	ld b,004h		;8e0e
otro_caracter_del_choque:
	ld a,(de)			;8e10
	inc de			;8e11
	call 0004dh		;8e12   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;8e15
	djnz otro_caracter_del_choque		;8e16
	push de			;8e18
	ld de,0001ch		;8e19   ; lo que falta de renglon
	add hl,de			;8e1c
	pop de			;8e1d
	pop bc			;8e1e
	djnz otra_fila_del_choque		;8e1f
	ld hl,(0e211h)		;8e21   ; los coches que quedan
	dec hl			;8e24
	ld (0e211h),hl		;8e25   ; los coches que quedan
	ld a,h			;8e28
	or l			;8e29
	jp z,se_acabo		;8e2a
	ld hl,0ffffh		;8e2d
espera_tras_el_choque:
	dec hl			;8e30
	ld a,l			;8e31
	or h			;8e32
	jr nz,espera_tras_el_choque		;8e33
	jp coloca_a_todos		;8e35   ; Los cuatro coches, en su sitio, y el deposito lleno

; ----------------------------------------------------------------------
; DATOS caracteres_del_choque: Cuatro por cuatro
;   0x8e38..0x8e48  (16 bytes)
DATA_caracteres_del_choque:
	defb 096h,097h,098h,099h,09ah,09dh,09ch,09dh,09eh,09fh,0a0h,0a1h,0a2h,0a3h,0a4h,0a5h	; 8e38  ................

; ======================================================================
; CODIGO 0x8e48..0x8e57  (15 bytes)
; ======================================================================


se_acabo:
	ld hl,08e57h		;8e48   ; "GAME OVER"
	ld de,03928h		;8e4b
	ld bc,00009h		;8e4e
	call 0005ch		;8e51   ; BIOS LDIRVM - Block transfers to VRAM from memory
	jp espera_al_final		;8e54

; ----------------------------------------------------------------------
; DATOS letrero_game_over: "GAME OVER"
;   0x8e57..0x8e60  (9 bytes)
DATA_letrero_game_over:
	defb 06ah,064h,070h,068h,07dh,072h,078h,068h,074h	; 8e57  jdph}rxht

; ======================================================================
; CODIGO 0x8e60..0x954c  (1772 bytes)
; ======================================================================


espera_al_final:
	ld hl,00000h		;8e60
otra_espera_al_final:
	dec hl			;8e63
	ld b,005h		;8e64
espera_dentro_2:
	djnz espera_dentro_2		;8e66
	ld a,l			;8e68
	or h			;8e69
	jr nz,otra_espera_al_final		;8e6a
espera_el_boton_2:
	ld a,000h		;8e6c
	call 000d8h		;8e6e   ; BIOS GTTRIG - Returns current trigger status
	cp 000h		;8e71
	jp nz,borra_las_banderitas		;8e73
	ld a,001h		;8e76
	call 000d8h		;8e78   ; BIOS GTTRIG - Returns current trigger status
	cp 000h		;8e7b
	jp z,espera_el_boton_2		;8e7d
borra_las_banderitas:
	ld hl,03ad8h		;8e80   ; el dibujo del sprite 22
	ld b,008h		;8e83
borra_otra_banderita:
	ld a,082h		;8e85
	call 0004dh		;8e87   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;8e8a
	djnz borra_otra_banderita		;8e8b
	ld hl,03af8h		;8e8d   ; el dibujo del sprite 23
	ld b,008h		;8e90
borra_otro_palo:
	ld a,082h		;8e92
	call 0004dh		;8e94   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;8e97
	djnz borra_otro_palo		;8e98
	jp con_tres_coches		;8e9a
mira_la_bandera:		; Solo hay una cada vez; el punto blanco del plano dice donde
	ld hl,0e090h		;8e9d   ; las bolsas y las calaveras: doce, de cuatro bytes: si esta, columna, fila y clase
	ld de,00030h		;8ea0   ; detras de las doce bolsas
	add hl,de			;8ea3
	ld a,(hl)			;8ea4   ; las bolsas y las calaveras: doce, de cuatro bytes: si esta, columna, fila y clase
	inc hl			;8ea5
	sla a		;8ea6   ; dos bytes por bandera
	ld e,a			;8ea8
	ld d,000h		;8ea9
	add hl,de			;8eab
	ld a,(hl)			;8eac
	inc hl			;8ead
	ld b,a			;8eae
	ld a,(hl)			;8eaf
	ld c,a			;8eb0
	ld a,b			;8eb1
	srl a		;8eb2   ; a la mitad de tamano
	add a,0c8h		;8eb4
	ld hl,03b51h		;8eb6   ; el dibujo del sprite 26
	call 0004dh		;8eb9   ; BIOS WRTVRM - Writes data in VRAM
	ld a,c			;8ebc
	srl a		;8ebd
	add a,068h		;8ebf
	ld hl,03b50h		;8ec1   ; el dibujo del sprite 26
	call 0004dh		;8ec4   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(0e010h)		;8ec7   ; la primera columna del mapa que se ve
	ld d,a			;8eca
	ld a,(0e011h)		;8ecb   ; la primera fila del mapa que se ve
	ld e,a			;8ece
	ld a,b			;8ecf
	cp d			;8ed0
	ret c			;8ed1
	ld a,c			;8ed2
	cp e			;8ed3
	ret c			;8ed4
	ld a,d			;8ed5
	add a,017h		;8ed6
	ld d,a			;8ed8
	ld a,e			;8ed9
	add a,017h		;8eda
	ld e,a			;8edc
	ld a,b			;8edd
	cp d			;8ede
	ret nc			;8edf
	ld a,c			;8ee0
	cp e			;8ee1
	ret nc			;8ee2
	push bc			;8ee3
	ld a,(0e010h)		;8ee4   ; la primera columna del mapa que se ve
	ld d,a			;8ee7
	ld a,(0e011h)		;8ee8   ; la primera fila del mapa que se ve
	ld e,a			;8eeb
	ld a,b			;8eec
	sub d			;8eed
	ld d,a			;8eee
	ld a,c			;8eef
	sub e			;8ef0
	ld e,a			;8ef1
	ld b,e			;8ef2
	ld c,d			;8ef3
	ld hl,03800h		;8ef4   ; el dibujo del sprite 0
	ld de,00020h		;8ef7   ; 32 bytes
	and a			;8efa
	sbc hl,de		;8efb
	inc b			;8efd
busca_la_fila_de_la_bandera:
	add hl,de			;8efe
	djnz busca_la_fila_de_la_bandera		;8eff
	add hl,bc			;8f01
	ld a,052h		;8f02   ; los cuatro caracteres de la bandera
	call 0004dh		;8f04   ; BIOS WRTVRM - Writes data in VRAM
	ld de,00020h		;8f07   ; un renglon de la pantalla
	add hl,de			;8f0a
	ld a,053h		;8f0b   ; el de debajo
	call 0004dh		;8f0d   ; BIOS WRTVRM - Writes data in VRAM
	ld a,054h		;8f10   ; arriba, a la derecha
	sbc hl,de		;8f12
	inc hl			;8f14
	call 0004dh		;8f15   ; BIOS WRTVRM - Writes data in VRAM
	ld a,055h		;8f18
	add hl,de			;8f1a
	call 0004dh		;8f1b   ; BIOS WRTVRM - Writes data in VRAM
	pop bc			;8f1e
	ld a,(0e012h)		;8f1f   ; el coche: su columna en el mapa
	cp b			;8f22
	ret nz			;8f23
	ld a,(0e013h)		;8f24   ; el coche: su fila en el mapa
	cp c			;8f27
	ret nz			;8f28
	ld de,096deh		;8f29   ; ruido de bolsa
	ld (0e320h),de		;8f2c   ; la pila de la voz B de la musica
	ld de,0e320h		;8f30   ; la pila de la voz B de la musica
	ld a,002h		;8f33
	call empieza_a_tocar		;8f35   ; A, que voces; HL, DE y BC, donde estan sus datos
	ld hl,0e090h		;8f38   ; las bolsas y las calaveras: doce, de cuatro bytes: si esta, columna, fila y clase
	ld de,00030h		;8f3b
	add hl,de			;8f3e
	ld a,(hl)			;8f3f   ; las bolsas y las calaveras: doce, de cuatro bytes: si esta, columna, fila y clase
	inc a			;8f40   ; la siguiente bandera
	cp 005h		;8f41   ; ¿las cinco?
	jr z,cinco_banderas		;8f43
	ld (hl),a			;8f45
	ret			;8f46
cinco_banderas:
	jp ronda_hecha		;8f47   ; Mas deprisa

; ----------------------------------------------------------------------
; ===== LOS NUMEROS =====
; ----------------------------------------------------------------------
escribe_el_panel:		; El record, los puntos y la aguja de la gasolina
	ld hl,(0e202h)		;8f4a   ; el record
	ld (0e202h),hl		;8f4d   ; el record
	ld (0e20bh),hl		;8f50   ; el numero que se escribe
	ld hl,0385ah		;8f53   ; el dibujo del sprite 2
	ld (0e209h),hl		;8f56   ; donde se escribe el numero
	call escribe_un_numero		;8f59
	ld hl,(0e200h)		;8f5c   ; los puntos
	ld (0e200h),hl		;8f5f   ; los puntos
	ld (0e20bh),hl		;8f62   ; el numero que se escribe
	ld hl,038bah		;8f65   ; el dibujo del sprite 5
	ld (0e209h),hl		;8f68   ; donde se escribe el numero
	call escribe_un_numero		;8f6b
	ld hl,03919h		;8f6e   ; el dibujo del sprite 8
	ld b,006h		;8f71
borra_la_aguja:
	ld a,08dh		;8f73   ; la aguja, vacia
	call 0004dh		;8f75   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;8f78
	djnz borra_la_aguja		;8f79
	ld hl,(0e20dh)		;8f7b   ; la gasolina
	or a			;8f7e
	rr h		;8f7f
	rr l		;8f81   ; entre 32, para los caracteres enteros
	or a			;8f83
	rr h		;8f84
	rr l		;8f86
	or a			;8f88
	rr h		;8f89
	rr l		;8f8b
	or a			;8f8d
	rr h		;8f8e
	rr l		;8f90
	or a			;8f92
	rr h		;8f93
	rr l		;8f95
	xor a			;8f97
	rr l		;8f98
	rra			;8f9a
	rr l		;8f9b
	rra			;8f9d
	rr l		;8f9e
	rra			;8fa0
	rra			;8fa1
	rra			;8fa2
	rra			;8fa3
	rra			;8fa4
	rra			;8fa5
	ld c,a			;8fa6
	ld a,l			;8fa7
	ld b,l			;8fa8
	ld hl,0391eh		;8fa9   ; el dibujo del sprite 8
	cp 000h		;8fac
	jr z,pinta_la_punta		;8fae
pinta_un_trozo_de_aguja:
	ld a,08ch		;8fb0   ; un trozo lleno
	call 0004dh		;8fb2   ; BIOS WRTVRM - Writes data in VRAM
	dec hl			;8fb5
	djnz pinta_un_trozo_de_aguja		;8fb6
pinta_la_punta:
	ld a,c			;8fb8
	add a,08dh		;8fb9   ; la punta, en octavos
	call 0004dh		;8fbb   ; BIOS WRTVRM - Writes data in VRAM
	ret			;8fbe
escribe_un_numero:
	push bc			;8fbf
	push hl			;8fc0
	ld bc,0e204h		;8fc1   ; las cinco cifras del numero que se escribe
	ld hl,(0e20bh)		;8fc4   ; el numero que se escribe
	call saca_las_cinco_cifras		;8fc7
	jp pinta_las_cinco_cifras		;8fca
saca_las_cinco_cifras:
	ld de,02710h		;8fcd   ; 10.000
	call una_cifra		;8fd0
	ld de,003e8h		;8fd3   ; 1.000
	call una_cifra		;8fd6
	ld de,00064h		;8fd9
	call una_cifra		;8fdc
	ld de,0000ah		;8fdf
	call una_cifra		;8fe2
	ld de,00001h		;8fe5
	call una_cifra		;8fe8
	ret			;8feb
una_cifra:
	xor a			;8fec
	and a			;8fed
resta_otra_vez:
	inc a			;8fee
	sbc hl,de		;8fef   ; ¿cabe otra vez?
	jp nc,resta_otra_vez		;8ff1
	add hl,de			;8ff4   ; se ha pasado: devuelve una
	dec a			;8ff5
	ld (bc),a			;8ff6
	inc bc			;8ff7
	ret			;8ff8
pinta_las_cinco_cifras:
	ld de,0e204h		;8ff9   ; las cinco cifras del numero que se escribe
	ld hl,(0e209h)		;8ffc   ; donde se escribe el numero
	ld b,005h		;8fff
pinta_otra_cifra:
	ld a,(de)			;9001
	ld c,05ah		;9002   ; el caracter "0"
	add a,c			;9004
	push hl			;9005
	push bc			;9006
	call 0004dh		;9007   ; BIOS WRTVRM - Writes data in VRAM
	pop bc			;900a
	pop hl			;900b
	inc hl			;900c
	inc de			;900d   ; la cifra siguiente
	djnz pinta_otra_cifra		;900e
	pop hl			;9010
	pop bc			;9011
	ret			;9012

; ----------------------------------------------------------------------
; ===== EL SONIDO =====
; ----------------------------------------------------------------------
toca_tres_voces:		; HL, DE y BC, las tres partituras
	ld (0e300h),hl		;9013   ; la pila de la voz A de la musica
	ld (0e320h),de		;9016   ; la pila de la voz B de la musica
	ld (0e340h),bc		;901a   ; la pila de la voz C de la musica
	ld hl,0e300h		;901e   ; la pila de la voz A de la musica
	ld de,0e320h		;9021   ; la pila de la voz B de la musica
	ld bc,0e340h		;9024   ; la pila de la voz C de la musica
	ld a,007h		;9027
	call empieza_a_tocar		;9029   ; A, que voces; HL, DE y BC, donde estan sus datos
	ret			;902c
calla_las_tres_voces:
	ld hl,0e300h		;902d   ; la pila de la voz A de la musica
	ld de,0e320h		;9030   ; la pila de la voz B de la musica
	ld bc,0e340h		;9033   ; la pila de la voz C de la musica
	ld a,007h		;9036
	call calla_unas_voces		;9038   ; las que diga A
	ret			;903b
prepara_el_sonido:		; Engancha la interrupcion y calla el PSG
	di			;903c
	call 00090h		;903d   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement
	di			;9040
	xor a			;9041
	ld (0e408h),a		;9042   ; que voces suenan, un bit cada una
	ld a,007h		;9045
	call 00096h		;9047   ; BIOS RDPSG - Reads value from PSG-register
	and 0c0h		;904a   ; los dos bits de los puertos no se tocan
	or 038h		;904c
	ld e,a			;904e
	ld a,007h		;904f   ; que voces suenan, y cual lleva ruido
	call 00093h		;9051   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,000h		;9054
	ld a,008h		;9056   ; volumen de la voz A
	call 00093h		;9058   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;905b
	call 00093h		;905c   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;905f
	call 00093h		;9060   ; BIOS WRTPSG - Writes data to PSG-register
	ld hl,0fd9fh		;9063   ; el gancho de la interrupcion
	ld de,cada_interrupcion		;9066
	ld (hl),0c3h		;9069   ; un JP
	inc hl			;906b
	ld (hl),e			;906c
	inc hl			;906d
	ld (hl),d			;906e
	ei			;906f
	ret			;9070
empieza_a_tocar:		; A, que voces; HL, DE y BC, donde estan sus datos
	di			;9071
	push ix		;9072
	push bc			;9074
	push de			;9075
	push hl			;9076
	ld c,a			;9077
	ld a,(0e408h)		;9078   ; que voces suenan, un bit cada una
	or c			;907b
	and 00fh		;907c
	ex af,af'			;907e
	xor a			;907f
	ld (0e408h),a		;9080   ; que voces suenan, un bit cada una
	ld a,c			;9083
	bit 3,a		;9084
	jp nz,con_ruido		;9086
	and 007h		;9089
	rla			;908b
	rla			;908c
	rla			;908d
pone_el_mezclador:
	ld e,a			;908e
	ld a,007h		;908f
	call 00096h		;9091   ; BIOS RDPSG - Reads value from PSG-register
	or e			;9094
	ld e,a			;9095
	ld a,007h		;9096   ; que voces suenan, y cual lleva ruido
	call 00093h		;9098   ; BIOS WRTPSG - Writes data to PSG-register
	ld b,004h		;909b
	ld iy,0e400h		;909d   ; donde estan los datos de la voz A
otra_voz:
	pop hl			;90a1
	rr c		;90a2
	call c,empieza_una_voz		;90a4   ; Su partitura esta mas adelante, en la memoria
	inc iy		;90a7
	inc iy		;90a9
	djnz otra_voz		;90ab
	ex af,af'			;90ad
	ld (0e408h),a		;90ae   ; que voces suenan, un bit cada una
	ei			;90b1
	ret			;90b2
con_ruido:
	ld a,038h		;90b3
	jr pone_el_mezclador		;90b5
empieza_una_voz:		; Su partitura esta mas adelante, en la memoria
	ld (iy+000h),l		;90b7
	ld (iy+001h),h		;90ba
	ld a,004h		;90bd
	sub b			;90bf
	ld d,a			;90c0
	cp 003h		;90c1
	jp z,apunta_sus_datos		;90c3
	sla a		;90c6   ; dos registros por voz
	ld e,000h		;90c8
	call 00093h		;90ca   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;90cd
	call 00093h		;90ce   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,d			;90d1
	add a,008h		;90d2   ; el volumen
	ld e,008h		;90d4
	call 00093h		;90d6   ; BIOS WRTPSG - Writes data to PSG-register
apunta_sus_datos:
	push hl			;90d9
	pop ix		;90da
	ld de,00008h		;90dc
	add hl,de			;90df
	ld (ix+002h),l		;90e0   ; la voz: su pila, parte baja
	ld (ix+003h),h		;90e3   ; la voz: su pila, parte alta
	ld (ix+004h),001h		;90e6   ; que empiece ya
	ld (ix+005h),000h		;90ea   ; la voz: los semitonos que sube
	ld (ix+007h),03ch		;90ee   ; la voz: lo que dura una nota
	ld (ix+008h),000h		;90f2   ; la voz: la forma de la envolvente
	ld a,c			;90f6
	bit 3,a		;90f7
	ret nz			;90f9
	ld (ix+006h),001h		;90fa   ; la voz: el ritmo
	ret			;90fe
calla_unas_voces:		; las que diga A
	di			;90ff
	and 00fh		;9100
	ld d,a			;9102
	cpl			;9103
	ld hl,0e408h		;9104   ; que voces suenan, un bit cada una
	and (hl)			;9107   ; que voces suenan, un bit cada una
	ld (hl),a			;9108   ; que voces suenan, un bit cada una
	ld a,d			;9109
	bit 3,a		;910a
	jr nz,calla_el_ruido		;910c
	ld a,008h		;910e
	ld e,000h		;9110
	rr d		;9112
	call c,00093h		;9114   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;9117
	rr d		;9118
	call c,00093h		;911a   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;911d
	rr d		;911e
	call c,00093h		;9120   ; BIOS WRTPSG - Writes data to PSG-register
	ei			;9123
	ret			;9124
calla_el_ruido:
	ld a,007h		;9125   ; el mezclador
	call 00096h		;9127   ; BIOS RDPSG - Reads value from PSG-register
	or 038h		;912a   ; los tres ruidos, cerrados
	ld e,a			;912c
	ld a,007h		;912d   ; que voces suenan, y cual lleva ruido
	call 00093h		;912f   ; BIOS WRTPSG - Writes data to PSG-register
	ei			;9132
	ret			;9133
para_un_rato_sin_usar:
	di			;9134
	and 00fh		;9135
	push ix		;9137
	push bc			;9139
	push de			;913a
	push hl			;913b
	ld c,a			;913c
	ld a,(0e408h)		;913d   ; que voces suenan, un bit cada una
	or c			;9140
	ex af,af'			;9141
	xor a			;9142
	ld (0e408h),a		;9143   ; que voces suenan, un bit cada una
	ld b,004h		;9146
	ld iy,0e400h		;9148   ; donde estan los datos de la voz A
para_un_rato_sin_usar_p1:
	pop hl			;914c
	rr c		;914d
	call c,guarda_el_PSG_sin_usar		;914f
	inc iy		;9152
	inc iy		;9154
	djnz para_un_rato_sin_usar_p1		;9156
	ex af,af'			;9158
	ld (0e408h),a		;9159   ; que voces suenan, un bit cada una
	ei			;915c
	ret			;915d
guarda_el_PSG_sin_usar:
	ld (iy+000h),l		;915e
	ld (iy+001h),h		;9161
	ld a,004h		;9164
	sub b			;9166
	ld d,a			;9167
	push hl			;9168
	pop ix		;9169
	ld l,(ix+002h)		;916b   ; la voz: su pila, parte baja
	ld h,(ix+003h)		;916e   ; la voz: su pila, parte alta
	ld e,(hl)			;9171
	ld a,00dh		;9172   ; forma de la envolvente
	call 00093h		;9174   ; BIOS WRTPSG - Writes data to PSG-register
	dec hl			;9177
	dec a			;9178
	ld e,(hl)			;9179
	call 00093h		;917a   ; BIOS WRTPSG - Writes data to PSG-register
	dec hl			;917d
	dec a			;917e
	ld e,(hl)			;917f
	call 00093h		;9180   ; BIOS WRTPSG - Writes data to PSG-register
	dec hl			;9183
	ld a,d			;9184
	cp 003h		;9185
	jr nz,guarda_el_PSG_sin_usar_p3		;9187
	add a,008h		;9189
	ld e,(hl)			;918b
	call 00093h		;918c   ; BIOS WRTPSG - Writes data to PSG-register
	dec hl			;918f
	ld a,d			;9190
	push de			;9191
	or a			;9192
	rla			;9193
	rla			;9194
	rla			;9195
guarda_el_PSG_sin_usar_p1:
	cpl			;9196
	ld d,a			;9197
	cpl			;9198
	and (hl)			;9199
	ld e,a			;919a
	ld a,007h		;919b
	call 00096h		;919d   ; BIOS RDPSG - Reads value from PSG-register
	and d			;91a0
	or e			;91a1
	ld e,a			;91a2
	ld a,007h		;91a3   ; que voces suenan, y cual lleva ruido
	call 00093h		;91a5   ; BIOS WRTPSG - Writes data to PSG-register
	pop de			;91a8
	dec hl			;91a9
	dec a			;91aa
	ld e,(hl)			;91ab
	call 00093h		;91ac   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,d			;91af
	cp 003h		;91b0
	jr nz,guarda_el_PSG_sin_usar_p4		;91b2
	dec hl			;91b4
	ld a,d			;91b5
	sla a		;91b6
	inc a			;91b8
	ld e,(hl)			;91b9
	call 00093h		;91ba   ; BIOS WRTPSG - Writes data to PSG-register
	dec hl			;91bd
	dec a			;91be
	ld e,(hl)			;91bf
	call 00093h		;91c0   ; BIOS WRTPSG - Writes data to PSG-register
guarda_el_PSG_sin_usar_p2:
	dec hl			;91c3
	ld (ix+002h),l		;91c4   ; la voz: su pila, parte baja
	ld (ix+003h),h		;91c7   ; la voz: su pila, parte alta
	ret			;91ca
guarda_el_PSG_sin_usar_p3:
	dec hl			;91cb
	push de			;91cc
	ld a,038h		;91cd
	jr guarda_el_PSG_sin_usar_p1		;91cf
guarda_el_PSG_sin_usar_p4:
	dec hl			;91d1
	dec hl			;91d2
	jr guarda_el_PSG_sin_usar_p2		;91d3
recupera_el_PSG_sin_usar:
	di			;91d5
	and 00fh		;91d6
	ld c,a			;91d8
	cpl			;91d9
	ld b,a			;91da
	ld a,(0e408h)		;91db   ; que voces suenan, un bit cada una
	and b			;91de
	ex af,af'			;91df
	xor a			;91e0
	ld (0e408h),a		;91e1   ; que voces suenan, un bit cada una
	ld bc,00008h		;91e4
	ld ix,(0e400h)		;91e7   ; donde estan los datos de la voz A
	rr d		;91eb
	call c,recupera_una_voz_sin_usar		;91ed
	ld bc,00209h		;91f0
	ld ix,(0e402h)		;91f3   ; donde estan los datos de la voz B
	rr d		;91f7
	call c,recupera_una_voz_sin_usar		;91f9
	ld bc,0040ah		;91fc
	ld ix,(0e404h)		;91ff   ; donde estan los datos de la voz C
	rr d		;9203
	call c,recupera_una_voz_sin_usar		;9205
	ld bc,00006h		;9208
	ld ix,(0e406h)		;920b   ; donde estan los datos del ruido
	ei			;920f
	ret			;9210
recupera_una_voz_sin_usar:
	ld l,(ix+002h)		;9211   ; la voz: su pila, parte baja
	ld h,(ix+003h)		;9214   ; la voz: su pila, parte alta
	inc hl			;9217
	ld a,b			;9218
	call 00096h		;9219   ; BIOS RDPSG - Reads value from PSG-register
	ld (hl),a			;921c
	inc hl			;921d
	ld a,b			;921e
	inc a			;921f
	call 00096h		;9220   ; BIOS RDPSG - Reads value from PSG-register
	ld (hl),a			;9223
	inc hl			;9224
	ld a,006h		;9225
	call 00096h		;9227   ; BIOS RDPSG - Reads value from PSG-register
	ld (hl),a			;922a
	inc hl			;922b
	ld a,007h		;922c
	call 00096h		;922e   ; BIOS RDPSG - Reads value from PSG-register
	ld (hl),a			;9231
	or 038h		;9232
	ld e,a			;9234
	ld a,007h		;9235   ; que voces suenan, y cual lleva ruido
	call 00093h		;9237   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;923a
	ld a,c			;923b
	call 00096h		;923c   ; BIOS RDPSG - Reads value from PSG-register
	ld (hl),a			;923f
	ld e,000h		;9240
	ld a,c			;9242
	call 00093h		;9243   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;9246
	ld a,00bh		;9247
	call 00096h		;9249   ; BIOS RDPSG - Reads value from PSG-register
	ld (hl),a			;924c
	inc hl			;924d
	ld a,00ch		;924e
	call 00096h		;9250   ; BIOS RDPSG - Reads value from PSG-register
	ld (hl),a			;9253
	inc hl			;9254
	ld a,00dh		;9255
	call 00096h		;9257   ; BIOS RDPSG - Reads value from PSG-register
	ld (hl),a			;925a
	ld (ix+002h),l		;925b   ; la voz: su pila, parte baja
	ld (ix+003h),h		;925e   ; la voz: su pila, parte alta
	ret			;9261
que_voces_suenan_sin_usar:
	ld a,(0e408h)		;9262   ; que voces suenan, un bit cada una
	ret			;9265
cada_interrupcion:		; Avanza las voces que suenen
	di			;9266
	push af			;9267
	ld bc,00008h		;9268
	ld d,001h		;926b
	ld ix,(0e400h)		;926d   ; donde estan los datos de la voz A
	call avanza_una_voz		;9271
	ld bc,00209h		;9274
	ld d,002h		;9277
	ld ix,(0e402h)		;9279   ; donde estan los datos de la voz B
	call avanza_una_voz		;927d
	ld bc,0040ah		;9280
	ld d,004h		;9283
	ld ix,(0e404h)		;9285   ; donde estan los datos de la voz C
	call avanza_una_voz		;9289
	ld bc,00006h		;928c
	ld d,008h		;928f
	ld ix,(0e406h)		;9291   ; donde estan los datos del ruido
	call avanza_una_voz		;9295
	pop af			;9298
	ei			;9299
	ret			;929a
avanza_una_voz:
	ld a,(0e408h)		;929b   ; que voces suenan, un bit cada una
	and d			;929e
	ret z			;929f
	dec (ix+004h)		;92a0   ; la voz: lo que le queda a la nota
	ret nz			;92a3
	inc (ix+004h)		;92a4   ; la voz: lo que le queda a la nota
lee_la_partitura:
	ld l,(ix+000h)		;92a7   ; la voz: por donde va, parte baja
	ld h,(ix+001h)		;92aa   ; la voz: por donde va, parte alta
	push hl			;92ad
	pop iy		;92ae
	ld a,(iy+000h)		;92b0
	cp 060h		;92b3   ; una nota
	jp c,toca_una_nota		;92b5
	cp 0c0h		;92b8   ; una nota y lo que dura
	jp c,nota_con_su_duracion		;92ba
	cp 0d0h		;92bd   ; el volumen
	jp c,pone_el_volumen		;92bf
	cp 0e0h		;92c2   ; la envolvente
	jp c,pone_la_forma		;92c4
	jp z,un_silencio		;92c7   ; E0h
	cp 0e2h		;92ca
	jp c,silencio_con_su_duracion		;92cc   ; E1h
	jp z,pone_lo_que_duran		;92cf   ; E2h
	cp 0e4h		;92d2
	jp c,pone_los_semitonos		;92d4   ; E3h
	jp z,pone_la_envolvente		;92d7   ; E4h
	cp 0e6h		;92da
	jp c,tono_a_mano		;92dc   ; E5h
	jp z,tono_a_mano_y_duracion		;92df   ; E6h
	cp 0e8h		;92e2
	jp c,pone_el_ruido		;92e4   ; E7h
	jp z,enciende_el_ruido		;92e7   ; E8h
	cp 0eah		;92ea
	jp c,apaga_el_ruido		;92ec   ; E9h
	jp z,pone_el_ritmo		;92ef   ; EAh
	cp 0ech		;92f2
	jp c,empieza_una_repeticion		;92f4   ; EBh: apila cuantas veces, y donde
	jp z,acaba_una_repeticion		;92f7   ; ECh
	cp 0eeh		;92fa
	jp c,llama_a_un_trozo		;92fc   ; EDh
	jp z,vuelve_del_trozo		;92ff   ; EEh
	cp 0f0h		;9302
	jp c,acaba_la_voz		;9304
	jp no_hace_nada		;9307
siguiente_byte:
	inc iy		;930a
guarda_por_donde_va:
	push iy		;930c
	pop hl			;930e
	ld (ix+000h),l		;930f   ; la voz: por donde va, parte baja
	ld (ix+001h),h		;9312   ; la voz: por donde va, parte alta
	jp lee_la_partitura		;9315
acaba_la_voz:
	ld a,c			;9318
	ld e,000h		;9319
	call 00093h		;931b   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,d			;931e
	bit 3,a		;931f
	jr nz,quita_el_ruido		;9321
apaga_su_bit:
	cpl			;9323
	ld hl,0e408h		;9324   ; que voces suenan, un bit cada una
	and (hl)			;9327   ; que voces suenan, un bit cada una
	ld (hl),a			;9328   ; que voces suenan, un bit cada una
	ret			;9329
quita_el_ruido:
	ld a,007h		;932a
	call 00096h		;932c   ; BIOS RDPSG - Reads value from PSG-register
	or 038h		;932f
	ld e,a			;9331
	ld a,007h		;9332   ; que voces suenan, y cual lleva ruido
	call 00093h		;9334   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,d			;9337
	jr apaga_su_bit		;9338
toca_una_nota:
	add a,(ix+005h)		;933a   ; la voz: los semitonos que sube
	call tono_de_la_nota		;933d   ; HL, el periodo: la nota entre doce, y tantas octavas mas arriba
	ld e,l			;9340
	ld a,b			;9341
	call 00093h		;9342   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,h			;9345
	inc a			;9346
	call 00093h		;9347   ; BIOS WRTPSG - Writes data to PSG-register
cuanto_dura:
	ld a,(ix+007h)		;934a   ; la voz: lo que dura una nota
calcula_cuanto_dura:
	ld e,(ix+006h)		;934d   ; la voz: el ritmo
	ld h,a			;9350
suma_otra_vez:
	dec e			;9351
	jr z,pone_la_duracion		;9352
	add a,h			;9354
	jr suma_otra_vez		;9355
pone_la_duracion:
	ld (ix+004h),a		;9357   ; la voz: lo que le queda a la nota
	ld e,(ix+008h)		;935a   ; la voz: la forma de la envolvente
	ld a,00dh		;935d   ; forma de la envolvente
	call 00093h		;935f   ; BIOS WRTPSG - Writes data to PSG-register
	inc iy		;9362
	push iy		;9364
	pop hl			;9366
	ld (ix+000h),l		;9367   ; la voz: por donde va, parte baja
	ld (ix+001h),h		;936a   ; la voz: por donde va, parte alta
	ret			;936d
nota_con_su_duracion:
	sub 060h		;936e
	add a,(ix+005h)		;9370   ; la voz: los semitonos que sube
	call tono_de_la_nota		;9373   ; HL, el periodo: la nota entre doce, y tantas octavas mas arriba
	ld e,l			;9376
	ld a,b			;9377
	call 00093h		;9378   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,h			;937b
	inc a			;937c
	call 00093h		;937d   ; BIOS WRTPSG - Writes data to PSG-register
lee_la_duracion:
	inc iy		;9380
	ld a,(iy+000h)		;9382
	jp calcula_cuanto_dura		;9385
un_silencio:		; E0h
	ld a,d			;9388
	bit 3,a		;9389
	jp nz,cuanto_dura		;938b
	ld e,000h		;938e
	ld a,b			;9390
	call 00093h		;9391   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;9394
	call 00093h		;9395   ; BIOS WRTPSG - Writes data to PSG-register
	jp cuanto_dura		;9398
silencio_con_su_duracion:		; E1h
	ld a,d			;939b
	bit 3,a		;939c
	jp nz,lee_la_duracion		;939e
	ld e,000h		;93a1
	ld a,b			;93a3
	call 00093h		;93a4   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;93a7
	call 00093h		;93a8   ; BIOS WRTPSG - Writes data to PSG-register
	jp lee_la_duracion		;93ab
pone_el_volumen:
	sub 0c0h		;93ae
	ld e,a			;93b0
	ld a,c			;93b1
	call 00093h		;93b2   ; BIOS WRTPSG - Writes data to PSG-register
	jp siguiente_byte		;93b5
pone_lo_que_duran:		; E2h
	inc iy		;93b8
	ld a,(iy+000h)		;93ba
	ld (ix+007h),a		;93bd   ; la voz: lo que dura una nota
	jp siguiente_byte		;93c0
pone_los_semitonos:		; E3h
	inc iy		;93c3
	ld a,(iy+000h)		;93c5
	ld (ix+005h),a		;93c8   ; la voz: los semitonos que sube
	jp siguiente_byte		;93cb
pone_la_envolvente:		; E4h
	inc iy		;93ce
	ld e,(iy+000h)		;93d0
	ld a,00bh		;93d3
	call 00093h		;93d5   ; BIOS WRTPSG - Writes data to PSG-register
	inc iy		;93d8
	ld e,(iy+000h)		;93da
	inc a			;93dd
	call 00093h		;93de   ; BIOS WRTPSG - Writes data to PSG-register
	jp siguiente_byte		;93e1
pone_la_forma:
	sub 0d0h		;93e4
	ld (ix+008h),a		;93e6   ; la voz: la forma de la envolvente
	ld e,a			;93e9
	ld a,00dh		;93ea   ; forma de la envolvente
	call 00093h		;93ec   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,010h		;93ef
	ld a,c			;93f1
	call 00093h		;93f2   ; BIOS WRTPSG - Writes data to PSG-register
	jp siguiente_byte		;93f5
tono_a_mano:		; E5h
	inc iy		;93f8
	ld a,b			;93fa
	ld e,(iy+000h)		;93fb
	call 00093h		;93fe   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;9401
	inc iy		;9402
	ld e,(iy+000h)		;9404
	call 00093h		;9407   ; BIOS WRTPSG - Writes data to PSG-register
	jp cuanto_dura		;940a
tono_a_mano_y_duracion:		; E6h
	inc iy		;940d
	ld a,b			;940f
	ld e,(iy+000h)		;9410
	call 00093h		;9413   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;9416
	inc iy		;9417
	ld e,(iy+000h)		;9419
	call 00093h		;941c   ; BIOS WRTPSG - Writes data to PSG-register
	jp lee_la_duracion		;941f
pone_el_ruido:		; E7h
	inc iy		;9422
	ld e,(iy+000h)		;9424
	ld a,006h		;9427   ; periodo del ruido
	call 00093h		;9429   ; BIOS WRTPSG - Writes data to PSG-register
	jp siguiente_byte		;942c
enciende_el_ruido:		; E8h
	ld a,d			;942f
	bit 3,a		;9430
	jr nz,ruido_en_las_tres		;9432
	cpl			;9434   ; un cero en su bit abre el ruido
	rlca			;9435
	rlca			;9436
	rlca			;9437
mezcla:
	ld e,a			;9438
	ld a,007h		;9439
	call 00096h		;943b   ; BIOS RDPSG - Reads value from PSG-register
	and e			;943e
escribe_el_mezclador:
	ld e,a			;943f
	ld a,007h		;9440   ; que voces suenan, y cual lleva ruido
	call 00093h		;9442   ; BIOS WRTPSG - Writes data to PSG-register
	jp siguiente_byte		;9445
ruido_en_las_tres:
	ld a,0c7h		;9448
	jr mezcla		;944a
apaga_el_ruido:		; E9h
	ld a,d			;944c
	bit 3,a		;944d
	jr nz,fuera_el_ruido		;944f
	rlca			;9451   ; un uno en su bit lo cierra
	rlca			;9452
	rlca			;9453
mezcla_2:
	ld e,a			;9454
	ld a,007h		;9455
	call 00096h		;9457   ; BIOS RDPSG - Reads value from PSG-register
	or e			;945a
	jp escribe_el_mezclador		;945b
fuera_el_ruido:
	ld a,038h		;945e
	jr mezcla_2		;9460
pone_el_ritmo:		; EAh
	inc iy		;9462
	ld a,(iy+000h)		;9464
	ld (ix+006h),a		;9467   ; la voz: el ritmo
	jp siguiente_byte		;946a
empieza_una_repeticion:		; EBh: apila cuantas veces, y donde
	push de			;946d
	inc iy		;946e
	ld a,(iy+000h)		;9470   ; cuantas veces; cero, sin fin
	or a			;9473
	jp nz,apila		;9474
	dec a			;9477
apila:
	ld l,(ix+002h)		;9478   ; la voz: su pila, parte baja
	ld h,(ix+003h)		;947b   ; la voz: su pila, parte alta
	inc iy		;947e
	push iy		;9480
	pop de			;9482
	inc hl			;9483
	ld (hl),e			;9484
	inc hl			;9485
	ld (hl),d			;9486
	inc hl			;9487
	ld (hl),a			;9488
	ld (ix+002h),l		;9489   ; la voz: su pila, parte baja
	ld (ix+003h),h		;948c   ; la voz: su pila, parte alta
	pop de			;948f
	jp guarda_por_donde_va		;9490
acaba_una_repeticion:		; ECh
	ld l,(ix+002h)		;9493   ; la voz: su pila, parte baja
	ld h,(ix+003h)		;9496   ; la voz: su pila, parte alta
	ld a,(hl)			;9499
	or a			;949a
	jp z,saca_de_la_pila		;949b
	cp 0ffh		;949e
	jp z,vuelve_al_principio		;94a0
	dec a			;94a3
vuelve_al_principio:
	ld (hl),a			;94a4
	dec hl			;94a5
	ld a,(hl)			;94a6   ; donde empezaba
	dec hl			;94a7
	ld l,(hl)			;94a8
	ld h,a			;94a9
	push hl			;94aa
	pop iy		;94ab
	jp guarda_por_donde_va		;94ad
saca_de_la_pila:
	dec hl			;94b0
	dec hl			;94b1
	dec hl			;94b2
	ld (ix+002h),l		;94b3   ; la voz: su pila, parte baja
	ld (ix+003h),h		;94b6   ; la voz: su pila, parte alta
	jp siguiente_byte		;94b9
llama_a_un_trozo:		; EDh
	push de			;94bc
	ld l,(ix+002h)		;94bd   ; la voz: su pila, parte baja
	ld h,(ix+003h)		;94c0   ; la voz: su pila, parte alta
	push iy		;94c3
	pop de			;94c5
	inc de			;94c6
	inc de			;94c7
	inc de			;94c8
	inc hl			;94c9
	ld (hl),e			;94ca
	inc hl			;94cb
	ld (hl),d			;94cc
	ld (ix+002h),l		;94cd   ; la voz: su pila, parte baja
	ld (ix+003h),h		;94d0   ; la voz: su pila, parte alta
	ld l,(iy+001h)		;94d3
	ld h,(iy+002h)		;94d6
	push hl			;94d9
	pop iy		;94da
	pop de			;94dc
	jp guarda_por_donde_va		;94dd
vuelve_del_trozo:		; EEh
	push de			;94e0
	ld l,(ix+002h)		;94e1   ; la voz: su pila, parte baja
	ld h,(ix+003h)		;94e4   ; la voz: su pila, parte alta
	ld d,(hl)			;94e7
	dec hl			;94e8
	ld e,(hl)			;94e9
	dec hl			;94ea
	ld (ix+002h),l		;94eb   ; la voz: su pila, parte baja
	ld (ix+003h),h		;94ee   ; la voz: su pila, parte alta
	push de			;94f1
	pop iy		;94f2
	pop de			;94f4
	jp guarda_por_donde_va		;94f5
no_hace_nada:
	jp siguiente_byte		;94f8
tono_de_la_nota:		; HL, el periodo: la nota entre doce, y tantas octavas mas arriba
	push bc			;94fb
	ld bc,0000ch		;94fc
quita_una_octava:
	cp c			;94ff
	jp c,busca_la_nota		;9500
	sub c			;9503
	inc b			;9504
	jr quita_una_octava		;9505
busca_la_nota:
	ld hl,0954ch		;9507   ; la tabla de las doce notas
	sla a		;950a   ; dos bytes por nota
	add a,l			;950c
	ld l,a			;950d
	ld a,000h		;950e
	adc a,h			;9510
	ld h,a			;9511
	ld a,(hl)			;9512
	inc hl			;9513
	ld h,(hl)			;9514
	ld l,a			;9515
	ld a,b			;9516
	ld c,000h		;9517
sube_una_octava:
	or a			;9519
	jr z,redondea		;951a
	rr h		;951c   ; el periodo, a la mitad
	rr l		;951e
	rr c		;9520
	dec a			;9522
	jr sube_una_octava		;9523
redondea:
	bit 7,c		;9525
	jr z,tono_sabido		;9527
	inc hl			;9529
tono_sabido:
	pop bc			;952a
	ret			;952b
abre_una_voz_sin_usar:
	ex af,af'			;952c
	ld a,007h		;952d
	call 00096h		;952f   ; BIOS RDPSG - Reads value from PSG-register
	or d			;9532
	ld e,a			;9533
	ld a,007h		;9534   ; que voces suenan, y cual lleva ruido
	call 00093h		;9536   ; BIOS WRTPSG - Writes data to PSG-register
cierra_una_voz_sin_usar:
	ex af,af'			;9539
	ex af,af'			;953a
	ld a,d			;953b
	cpl			;953c
	ld e,a			;953d
	ld a,007h		;953e
	call 00096h		;9540   ; BIOS RDPSG - Reads value from PSG-register
	and e			;9543
	ld e,a			;9544
	ld a,007h		;9545   ; que voces suenan, y cual lleva ruido
	call 00093h		;9547   ; BIOS WRTPSG - Writes data to PSG-register
	ex af,af'			;954a
	ret			;954b

; ----------------------------------------------------------------------
; DATOS notas: Las doce de la octava mas grave
;   0x954c..0x9564  (24 bytes)
DATA_notas:
	defb 05dh,00dh,09ch,00ch,0e7h,00bh,03ch,00bh,09bh,00ah,002h,00ah,073h,009h,0ebh,008h	; 954c  ].....<.....s...
	defb 06bh,008h,0f2h,007h,080h,007h,014h,007h	; 955c  k.......

; ----------------------------------------------------------------------
; DATOS musica_de_empezar_a: Voz A
;   0x9564..0x95cf  (107 bytes)
DATA_musica_de_empezar_a:
	defb 0eah,007h,0ceh,0ebh,000h,0ebh,003h,0e2h,001h,030h,0e1h,001h,030h,0e1h,001h,034h	; 9564  .........0..0..4
	defb 0e1h,001h,034h,0e1h,001h,035h,0e1h,001h,035h,0e1h,001h,036h,0e1h,001h,037h,0e1h	; 9574  ..4..5..5..6..7.
	defb 001h,0ech,0ebh,001h,0e2h,002h,02bh,0e2h,001h,02bh,0e1h,001h,0e2h,002h,02bh,0e2h	; 9584  ......+..+....+.
	defb 001h,02bh,02dh,0e2h,001h,02fh,032h,0e2h,002h,034h,032h,034h,0e2h,002h,032h,0e2h	; 9594  .+-../2..424..2.
	defb 001h,032h,0e1h,001h,0e2h,004h,032h,0e2h,001h,034h,032h,0e2h,002h,034h,037h,034h	; 95a4  .2....2..42..474
	defb 0ech,0e2h,002h,02bh,0e2h,001h,02bh,0e1h,001h,0e2h,002h,02bh,0e2h,001h,02bh,02dh	; 95b4  ...+..+....+..+-
	defb 0e2h,001h,02fh,032h,0e2h,002h,034h,032h,034h,0ech,0efh	; 95c4  ../2..424..

; ----------------------------------------------------------------------
; DATOS musica_de_empezar_b: Voz B
;   0x95cf..0x95f2  (35 bytes)
DATA_musica_de_empezar_b:
	defb 0eah,007h,0ceh,0ebh,000h,0ebh,003h,0e2h,002h,013h,0e2h,001h,013h,0e1h,001h,0e2h	; 95cf  ................
	defb 004h,013h,0e2h,001h,00bh,0e1h,001h,00bh,0e1h,001h,00ch,0e1h,001h,00eh,0e1h,001h	; 95df  ................
	defb 0ech,0ech,0efh	; 95ef

; ----------------------------------------------------------------------
; DATOS musica_de_empezar_c: Voz C
;   0x95f2..0x960e  (28 bytes)
DATA_musica_de_empezar_c:
	defb 0eah,007h,0ceh,0ebh,000h,0ebh,003h,0e2h,002h,02bh,0e2h,001h,02bh,0e1h,001h,0e2h	; 95f2  .........+..+...
	defb 004h,02bh,0e2h,004h,029h,0e2h,002h,028h,026h,0ech,0ech,0efh	; 9602  .+..)..(&...

; ----------------------------------------------------------------------
; DATOS musica_de_la_presentacion_a: Voz A
;   0x960e..0x967f  (113 bytes)
DATA_musica_de_la_presentacion_a:
	defb 0eah,006h,0ceh,0ebh,000h,0e2h,001h,018h,0e1h,001h,018h,0e1h,001h,01ah,0e1h,001h	; 960e  ................
	defb 01ah,0e1h,001h,01ch,0e1h,001h,01ch,0e1h,001h,01dh,0e1h,001h,0e2h,002h,018h,0e2h	; 961e  ................
	defb 001h,018h,0e1h,001h,0e2h,001h,018h,0e1h,001h,01ah,0e1h,001h,01ah,0e1h,001h,01ch	; 962e  ................
	defb 0e1h,001h,01ch,0e1h,001h,01dh,0e1h,001h,0e2h,002h,013h,0e2h,002h,013h,0e2h,001h	; 963e  ................
	defb 013h,0e1h,001h,015h,0e1h,001h,015h,0e1h,001h,017h,0e1h,001h,017h,0e1h,001h,018h	; 964e  ................
	defb 0e1h,001h,0e2h,002h,013h,0e2h,002h,013h,0e2h,001h,013h,0e1h,001h,015h,0e1h,001h	; 965e  ................
	defb 015h,0e1h,001h,017h,0e1h,001h,017h,0e1h,001h,018h,0e1h,001h,0e2h,002h,018h,0ech	; 966e  ................
	defb 0efh	; 967e

; ----------------------------------------------------------------------
; DATOS musica_de_la_presentacion_b: Voz B
;   0x967f..0x96ae  (47 bytes)
DATA_musica_de_la_presentacion_b:
	defb 0eah,006h,0ceh,0ebh,000h,0e2h,002h,030h,034h,037h,03ch,030h,034h,037h,03ch,0e2h	; 967f  .......047<047<.
	defb 002h,030h,034h,037h,03ch,030h,034h,037h,03ch,0e2h,002h,02fh,032h,037h,032h,02fh	; 968f  .047<047<../272/
	defb 032h,037h,03bh,0e2h,002h,02fh,032h,037h,032h,02fh,032h,037h,03bh,0ech,0efh	; 969f  27;../272/27;..

; ----------------------------------------------------------------------
; DATOS musica_de_la_presentacion_c: Voz C
;   0x96ae..0x96de  (48 bytes)
DATA_musica_de_la_presentacion_c:
	defb 0eah,006h,0d0h,0e4h,088h,013h,0ebh,000h,0e2h,002h,024h,026h,028h,029h,02bh,029h	; 96ae  ..........$&()+)
	defb 028h,026h,0e2h,004h,028h,029h,02bh,0e2h,002h,02bh,01fh,0e2h,002h,01fh,021h,023h	; 96be  (&..()+..+....!#
	defb 024h,026h,024h,023h,021h,0e2h,004h,023h,024h,026h,0e2h,002h,026h,024h,0ech,0efh	; 96ce  $&$#!..#$&..&$..

; ----------------------------------------------------------------------
; DATOS ruido_de_bolsa: Al coger una bolsa o una bandera
;   0x96de..0x96e9  (11 bytes)
DATA_ruido_de_bolsa:
	defb 0eah,003h,0cfh,0e2h,001h,048h,03ch,048h,043h,048h,0efh	; 96de  .....H<HCH.

; ----------------------------------------------------------------------
; DATOS ruido_de_choque: Al estrellarse
;   0x96e9..0x96fb  (18 bytes)
DATA_ruido_de_choque:
	defb 0eah,003h,0cfh,0e2h,001h,027h,02ch,031h,036h,03bh,040h,045h,04ah,04fh,054h,059h	; 96e9  .....',16;@EJOTY
	defb 05eh,0efh	; 96f9

; ----------------------------------------------------------------------
; DATOS ruido_de_repostar: Mientras echa gasolina, y al contarla al final
;   0x96fb..0x9703  (8 bytes)
DATA_ruido_de_repostar:
	defb 0eah,003h,0cfh,0e2h,002h,045h,04ah,0efh	; 96fb  .....EJ.

; ----------------------------------------------------------------------
; DATOS dibujos_de_los_caracteres: 186: calles, campo, casas, letras y el
;   panel
;   0x9703..0x9cd3  (1488 bytes)
DATA_dibujos_de_los_caracteres:
	defb 0ffh,07fh,0ffh,07fh,0ffh,07fh,0ffh,07fh,0eah,0c0h,0d5h,0c0h,0dah,0c0h,0d5h,0c0h	; 9703  ................
	defb 0ffh,0ffh,055h,000h,0aah,000h,055h,000h,0ffh,0ffh,0fdh,0f0h,0eah,0c0h,0d5h,0c0h	; 9713  ..U...U.........
	defb 0ffh,0ffh,07fh,01fh,0afh,001h,055h,000h,0ffh,0ffh,0feh,0f8h,0eah,0c0h,0d5h,0c0h	; 9723  ......U.........
	defb 0cah,0c0h,0d5h,0c0h,0eah,0e0h,0fdh,0feh,0aah,000h,055h,000h,0aah,000h,055h,000h	; 9733  ..........U...U.
	defb 00fh,017h,00fh,017h,00fh,017h,00fh,017h,017h,00fh,017h,00fh,017h,00fh,017h,00fh	; 9743  ................
	defb 000h,000h,000h,055h,0aah,0ffh,0ffh,0ffh,0c0h,080h,000h,0aah,055h,0ffh,0ffh,0ffh	; 9753  ...U........U...
	defb 000h,000h,000h,0aah,055h,0ffh,0ffh,0ffh,0d7h,08fh,017h,00fh,017h,00fh,017h,00fh	; 9763  ....U...........
	defb 00fh,017h,02fh,057h,0afh,0feh,0fch,0f8h,017h,00bh,015h,06ah,075h,07fh,03fh,01fh	; 9773  ../W.......ju.?.
	defb 007h,003h,001h,0a0h,051h,0abh,0d7h,0efh,0e0h,0c0h,080h,005h,00ah,015h,00bh,017h	; 9783  ....Q...........
	defb 0ffh,0ffh,0f7h,0efh,0d7h,08fh,017h,00fh,0ffh,0ffh,0ffh,0f7h,0cfh,097h,00fh,017h	; 9793  ................
	defb 0fch,0f8h,0f0h,0fah,0f5h,0ffh,0ffh,0ffh,0fch,0f8h,0f0h,0f5h,0fah,0ffh,0ffh,0ffh	; 97a3  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97b3  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,080h,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; 97c3  ................
	defb 0ffh,0feh,000h,000h,000h,000h,000h,000h,00fh,007h,000h,000h,000h,000h,000h,000h	; 97d3  ................
	defb 000h,000h,000h,000h,080h,0c0h,0c0h,0c0h,0ffh,0ffh,0f8h,0f0h,0e0h,0c0h,0c0h,0c0h	; 97e3  ................
	defb 0ffh,0feh,055h,000h,0aah,000h,055h,000h,0eah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97f3  ..U...U.........
	defb 0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,001h,000h,001h,000h,001h	; 9803  ................
	defb 000h,001h,000h,001h,000h,001h,000h,001h,0ffh,0ffh,0ffh,07fh,0ffh,07fh,0ffh,07fh	; 9813  ................
	defb 00fh,017h,02fh,057h,0afh,0feh,0fch,0f8h,017h,00bh,015h,06ah,0f5h,07fh,03fh,01fh	; 9823  ../W.......j..?.
	defb 007h,003h,001h,0a0h,051h,0abh,0d7h,0efh,0e0h,0c0h,080h,005h,00ah,015h,00bh,017h	; 9833  ....Q...........
	defb 000h,000h,000h,055h,0aah,0ffh,0ffh,0ffh,00fh,017h,00fh,017h,00fh,017h,00fh,017h	; 9843  ...U............
	defb 000h,000h,000h,0aah,055h,0ffh,0ffh,0ffh,017h,00fh,017h,00fh,017h,00fh,017h,00fh	; 9853  ....U...........
	defb 0eah,0c0h,0d5h,0c0h,0eah,0c0h,0d5h,080h,0afh,007h,055h,000h,0aah,000h,055h,000h	; 9863  ..........U...U.
	defb 0aah,000h,055h,000h,0aah,0c0h,0d5h,0c0h,000h,080h,0c0h,0f0h,0f8h,0feh,0fch,0f0h	; 9873  ..U.............
	defb 0c0h,080h,080h,080h,080h,080h,080h,080h,07fh,03fh,01fh,00fh,007h,003h,001h,000h	; 9883  .........?......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fch,0f8h,0f0h,0e0h,0c0h,080h	; 9893  ................
	defb 0ffh,082h,0c2h,0e2h,0f2h,0f2h,0f2h,0f2h,02ah,080h,0d5h,0e0h,0eah,0e0h,0f5h,0e0h	; 98a3  ........*.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98b3  ................
	defb 0f2h,0f2h,0f2h,0f2h,0f2h,0f2h,0f2h,0f2h,0eah,0e0h,0f5h,0e0h,0eah,0e0h,0f5h,0e0h	; 98c3  ................
	defb 0feh,0fch,0f8h,0f0h,0e0h,0c0h,080h,000h,0ffh,07fh,03fh,01fh,00fh,007h,003h,001h	; 98d3  ..........?.....
	defb 03eh,00eh,011h,013h,010h,009h,006h,000h,07ch,018h,024h,004h,018h,012h,00ch,000h	; 98e3  >.......|.$.....
	defb 0ffh,0ffh,0bfh,0bfh,0b8h,0b8h,080h,0ffh,0ffh,007h,007h,007h,000h,000h,020h,0b0h	; 98f3  .............. .
	defb 003h,003h,003h,0ffh,000h,000h,000h,000h,0ffh,0ffh,0e0h,0e0h,01fh,000h,000h,000h	; 9903  ................
	defb 0f2h,0f2h,0f2h,0f2h,002h,002h,002h,002h,07fh,03fh,05fh,000h,0aah,000h,055h,000h	; 9913  .........?_...U.
	defb 0b8h,0b9h,0bah,0bah,0b8h,0b9h,0ffh,03fh,0ffh,000h,01fh,01fh,01fh,00fh,0ffh,0c3h	; 9923  .......?........
	defb 007h,018h,023h,024h,033h,038h,03fh,038h,038h,039h,038h,038h,039h,019h,00fh,003h	; 9933  ..#$38?889889...
	defb 0e0h,018h,0c4h,024h,0cch,014h,0f4h,01ch,014h,0f4h,034h,034h,0fch,0f8h,0f0h,0c0h	; 9943  ...$......44....
	defb 00eh,013h,050h,00fh,021h,087h,01dh,030h,025h,065h,060h,07dh,045h,060h,03dh,01fh	; 9953  ..P.!..0%e`}E`=.
	defb 098h,06ch,0dch,031h,0c4h,0e0h,0b8h,00dh,0a4h,0beh,002h,0b2h,0b2h,006h,0bch,0f8h	; 9963  .l.1............
	defb 0e0h,0cfh,09fh,09fh,0bfh,0bbh,0b3h,0b3h,0b2h,0beh,0bfh,08fh,08bh,08ah,0c5h,0c0h	; 9973  ................
	defb 007h,0f3h,0f9h,0f9h,0fdh,0ddh,0cdh,0cdh,04dh,07dh,0fdh,0f0h,0d1h,051h,0a3h,003h	; 9983  ........M}...Q..
	defb 000h,040h,078h,03fh,03fh,01fh,01fh,00fh,00fh,007h,004h,002h,002h,001h,001h,000h	; 9993  .@x??...........
	defb 000h,03ch,0f8h,0f8h,0fch,0fch,0fch,0feh,0feh,0f8h,060h,000h,000h,000h,000h,080h	; 99a3  .<........`.....
	defb 0e0h,000h,000h,088h,0c8h,0d0h,0e0h,0c0h,002h,002h,002h,002h,002h,003h,001h,000h	; 99b3  ................
	defb 0e0h,0c0h,080h,0d5h,0aah,0ffh,0ffh,0ffh,0aah,007h,058h,020h,020h,040h,042h,041h	; 99c3  ..........X  @BA
	defb 000h,03eh,041h,041h,000h,041h,041h,03eh,000h,008h,008h,008h,000h,008h,008h,008h	; 99d3  .>AA.AA>........
	defb 000h,03eh,001h,001h,03eh,040h,040h,03eh,000h,03eh,001h,001h,03eh,001h,001h,03eh	; 99e3  .>..>@@>.>..>..>
	defb 000h,041h,041h,041h,03eh,001h,001h,001h,000h,03eh,040h,040h,03eh,001h,001h,03eh	; 99f3  .AAA>....>@@>..>
	defb 000h,03eh,040h,040h,03eh,041h,041h,03eh,000h,03eh,001h,001h,000h,001h,001h,001h	; 9a03  .>@@>AA>.>......
	defb 000h,03eh,041h,041h,03eh,041h,041h,03eh,000h,03eh,041h,041h,03eh,001h,001h,03eh	; 9a13  .>AA>AA>.>AA>..>
	defb 000h,03eh,041h,041h,041h,07fh,041h,041h,000h,07eh,041h,041h,07eh,041h,041h,07eh	; 9a23  .>AAA.AA.~AA~AA~
	defb 000h,03eh,041h,040h,040h,040h,041h,03eh,000h,07eh,041h,041h,041h,041h,041h,07eh	; 9a33  .>A@@@A>.~AAAAA~
	defb 000h,07fh,040h,040h,07fh,040h,040h,07fh,000h,07fh,040h,040h,07eh,040h,040h,040h	; 9a43  ..@@.@@...@@~@@@
	defb 000h,03eh,041h,040h,040h,04fh,041h,03eh,000h,041h,041h,041h,07fh,041h,041h,041h	; 9a53  .>A@@OA>.AAA.AAA
	defb 000h,01ch,008h,008h,008h,008h,008h,01ch,000h,001h,001h,001h,001h,041h,041h,03eh	; 9a63  .............AA>
	defb 000h,041h,046h,058h,060h,058h,046h,041h,000h,040h,040h,040h,040h,040h,040h,07fh	; 9a73  .AFX`XFA.@@@@@@.
	defb 000h,063h,063h,055h,049h,041h,041h,041h,000h,061h,051h,051h,049h,045h,045h,043h	; 9a83  .ccUIAAA.aQQIEEC
	defb 000h,03eh,041h,041h,041h,041h,041h,03eh,000h,07eh,041h,041h,07eh,040h,040h,040h	; 9a93  .>AAAAA>.~AA~@@@
	defb 000h,07eh,041h,041h,07eh,041h,041h,041h,000h,03eh,041h,040h,03eh,001h,041h,03eh	; 9aa3  .~AA~AAA.>A@>.A>
	defb 000h,07fh,008h,008h,008h,008h,008h,008h,000h,041h,041h,041h,041h,041h,041h,03eh	; 9ab3  .........AAAAAA>
	defb 000h,041h,041h,022h,022h,014h,014h,008h,000h,041h,041h,049h,049h,049h,049h,036h	; 9ac3  .AA""....AAIIII6
	defb 000h,041h,022h,014h,008h,014h,022h,041h,000h,041h,022h,014h,008h,008h,008h,008h	; 9ad3  .A"..."A.A".....
	defb 000h,07fh,002h,004h,008h,010h,020h,07fh,000h,000h,000h,000h,000h,000h,000h,000h	; 9ae3  ...... .........
	defb 000h,000h,000h,07eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,018h	; 9af3  ...~............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b03  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,0c0h,0e0h,0f0h,0f8h,0fch,0feh	; 9b13  ................
	defb 0ffh,001h,003h,007h,00fh,01fh,03fh,07fh,07fh,03fh,01fh,00fh,007h,003h,001h,0ffh	; 9b23  ......?..?......
	defb 0feh,0fch,0f8h,0f0h,0e0h,0c0h,080h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,0ffh	; 9b33  ................
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,0ffh,000h,000h,000h,000h,000h,000h,0ffh	; 9b43  ................
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0aah,080h,065h,010h,032h,004h,026h,054h	; 9b53  ..........e.2.&T
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 9b63  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,003h,003h,003h,003h,003h,003h,003h,003h	; 9b73  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 9b83  ................
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 9b93  ........????????
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,000h,000h,000h,000h,000h,000h,000h,000h	; 9ba3  ................
	defb 042h,038h,01eh,08fh,02ch,094h,004h,0feh,089h,04ch,01ch,096h,0f2h,02bh,091h,001h	; 9bb3  B8..,....L...+..
	defb 020h,048h,099h,03ch,02ch,066h,0c7h,003h,090h,022h,004h,03dh,07ch,0e9h,08ah,050h	; 9bc3   H.<,f...".=|..P
	defb 07ch,038h,09eh,047h,01eh,07ch,0f0h,01eh,0aah,004h,071h,03fh,01ah,09ah,048h,08eh	; 9bd3  |8.G.|....q?..H.
	defb 055h,0e2h,0e5h,0eah,0d4h,02fh,05fh,006h,014h,021h,07ch,03eh,043h,026h,038h,0f1h	; 9be3  U..../_..!|>C&8.
	defb 08ch,03ch,072h,0b8h,046h,01ch,071h,0fah,018h,0b1h,076h,07eh,00fh,043h,013h,0a9h	; 9bf3  .<r.F.q...v~.C..
	defb 03ch,00dh,05ch,07eh,07fh,0c0h,092h,029h,062h,078h,0bdh,00eh,07fh,0c0h,069h,074h	; 9c03  <.\~...)bx....it
	defb 00ch,0c9h,01bh,096h,03ch,0b2h,044h,011h,050h,0cah,066h,07ah,0f3h,0ebh,083h,02ah	; 9c13  ....<.D.P.fz...*
	defb 0a0h,02bh,073h,039h,0afh,087h,013h,041h,030h,059h,018h,0cdh,076h,01eh,043h,011h	; 9c23  .+s9...A0Y..v.C.
	defb 0c0h,021h,06ah,01dh,0a7h,007h,052h,000h,0a6h,04fh,0aeh,01fh,07eh,0feh,0feh,050h	; 9c33  .!j...R..O..~..P
	defb 0aah,003h,046h,019h,001h,010h,060h,020h,0b6h,059h,000h,080h,081h,003h,000h,080h	; 9c43  ..F...` .Y......
	defb 0aah,0e0h,015h,028h,048h,050h,038h,00eh,001h,020h,064h,042h,0c4h,00ch,060h,013h	; 9c53  ...(HP8.. dB..`.
	defb 088h,019h,040h,0c0h,002h,0d2h,05fh,075h,08ch,080h,00fh,0b8h,0efh,094h,074h,0c8h	; 9c63  ..@..._u......t.
	defb 09ch,009h,04ch,003h,0a9h,000h,055h,000h,08dh,03bh,0cah,035h,0ffh,0ffh,01fh,003h	; 9c73  ..L...U..;.5....
	defb 01fh,050h,07fh,0c1h,0feh,0fch,0f1h,0e0h,0c0h,0c7h,007h,007h,000h,0ffh,07fh,03fh	; 9c83  .P.............?
	defb 003h,000h,00ch,00ch,000h,0feh,0fch,0f8h,0e0h,040h,020h,07ch,03eh,09fh,0d5h,0e0h	; 9c93  .........@ |>...
	defb 01fh,00fh,007h,003h,001h,000h,001h,003h,0f0h,0e0h,0c0h,080h,000h,080h,0c0h,0e0h	; 9ca3  ................
	defb 0eah,0e0h,0f5h,0e0h,0f5h,0e0h,0eah,0e0h,007h,00fh,01fh,03fh,07fh,0ffh,07fh,03fh	; 9cb3  ...........?...?
	defb 0f0h,0f8h,0fch,0feh,0ffh,0ffh,0ffh,0ffh,0f5h,0e0h,0eah,0e0h,0f5h,0e0h,0eah,0e0h	; 9cc3  ................

; ----------------------------------------------------------------------
; DATOS colores_de_los_primeros: Los de los 90 primeros
;   0x9cd3..0x9fa3  (720 bytes)
DATA_colores_de_los_primeros:
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; 9cd3  ................
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; 9ce3  ................
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; 9cf3  ................
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; 9d03  ................
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 9d13  OOOOOOOOOOOOOOOO
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 9d23  OOOOOOOOOOOOOOOO
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 9d33  OOOOOOOOOOOOOOOO
	defb 04fh,04fh,04fh,04fh,04fh,041h,041h,041h,04fh,04fh,04fh,04fh,04fh,04eh,04eh,04eh	; 9d43  OOOOOAAAOOOOONNN
	defb 0efh,0efh,0efh,04fh,04fh,04fh,04fh,04fh,0efh,0efh,0efh,04fh,04fh,04fh,04fh,04fh	; 9d53  ...OOOOO...OOOOO
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 9d63  OOOOOOOOOOOOOOOO
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 9d73  OOOOOOOOOOOOOOOO
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; 9d83  ................
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; 9d93  ................
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; 9da3  ................
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; 9db3  ................
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; 9dc3  ................
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; 9dd3  ................
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; 9de3  ................
	defb 04fh,04fh,04fh,04fh,04fh,043h,043h,043h,04fh,04fh,04fh,04fh,04fh,043h,043h,043h	; 9df3  OOOOOCCCOOOOOCCC
	defb 03fh,03fh,03fh,04fh,04fh,04fh,04fh,04fh,03fh,03fh,03fh,04fh,04fh,04fh,04fh,04fh	; 9e03  ???OOOOO???OOOOO
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 9e13  OOOOOOOOOOOOOOOO
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 9e23  OOOOOOOOOOOOOOOO
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; 9e33  ................
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,001h,0a0h,080h,080h,080h,080h,080h,080h	; 9e43  ................
	defb 080h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h	; 9e53  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h	; 9e63  ................
	defb 010h,01eh,01eh,01eh,01eh,01eh,01eh,01eh,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; 9e73  ................
	defb 070h,070h,070h,070h,070h,070h,070h,070h,050h,050h,050h,050h,050h,050h,050h,050h	; 9e83  ppppppppPPPPPPPP
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; 9e93  ................
	defb 074h,074h,074h,074h,074h,074h,074h,074h,054h,054h,054h,054h,054h,054h,054h,054h	; 9ea3  ttttttttTTTTTTTT
	defb 0b4h,014h,014h,014h,014h,014h,014h,014h,0b4h,014h,014h,014h,014h,014h,014h,014h	; 9eb3  ................
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,010h,018h,01fh,018h,00eh,00eh,01eh,01eh	; 9ec3  ................
	defb 01ch,013h,013h,010h,00eh,00eh,00eh,00eh,010h,010h,01bh,01ah,0b0h,00eh,00eh,00eh	; 9ed3  ................
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; 9ee3  ................
	defb 01eh,01eh,01eh,01eh,01eh,01eh,040h,04fh,0f0h,00eh,09eh,08eh,06eh,01eh,010h,010h	; 9ef3  ......@O....n...
	defb 07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh	; 9f03  ~~~~~~~~~~~~~~~~
	defb 07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh	; 9f13  ~~~~~~~~~~~~~~~~
	defb 06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh	; 9f23  nnnnnnnnnnnnnnnn
	defb 06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh,06eh	; 9f33  nnnnnnnnnnnnnnnn
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; 9f43  ................
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; 9f53  ................
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; 9f63  ................
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; 9f73  ................
	defb 00eh,00eh,00eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; 9f83  ................
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,0c3h,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h,023h	; 9f93  OOOOOOOO.......#

; ----------------------------------------------------------------------
; DATOS colores_de_los_ultimos: Los de los 56 ultimos
;   0x9fa3..0xa163  (448 bytes)
DATA_colores_de_los_ultimos:
	defb 010h,010h,010h,010h,010h,010h,010h,010h,0f0h,054h,054h,054h,054h,054h,054h,054h	; 9fa3  .........TTTTTTT
	defb 0f0h,054h,054h,054h,054h,054h,054h,051h,051h,057h,057h,057h,057h,057h,057h,010h	; 9fb3  .TTTTTTQQWWWWWW.
	defb 051h,057h,057h,057h,057h,057h,057h,010h,0f0h,004h,004h,004h,004h,004h,004h,010h	; 9fc3  QWWWWWW.........
	defb 051h,051h,051h,051h,051h,051h,051h,051h,0e0h,007h,007h,007h,007h,007h,007h,010h	; 9fd3  QQQQQQQQ........
	defb 051h,051h,051h,051h,051h,051h,051h,051h,0c3h,0f3h,0c3h,0c3h,0c3h,0c3h,0c3h,013h	; 9fe3  QQQQQQQQ........
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; 9ff3  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; a003  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; a013  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; a023  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,000h,000h,000h,000h,000h,000h,000h,000h	; a033  ................
	defb 08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh	; a043  ................
	defb 08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh	; a053  ................
	defb 08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh	; a063  ................
	defb 08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh	; a073  ................
	defb 08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh	; a083  ................
	defb 08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh	; a093  ................
	defb 08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh	; a0a3  ................
	defb 08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh	; a0b3  ................
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,013h,0c3h,003h,0c3h,013h,0c3h,013h,01ch,0c3h,013h,0c3h	; a0c3  ................
	defb 0c3h,0f3h,0f3h,0f3h,083h,0c3h,0c3h,0c3h,0f3h,0c3h,0c3h,083h,083h,083h,083h,083h	; a0d3  ................
	defb 0c3h,0f3h,0c3h,0c3h,0c3h,0c3h,0c1h,0c3h,083h,0c3h,0c3h,0c3h,0c3h,083h,0c3h,0c3h	; a0e3  ................
	defb 08fh,083h,08fh,083h,083h,0c3h,0c3h,01ch,013h,083h,013h,0c1h,018h,0c1h,031h,031h	; a0f3  ..............11
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,01ch,013h,0c3h,031h,010h,010h,013h,013h	; a103  ...........1....
	defb 013h,0c1h,018h,0c1h,013h,013h,01ch,013h,083h,083h,0bch,0bch,00ch,0f8h,0f8h,0f8h	; a113  ................
	defb 0f3h,0c3h,0c3h,0c3h,0c3h,0f6h,0f6h,0f6h,0f3h,013h,013h,013h,013h,013h,0c3h,013h	; a123  ................
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,098h,098h,098h,0f6h,0f6h,0f6h,0f6h,0f6h,096h,096h,096h	; a133  ................
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,098h,098h,098h,098h,098h,0c3h,0c3h,0c3h	; a143  ................
	defb 096h,096h,096h,096h,096h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; a153  ................

; ----------------------------------------------------------------------
; DATOS dibujos_de_los_sprites: 18 sprites de 16x16: el coche, los
;   perseguidores y los puntos del plano
;   0xa163..0xa3a3  (576 bytes)
DATA_dibujos_de_los_sprites:
	defb 007h,01fh,037h,03fh,03fh,018h,01ch,00fh,00bh,01bh,01bh,03fh,03ch,03fh,01fh,007h	; a163  ..7??......?<?..
	defb 0e0h,0f8h,0ech,0fch,0fch,018h,038h,0f0h,0d0h,0d8h,0d8h,0fch,03ch,0fch,0f8h,0e0h	; a173  ......8.....<...
	defb 000h,000h,038h,07eh,07fh,078h,0efh,0efh,0efh,0efh,078h,07fh,07eh,038h,000h,000h	; a183  ..8~.x....x.~8..
	defb 000h,000h,01ch,07eh,0fah,0dfh,09fh,09fh,09fh,09fh,0dfh,0fah,07eh,01ch,000h,000h	; a193  ...~........~...
	defb 007h,01fh,03fh,03ch,03fh,01bh,01bh,00bh,00fh,01ch,018h,03fh,03fh,037h,01fh,007h	; a1a3  ..?<?......??7..
	defb 0e0h,0f8h,0fch,03ch,0fch,0d8h,0d8h,0d0h,0f0h,038h,018h,0fch,0fch,0ech,0f8h,0e0h	; a1b3  ...<.....8......
	defb 000h,000h,038h,07eh,05fh,0fbh,0f9h,0f9h,0f9h,0f9h,0fbh,05fh,07eh,038h,000h,000h	; a1c3  ..8~_......_~8..
	defb 000h,000h,01ch,07eh,0feh,01fh,0f7h,0f7h,0f7h,0f7h,01fh,0feh,07eh,01ch,000h,000h	; a1d3  ...~........~...
	defb 0ffh,07fh,008h,0ffh,027h,017h,0cfh,07fh,0e7h,06ch,0eeh,066h,0ffh,067h,0cfh,00fh	; a1e3  ....'....l.f.g..
	defb 0ffh,0feh,010h,0ffh,0e4h,0e8h,0f3h,0feh,067h,076h,037h,0e6h,0ffh,0e6h,0f3h,0f0h	; a1f3  ........gv7.....
	defb 055h,07fh,03fh,010h,0d6h,0ffh,0fdh,0f1h,0f8h,0fbh,0ffh,0d6h,010h,03fh,07fh,055h	; a203  U.?..........?.U
	defb 049h,0cbh,09bh,0abh,0cfh,0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,0cfh,0abh,09bh,0cbh,049h	; a213  I..............I
	defb 00fh,0cfh,067h,0ffh,067h,0ech,06eh,0e6h,07fh,0cfh,017h,027h,0ffh,008h,07fh,0ffh	; a223  ..g.g.n....'....
	defb 0f0h,0f3h,0f6h,0ffh,066h,077h,036h,0e7h,0feh,0f3h,0e8h,0e4h,0ffh,010h,0eeh,0ffh	; a233  ....fw6.........
	defb 092h,0d3h,0d9h,0d5h,0f3h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0f3h,0d5h,0d9h,0d3h,092h	; a243  ................
	defb 0aah,0feh,0fch,008h,06bh,0ffh,0dfh,01fh,08fh,0bfh,0ffh,06bh,008h,0fch,0feh,0aah	; a253  ....k......k....
	defb 012h,052h,092h,09eh,0cch,0ffh,0ffh,0feh,00dh,044h,0a6h,06eh,0bfh,06fh,0a3h,041h	; a263  .R.......D.n.o.A
	defb 048h,04ah,049h,079h,033h,0ffh,0ffh,07fh,030h,0a2h,065h,076h,0fdh,0f6h,0c5h,082h	; a273  HJIy3...0.ev....
	defb 054h,0aah,07ch,010h,039h,03fh,07ch,0f1h,0f2h,07ch,03fh,031h,010h,07ch,0aah,054h	; a283  T.|.9?|..|?1.|.T
	defb 0fch,0f2h,0e0h,0efh,0f8h,0f8h,0efh,060h,060h,0efh,0f8h,0f8h,0efh,0e0h,0f2h,0fch	; a293  .......``.......
	defb 041h,0a3h,06fh,0bfh,06eh,0a6h,045h,00ch,0feh,0ffh,0ffh,0cch,09eh,092h,052h,012h	; a2a3  A.o.n.E.......R.
	defb 082h,0c5h,0f6h,0fdh,076h,065h,022h,0b0h,07fh,0ffh,0ffh,033h,079h,049h,04ah,048h	; a2b3  ....ve"....3yIJH
	defb 03fh,04fh,007h,0f7h,01fh,01fh,0f7h,006h,006h,0f7h,01fh,01fh,0f7h,007h,04fh,03fh	; a2c3  ?O............O?
	defb 02ah,055h,03eh,008h,09ch,0fch,03eh,04fh,08fh,03eh,0fch,09ch,008h,03eh,055h,02ah	; a2d3  *U>...>O.>...>U*
	defb 04ah,0ebh,0efh,0ffh,0efh,04eh,00ch,01ch,01fh,07fh,07fh,0efh,0ffh,0e7h,0e2h,042h	; a2e3  J....N.........B
	defb 052h,0d7h,0f7h,0ffh,0f7h,072h,030h,038h,0f0h,0feh,0feh,0f7h,0ffh,0e7h,047h,042h	; a2f3  R....r08......GB
	defb 078h,0feh,07eh,017h,01fh,03fh,0ffh,03fh,03fh,0ffh,03fh,01fh,017h,07eh,0feh,078h	; a303  x.~..?.??.?..~.x
	defb 01eh,03fh,01eh,088h,0ffh,0fch,03fh,01eh,01eh,03fh,0fch,0ffh,088h,01eh,03fh,01eh	; a313  .?....?..?....?.
	defb 042h,0e2h,0e7h,0ffh,0efh,07fh,07fh,01fh,01ch,00ch,04eh,0efh,0ffh,0efh,0ebh,04ah	; a323  B.........N....J
	defb 042h,047h,0e7h,0ffh,0f7h,0feh,0feh,0f8h,038h,030h,072h,0f7h,0ffh,0f7h,0d7h,052h	; a333  BG......80r....R
	defb 078h,0fch,078h,011h,0ffh,03fh,0fch,078h,078h,0fch,03fh,0ffh,011h,078h,0fch,078h	; a343  x.x..?.xx.?..x.x
	defb 01eh,07fh,07eh,0e8h,0f8h,0fch,0ffh,0fch,0fch,0ffh,0fch,0f8h,0e8h,07eh,07fh,01eh	; a353  ..~..........~..
	defb 0e0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a363  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a373  ................
	defb 0e0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a383  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a393  ................

; ----------------------------------------------------------------------
; DATOS cinco_repartos: Doce cosas de cuatro bytes, que bandera toca y las
;   cinco banderas
;   0xa3a3..0xa4ca  (295 bytes)
DATA_cinco_repartos:
	defb 0ffh,008h,034h,001h,0ffh,017h,021h,001h,0ffh,02fh,009h,001h,0ffh,04fh,037h,001h	; a3a3  ..4...!../...O7.
	defb 0ffh,056h,029h,001h,0ffh,037h,031h,001h,0ffh,00fh,029h,000h,0ffh,008h,045h,000h	; a3b3  .V)..71...)...E.
	defb 0ffh,047h,021h,000h,0ffh,055h,009h,000h,0ffh,03fh,029h,002h,0ffh,02fh,045h,002h	; a3c3  .G!..U...?)../E.
	defb 000h,037h,021h,00fh,019h,05dh,037h,01fh,029h,022h,045h,0ffh,00fh,029h,002h,0ffh	; a3d3  .7!..]7.)"E..)..
	defb 04fh,029h,002h,0ffh,02fh,021h,001h,0ffh,05dh,029h,001h,0ffh,056h,021h,001h,0ffh	; a3e3  O)../!..])..V!..
	defb 05dh,019h,001h,0ffh,056h,021h,001h,0ffh,037h,011h,000h,0ffh,03fh,021h,000h,0ffh	; a3f3  ]...V!..7...?!..
	defb 02fh,037h,000h,0ffh,047h,031h,000h,0ffh,016h,021h,000h,000h,00fh,009h,05dh,045h	; a403  /7..G1...!....]E
	defb 01fh,019h,04fh,03fh,00fh,019h,0ffh,022h,045h,002h,0ffh,037h,021h,002h,0ffh,017h	; a413  ..O?..."E..7!...
	defb 021h,001h,0ffh,02fh,037h,001h,0ffh,008h,045h,001h,0ffh,04fh,037h,001h,0ffh,055h	; a423  !../7...E..O7..U
	defb 009h,001h,0ffh,05dh,019h,001h,0ffh,02fh,021h,000h,0ffh,037h,011h,000h,0ffh,04fh	; a433  ...].../!..7...O
	defb 029h,000h,0ffh,05dh,029h,000h,000h,008h,045h,02fh,045h,037h,031h,00fh,009h,05dh	; a443  )..])...E/E71..]
	defb 045h,0ffh,02fh,021h,002h,0ffh,01fh,029h,002h,0ffh,00fh,009h,001h,0ffh,02fh,009h	; a453  E./!...)....../.
	defb 001h,0ffh,02fh,037h,001h,0ffh,03fh,029h,001h,0ffh,04fh,029h,001h,0ffh,00fh,029h	; a463  ../7..?)..O)...)
	defb 000h,0ffh,02fh,045h,000h,0ffh,037h,031h,000h,0ffh,03fh,021h,000h,0ffh,05dh,037h	; a473  ../E..71..?!..]7
	defb 000h,000h,05dh,009h,01fh,019h,04fh,037h,017h,021h,037h,021h,0ffh,037h,021h,002h	; a483  ..]...O7.!7!.7!.
	defb 0ffh,017h,021h,002h,0ffh,008h,034h,001h,0ffh,01fh,029h,001h,0ffh,022h,045h,001h	; a493  ..!...4...).."E.
	defb 0ffh,02eh,009h,001h,0ffh,04fh,03fh,001h,0ffh,00fh,009h,000h,0ffh,01fh,019h,000h	; a4a3  .....O?.........
	defb 0ffh,02fh,029h,000h,0ffh,037h,031h,000h,0ffh,05dh,029h,000h,000h,02fh,009h,02fh	; a4b3  ./)..71..]).././
	defb 045h,055h,009h,00fh,029h,047h,021h	; a4c3

; ----------------------------------------------------------------------
; DATOS la_ciudad: 72 filas de 96 caracteres, sin apretar
;   0xa4ca..0xbfca  (6912 bytes)
DATA_la_ciudad:
	defb 011h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; a4ca  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; a4da  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; a4ea  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; a4fa  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; a50a  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,010h	; a51a  ................
	defb 008h,01dh,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h	; a52a  ................
	defb 019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h	; a53a  ................
	defb 019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h	; a54a  ................
	defb 019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h	; a55a  ................
	defb 019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h	; a56a  ................
	defb 019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,00dh	; a57a  ................
	defb 008h,016h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; a58a  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; a59a  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; a5aa  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; a5ba  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; a5ca  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,009h	; a5da  ................
	defb 008h,016h,017h,011h,00ah,00ah,00ah,00ah,00ah,00ch,00ch,00ch,00ch,00ch,010h,01ch	; a5ea  ................
	defb 017h,011h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; a5fa  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,010h,01ch	; a60a  ................
	defb 017h,011h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; a61a  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,010h,01ch	; a62a  ................
	defb 017h,011h,00ah,00ch,010h,01ch,017h,011h,00ah,00ah,00ch,00ch,010h,01ch,017h,009h	; a63a  ................
	defb 008h,016h,017h,008h,003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,00dh,016h	; a64a  ................
	defb 017h,008h,003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; a65a  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,00dh,016h	; a66a  ................
	defb 017h,008h,003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; a67a  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,00dh,016h	; a68a  ................
	defb 017h,008h,003h,002h,00dh,016h,017h,008h,003h,002h,002h,002h,00dh,016h,017h,009h	; a69a  ................
	defb 008h,016h,017h,008h,001h,059h,08bh,059h,08bh,059h,08bh,059h,08bh,007h,009h,016h	; a6aa  .....Y.Y.Y.Y....
	defb 017h,008h,001h,059h,08bh,059h,08bh,059h,08bh,059h,08bh,059h,08bh,059h,08bh,059h	; a6ba  ...Y.Y.Y.Y.Y.Y.Y
	defb 08bh,059h,08bh,059h,08bh,059h,08bh,059h,08bh,059h,08bh,059h,08bh,007h,009h,016h	; a6ca  .Y.Y.Y.Y.Y.Y....
	defb 017h,008h,001h,059h,08bh,059h,08bh,059h,08bh,059h,08bh,059h,08bh,059h,08bh,059h	; a6da  ...Y.Y.Y.Y.Y.Y.Y
	defb 08bh,059h,08bh,059h,08bh,059h,08bh,059h,08bh,059h,08bh,059h,08bh,007h,009h,016h	; a6ea  .Y.Y.Y.Y.Y.Y....
	defb 017h,008h,001h,007h,009h,016h,017h,008h,001h,059h,08bh,007h,009h,016h,017h,009h	; a6fa  .........Y......
	defb 008h,016h,017h,009h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,008h,016h	; a70a  ................
	defb 017h,008h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a7h,0a6h,0a6h	; a71a  ................
	defb 0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,008h,016h	; a72a  ................
	defb 017h,009h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h	; a73a  ................
	defb 0a7h,0a6h,0a7h,0a6h,0a7h,0a7h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,008h,016h	; a74a  ................
	defb 017h,009h,001h,007h,008h,016h,017h,009h,001h,0a6h,0a7h,007h,008h,016h,017h,009h	; a75a  ................
	defb 008h,016h,017h,009h,001h,007h,007h,007h,007h,007h,007h,007h,007h,007h,008h,016h	; a76a  ................
	defb 017h,008h,001h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; a77a  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,008h,016h	; a78a  ................
	defb 017h,009h,001h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; a79a  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,008h,016h	; a7aa  ................
	defb 017h,009h,001h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h,017h,009h	; a7ba  ................
	defb 008h,016h,017h,00fh,00bh,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00eh,018h	; a7ca  ................
	defb 017h,008h,001h,007h,007h,007h,027h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; a7da  ......'.........
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00eh,018h	; a7ea  ................
	defb 017h,00fh,00bh,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; a7fa  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,008h,016h	; a80a  ................
	defb 017h,009h,014h,00ah,00eh,018h,017h,00fh,00bh,00ch,00ah,00ah,00eh,018h,017h,009h	; a81a  ................
	defb 008h,016h,017h,01bh,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,01ah,017h	; a82a  ................
	defb 017h,008h,001h,007h,007h,007h,008h,01dh,019h,019h,019h,019h,019h,019h,019h,019h	; a83a  ................
	defb 019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,01ah,017h	; a84a  ................
	defb 017h,01bh,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h	; a85a  ................
	defb 019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,029h,016h	; a86a  ..............).
	defb 017h,02bh,023h,019h,01ah,017h,017h,01bh,019h,019h,019h,019h,01ah,017h,017h,009h	; a87a  .+#.............
	defb 008h,016h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; a88a  ................
	defb 017h,008h,001h,007h,007h,007h,008h,016h,017h,017h,017h,017h,017h,017h,017h,017h	; a89a  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; a8aa  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; a8ba  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,009h,016h	; a8ca  ................
	defb 017h,008h,000h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,009h	; a8da  ................
	defb 008h,016h,017h,011h,00ah,00ah,00ah,00ah,00ah,00ch,00ch,00ch,00ch,00ch,010h,01ch	; a8ea  ................
	defb 017h,008h,001h,007h,007h,007h,008h,016h,017h,011h,00ah,00ah,00ah,00ah,00ah,00ah	; a8fa  ................
	defb 00ah,00ah,00ah,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,010h,01ch	; a90a  ................
	defb 017h,011h,00ah,00ah,00ch,00ch,010h,01ch,017h,011h,00ah,00ah,00ah,00ah,00ah,00ah	; a91a  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,010h,01ch,017h,011h,00ah,00ah,00ah,00ah,009h,016h	; a92a  ................
	defb 017h,008h,015h,00ah,00ah,00ah,00ah,00ch,00ch,00ch,00ch,00ch,010h,01ch,017h,009h	; a93a  ................
	defb 008h,016h,017h,008h,003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,00dh,016h	; a94a  ................
	defb 017h,008h,001h,007h,007h,007h,008h,016h,017h,008h,003h,002h,002h,002h,002h,002h	; a95a  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,00dh,016h	; a96a  ................
	defb 017h,008h,005h,002h,002h,002h,00dh,016h,017h,008h,003h,002h,002h,002h,002h,002h	; a97a  ................
	defb 002h,002h,002h,002h,002h,002h,00dh,016h,017h,008h,003h,002h,002h,002h,009h,016h	; a98a  ................
	defb 017h,008h,005h,002h,002h,002h,002h,002h,002h,002h,002h,002h,00dh,016h,017h,009h	; a99a  ................
	defb 008h,016h,017h,008h,001h,059h,08bh,059h,08bh,059h,08bh,059h,08bh,007h,009h,016h	; a9aa  .....Y.Y.Y.Y....
	defb 017h,008h,001h,007h,007h,007h,008h,016h,017h,008h,001h,0a8h,0a9h,0aah,007h,007h	; a9ba  ................
	defb 007h,007h,007h,007h,007h,007h,007h,0b1h,0b2h,0b3h,007h,007h,007h,007h,009h,016h	; a9ca  ................
	defb 017h,008h,001h,007h,007h,007h,009h,016h,017h,008h,001h,007h,007h,007h,007h,007h	; a9da  ................
	defb 007h,007h,007h,0a8h,0a9h,0aah,009h,016h,017h,008h,001h,007h,007h,007h,009h,016h	; a9ea  ................
	defb 017h,008h,001h,059h,08bh,059h,08bh,059h,08bh,059h,08bh,007h,009h,016h,017h,009h	; a9fa  ...Y.Y.Y.Y......
	defb 008h,016h,017h,008h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,009h,016h	; aa0a  ................
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,008h,001h,0abh,0ach,0adh,007h,007h	; aa1a  ................
	defb 007h,007h,007h,007h,007h,007h,007h,0b4h,0b5h,0b6h,007h,007h,007h,007h,008h,016h	; aa2a  ................
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,007h,007h	; aa3a  ................
	defb 007h,007h,007h,0abh,0ach,0adh,009h,016h,017h,008h,001h,007h,007h,007h,008h,016h	; aa4a  ................
	defb 017h,009h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,009h,016h,017h,009h	; aa5a  ................
	defb 008h,016h,017h,008h,001h,059h,08bh,059h,08bh,059h,08bh,059h,08bh,007h,009h,016h	; aa6a  .....Y.Y.Y.Y....
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,008h,001h,0aeh,0afh,0b0h,007h,007h	; aa7a  ................
	defb 007h,007h,007h,007h,007h,007h,007h,0b7h,0b8h,0b9h,007h,007h,007h,007h,008h,016h	; aa8a  ................
	defb 017h,009h,006h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,007h,007h	; aa9a  ................
	defb 007h,007h,007h,0aeh,0afh,0b0h,009h,016h,017h,008h,001h,007h,007h,007h,008h,016h	; aaaa  ................
	defb 017h,009h,001h,059h,08bh,059h,08bh,059h,08bh,059h,08bh,007h,009h,016h,017h,009h	; aaba  ...Y.Y.Y.Y......
	defb 008h,016h,017h,008h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,009h,016h	; aaca  ................
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,008h,001h,007h,007h,007h,027h,00ah	; aada  ..............'.
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,008h,016h	; aaea  ................
	defb 017h,009h,014h,00ch,00ah,00ah,00eh,018h,017h,00fh,00bh,00ch,00ch,00ch,00ch,00ch	; aafa  ................
	defb 00ch,026h,02eh,007h,007h,007h,009h,016h,017h,008h,001h,007h,007h,007h,008h,016h	; ab0a  .&..............
	defb 017h,009h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,009h,016h,017h,009h	; ab1a  ................
	defb 008h,016h,017h,008h,001h,059h,08bh,059h,08bh,059h,08bh,059h,08bh,007h,009h,016h	; ab2a  .....Y.Y.Y.Y....
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,008h,001h,007h,007h,007h,008h,01dh	; ab3a  ................
	defb 019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,029h,016h	; ab4a  ..............).
	defb 017h,02bh,023h,019h,019h,019h,01ah,017h,017h,01bh,019h,019h,019h,019h,019h,019h	; ab5a  .+#.............
	defb 019h,00dh,001h,007h,007h,007h,009h,016h,017h,008h,001h,007h,007h,007h,008h,016h	; ab6a  ................
	defb 017h,009h,001h,059h,08bh,059h,08bh,059h,08bh,059h,08bh,007h,009h,016h,017h,009h	; ab7a  ...Y.Y.Y.Y......
	defb 008h,016h,017h,008h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,008h,016h	; ab8a  ................
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; ab9a  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,009h,016h	; abaa  ................
	defb 017h,008h,000h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; abba  ................
	defb 017h,009h,001h,007h,007h,007h,009h,016h,017h,008h,001h,007h,007h,007h,008h,016h	; abca  ................
	defb 017h,009h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,008h,016h,017h,009h	; abda  ................
	defb 008h,016h,017h,008h,001h,007h,031h,032h,032h,033h,034h,035h,007h,007h,008h,016h	; abea  ......122345....
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; abfa  ................
	defb 017h,011h,00ah,00ah,00ah,00ah,00ah,00ah,00ch,00ch,00ch,00ch,00ch,00ch,009h,016h	; ac0a  ................
	defb 017h,008h,015h,00ah,00ah,00ah,00ah,00ah,00ch,00ch,00ch,00ch,00ch,00ch,010h,01ch	; ac1a  ................
	defb 017h,009h,001h,007h,007h,007h,009h,016h,017h,008h,001h,007h,007h,007h,008h,016h	; ac2a  ................
	defb 017h,009h,001h,007h,031h,032h,032h,033h,034h,035h,007h,007h,008h,016h,017h,009h	; ac3a  ....122345......
	defb 008h,016h,017h,008h,001h,007h,036h,031h,033h,037h,038h,039h,007h,007h,008h,016h	; ac4a  ......613789....
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; ac5a  ................
	defb 017h,008h,003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,009h,016h	; ac6a  ................
	defb 017h,008h,005h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,00dh,016h	; ac7a  ................
	defb 017h,009h,001h,007h,007h,007h,009h,016h,017h,008h,001h,007h,007h,007h,008h,016h	; ac8a  ................
	defb 017h,009h,001h,007h,036h,031h,033h,037h,038h,039h,007h,007h,008h,016h,017h,009h	; ac9a  ....613789......
	defb 008h,016h,017h,009h,001h,007h,036h,03ah,03bh,037h,038h,039h,007h,007h,008h,016h	; acaa  ......6:;789....
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; acba  ................
	defb 017h,008h,001h,059h,08bh,059h,08bh,059h,08bh,059h,08bh,059h,08bh,007h,009h,016h	; acca  ...Y.Y.Y.Y.Y....
	defb 017h,008h,001h,059h,08bh,059h,08bh,059h,08bh,059h,08bh,059h,08bh,007h,009h,016h	; acda  ...Y.Y.Y.Y.Y....
	defb 017h,009h,001h,007h,007h,007h,009h,016h,017h,008h,001h,007h,007h,007h,008h,016h	; acea  ................
	defb 017h,009h,001h,007h,036h,03ah,03bh,037h,038h,039h,007h,007h,008h,016h,017h,009h	; acfa  ....6:;789......
	defb 008h,016h,017h,009h,001h,007h,03ah,03ch,03dh,03bh,038h,039h,007h,007h,008h,016h	; ad0a  ......:<=;89....
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; ad1a  ................
	defb 017h,008h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,008h,016h	; ad2a  ................
	defb 017h,009h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,009h,016h	; ad3a  ................
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; ad4a  ................
	defb 017h,009h,001h,007h,03ah,03ch,03dh,03bh,038h,039h,007h,007h,008h,016h,017h,009h	; ad5a  ....:<=;89......
	defb 008h,016h,017h,009h,001h,007h,03eh,03fh,040h,041h,042h,039h,007h,007h,008h,016h	; ad6a  ......>?@AB9....
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,006h,007h,007h,007h,008h,016h	; ad7a  ................
	defb 017h,008h,001h,059h,08bh,007h,007h,007h,007h,007h,007h,007h,007h,007h,008h,016h	; ad8a  ...Y............
	defb 017h,009h,006h,007h,007h,007h,007h,007h,007h,007h,007h,059h,08bh,007h,009h,016h	; ad9a  ...........Y....
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; adaa  ................
	defb 017h,009h,001h,007h,03eh,03fh,040h,041h,042h,039h,007h,007h,008h,016h,017h,009h	; adba  ....>?@AB9......
	defb 008h,016h,017h,009h,001h,007h,043h,044h,045h,056h,057h,058h,00ah,00ah,00eh,018h	; adca  ......CDEVWX....
	defb 017h,00fh,00bh,00ch,00ah,00ah,008h,016h,017h,009h,014h,00ch,00ah,00ah,00eh,018h	; adda  ................
	defb 017h,008h,001h,0a6h,0a7h,007h,027h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,008h,016h	; adea  ......'.........
	defb 017h,009h,014h,00ch,00ch,00ch,00ch,00ch,00ch,026h,02eh,0a6h,0a7h,007h,009h,016h	; adfa  .........&......
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; ae0a  ................
	defb 017h,009h,001h,007h,043h,044h,045h,056h,057h,058h,00ah,00ah,00eh,018h,017h,009h	; ae1a  ....CDEVWX......
	defb 008h,016h,017h,009h,001h,007h,007h,008h,01dh,019h,019h,019h,019h,019h,01ah,017h	; ae2a  ................
	defb 017h,01bh,019h,019h,019h,019h,029h,016h,017h,02bh,023h,019h,019h,019h,01ah,017h	; ae3a  ......)..+#.....
	defb 017h,008h,001h,059h,08bh,007h,008h,01dh,019h,019h,019h,019h,019h,019h,029h,016h	; ae4a  ...Y..........).
	defb 017h,02bh,023h,019h,019h,019h,019h,019h,019h,00dh,001h,059h,08bh,007h,009h,016h	; ae5a  .+#........Y....
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; ae6a  ................
	defb 017h,009h,001h,007h,007h,008h,01dh,019h,019h,019h,019h,019h,01ah,017h,017h,009h	; ae7a  ................
	defb 008h,016h,017h,009h,001h,007h,007h,008h,016h,017h,017h,017h,017h,017h,017h,017h	; ae8a  ................
	defb 017h,017h,017h,017h,017h,017h,008h,016h,017h,009h,000h,017h,017h,017h,017h,017h	; ae9a  ................
	defb 017h,008h,001h,0a6h,0a7h,007h,008h,016h,017h,017h,017h,017h,017h,017h,008h,016h	; aeaa  ................
	defb 017h,009h,000h,017h,017h,017h,017h,017h,017h,009h,001h,0a6h,0a7h,007h,008h,016h	; aeba  ................
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; aeca  ................
	defb 017h,009h,001h,007h,007h,008h,016h,017h,017h,017h,017h,017h,017h,017h,017h,009h	; aeda  ................
	defb 008h,016h,017h,009h,001h,007h,007h,008h,016h,017h,011h,00ah,00ah,00ch,010h,01ch	; aeea  ................
	defb 017h,011h,00ah,00ah,00ch,00ch,008h,016h,017h,009h,015h,00ah,00ch,00ch,010h,01ch	; aefa  ................
	defb 017h,008h,001h,059h,08bh,007h,008h,016h,017h,011h,00ah,00ah,00ch,00ch,008h,016h	; af0a  ...Y............
	defb 017h,009h,015h,00ah,00ch,00ch,010h,01ch,017h,009h,001h,059h,08bh,007h,008h,016h	; af1a  ...........Y....
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; af2a  ................
	defb 017h,009h,001h,007h,007h,008h,016h,017h,011h,00ah,00ah,00ch,010h,01ch,017h,009h	; af3a  ................
	defb 008h,016h,017h,009h,001h,007h,007h,008h,016h,017h,008h,003h,002h,002h,00dh,016h	; af4a  ................
	defb 017h,008h,003h,002h,002h,002h,008h,016h,017h,009h,005h,002h,002h,002h,00dh,016h	; af5a  ................
	defb 017h,008h,001h,0a6h,0a7h,007h,008h,016h,017h,008h,003h,002h,002h,002h,008h,016h	; af6a  ................
	defb 017h,009h,005h,002h,002h,002h,00dh,016h,017h,009h,001h,0a6h,0a7h,007h,008h,016h	; af7a  ................
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; af8a  ................
	defb 017h,009h,001h,007h,007h,008h,016h,017h,008h,003h,002h,002h,00dh,016h,017h,009h	; af9a  ................
	defb 008h,016h,017h,009h,001h,007h,007h,008h,016h,017h,008h,001h,007h,007h,009h,016h	; afaa  ................
	defb 017h,008h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,009h,016h	; afba  ................
	defb 017h,008h,001h,059h,08bh,007h,008h,016h,017h,008h,001h,007h,007h,007h,008h,016h	; afca  ...Y............
	defb 017h,009h,001h,007h,007h,007h,009h,016h,017h,009h,001h,059h,08bh,007h,008h,016h	; afda  ...........Y....
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; afea  ................
	defb 017h,009h,001h,007h,007h,008h,016h,017h,008h,001h,007h,007h,009h,016h,017h,009h	; affa  ................
	defb 008h,016h,017h,009h,001h,007h,007h,008h,016h,017h,008h,001h,007h,007h,008h,016h	; b00a  ................
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,009h,016h	; b01a  ................
	defb 017h,008h,001h,0a6h,0a7h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; b02a  ................
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,0a6h,0a7h,007h,008h,016h	; b03a  ................
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; b04a  ................
	defb 017h,009h,001h,007h,007h,008h,016h,017h,008h,001h,007h,007h,009h,016h,017h,009h	; b05a  ................
	defb 008h,016h,017h,009h,001h,007h,007h,008h,016h,017h,008h,001h,007h,007h,008h,016h	; b06a  ................
	defb 017h,009h,006h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,009h,016h	; b07a  ................
	defb 017h,008h,001h,007h,007h,007h,008h,016h,017h,009h,006h,007h,007h,007h,008h,016h	; b08a  ................
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; b09a  ................
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; b0aa  ................
	defb 017h,009h,006h,007h,007h,008h,016h,017h,008h,001h,007h,007h,009h,016h,017h,009h	; b0ba  ................
	defb 008h,016h,017h,00fh,00bh,00ch,00ah,00ah,02ah,00ah,00ah,00ah,00ah,00ah,008h,016h	; b0ca  ........*.......
	defb 017h,009h,014h,00ch,00ah,00ah,00eh,018h,017h,00fh,00bh,00ch,00ah,00ah,00ah,02ah	; b0da  ...............*
	defb 00ah,00ah,00ah,00ah,00ah,00ah,008h,016h,017h,009h,014h,00ch,00ah,00ah,00eh,018h	; b0ea  ................
	defb 017h,00fh,00bh,00ch,00ah,00ah,00eh,018h,017h,00fh,00bh,00ch,00ah,00ah,00eh,018h	; b0fa  ................
	defb 017h,00fh,00bh,00ch,00ah,00ah,00eh,018h,017h,00fh,00bh,00ch,00ah,00ah,008h,016h	; b10a  ................
	defb 017h,009h,014h,00ch,00ah,00eh,018h,017h,008h,001h,007h,007h,009h,016h,017h,009h	; b11a  ................
	defb 008h,016h,017h,01bh,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,029h,016h	; b12a  ..............).
	defb 017h,02bh,023h,019h,019h,019h,01ah,017h,017h,01bh,019h,019h,019h,019h,019h,019h	; b13a  .+#.............
	defb 019h,019h,019h,019h,019h,019h,029h,016h,017h,02bh,023h,019h,019h,019h,01ah,017h	; b14a  ......)..+#.....
	defb 017h,01bh,019h,019h,019h,019h,01ah,017h,017h,01bh,019h,019h,019h,019h,01ah,017h	; b15a  ................
	defb 017h,01bh,019h,019h,019h,019h,01ah,017h,017h,01bh,019h,019h,019h,019h,029h,016h	; b16a  ..............).
	defb 017h,02bh,023h,019h,019h,01ah,017h,017h,008h,001h,007h,007h,009h,016h,017h,009h	; b17a  .+#.............
	defb 009h,016h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,008h,016h	; b18a  ................
	defb 017h,009h,000h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; b19a  ................
	defb 017h,017h,017h,017h,017h,017h,009h,016h,017h,009h,000h,017h,017h,017h,017h,017h	; b1aa  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; b1ba  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,008h,016h	; b1ca  ................
	defb 017h,009h,000h,017h,017h,017h,017h,017h,009h,001h,007h,007h,008h,016h,017h,008h	; b1da  ................
	defb 009h,016h,017h,011h,00ah,00ch,00ch,00ch,028h,00ch,00ch,00ch,00ch,00ch,008h,016h	; b1ea  ........(.......
	defb 017h,009h,015h,00ah,00ch,00ch,010h,01ch,017h,011h,00ah,00ah,00ch,00ch,00ch,028h	; b1fa  ...............(
	defb 00ch,00ch,00ch,00ch,00ch,00ch,009h,016h,017h,009h,015h,00ah,00ah,00ah,00ah,00ah	; b20a  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,010h,01ch,017h,011h,00ah,00ah,00ch,00ch,010h,01ch	; b21a  ................
	defb 017h,011h,00ah,00ah,00ch,00ch,010h,01ch,017h,011h,00ah,00ah,00ch,00ch,008h,016h	; b22a  ................
	defb 017h,009h,015h,00ah,00ch,010h,01ch,017h,009h,001h,007h,007h,008h,016h,017h,008h	; b23a  ................
	defb 009h,016h,017h,008h,003h,002h,004h,012h,01fh,020h,013h,005h,002h,002h,008h,016h	; b24a  ......... ......
	defb 017h,009h,005h,002h,002h,002h,00dh,016h,017h,008h,003h,002h,002h,004h,012h,01fh	; b25a  ................
	defb 020h,013h,005h,002h,002h,002h,009h,016h,017h,009h,005h,002h,002h,002h,002h,002h	; b26a   ...............
	defb 002h,002h,002h,002h,002h,002h,00dh,016h,017h,008h,003h,002h,002h,002h,00dh,016h	; b27a  ................
	defb 017h,008h,003h,002h,002h,002h,00dh,016h,017h,008h,003h,002h,002h,002h,008h,016h	; b28a  ................
	defb 017h,009h,005h,002h,002h,00dh,016h,017h,009h,001h,007h,007h,008h,016h,017h,008h	; b29a  ................
	defb 009h,016h,017h,008h,001h,059h,08bh,009h,016h,017h,008h,001h,007h,007h,008h,016h	; b2aa  .....Y..........
	defb 017h,009h,001h,007h,007h,007h,009h,016h,017h,008h,001h,007h,007h,007h,009h,016h	; b2ba  ................
	defb 017h,008h,001h,059h,08bh,007h,009h,016h,017h,009h,001h,007h,007h,007h,007h,007h	; b2ca  ...Y............
	defb 007h,007h,007h,007h,007h,007h,009h,016h,017h,008h,001h,0b1h,0b2h,0b3h,009h,016h	; b2da  ................
	defb 017h,008h,001h,007h,007h,007h,009h,016h,017h,008h,001h,007h,007h,007h,008h,016h	; b2ea  ................
	defb 017h,009h,001h,007h,007h,009h,016h,017h,009h,001h,007h,007h,008h,016h,017h,008h	; b2fa  ................
	defb 009h,016h,017h,008h,001h,0a6h,0a7h,009h,016h,017h,009h,001h,007h,007h,008h,016h	; b30a  ................
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; b31a  ................
	defb 017h,008h,001h,0a6h,0a7h,007h,009h,016h,017h,009h,001h,007h,007h,007h,007h,007h	; b32a  ................
	defb 007h,007h,007h,007h,007h,007h,008h,016h,017h,009h,001h,0b4h,0b5h,0b6h,008h,016h	; b33a  ................
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; b34a  ................
	defb 017h,009h,001h,007h,007h,008h,016h,017h,009h,001h,007h,007h,008h,016h,017h,008h	; b35a  ................
	defb 009h,016h,017h,008h,001h,059h,08bh,009h,016h,017h,009h,001h,007h,007h,008h,016h	; b36a  .....Y..........
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,006h,007h,007h,007h,008h,016h	; b37a  ................
	defb 017h,008h,001h,059h,08bh,007h,009h,016h,017h,009h,001h,007h,007h,007h,007h,007h	; b38a  ...Y............
	defb 007h,007h,007h,007h,007h,007h,008h,016h,017h,009h,001h,0b7h,0b8h,0b9h,008h,016h	; b39a  ................
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,006h,007h,007h,007h,008h,016h	; b3aa  ................
	defb 017h,009h,001h,007h,007h,008h,016h,017h,009h,001h,007h,007h,008h,016h,017h,008h	; b3ba  ................
	defb 009h,016h,017h,008h,001h,0a6h,0a7h,009h,016h,017h,00fh,00bh,00ch,00ah,00eh,018h	; b3ca  ................
	defb 017h,00fh,00bh,00ch,00ch,00ch,008h,016h,017h,009h,014h,00ch,00ah,00ah,00eh,018h	; b3da  ................
	defb 017h,008h,001h,0a6h,0a7h,007h,009h,016h,017h,00fh,00bh,00ch,00ch,00ch,00ch,00ch	; b3ea  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,02ah,00ah,00ah,00ah,00ah,00ah,00ah,00eh,018h	; b3fa  .......*........
	defb 017h,00fh,00bh,00ch,00ch,00ch,008h,016h,017h,009h,014h,00ch,00ah,00ah,00eh,018h	; b40a  ................
	defb 017h,00fh,00bh,00ch,00ah,00eh,018h,017h,00fh,00bh,00ch,00ah,00eh,018h,017h,008h	; b41a  ................
	defb 009h,016h,017h,008h,001h,059h,08bh,009h,016h,017h,01bh,019h,019h,019h,01ah,017h	; b42a  .....Y..........
	defb 017h,01bh,019h,019h,019h,019h,029h,016h,017h,02bh,023h,019h,019h,019h,01ah,017h	; b43a  ......)..+#.....
	defb 017h,008h,001h,059h,08bh,007h,009h,016h,017h,01bh,019h,019h,019h,019h,019h,019h	; b44a  ...Y............
	defb 019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,01ah,017h	; b45a  ................
	defb 017h,01bh,019h,019h,019h,019h,029h,016h,017h,02bh,023h,019h,019h,019h,01ah,017h	; b46a  ......)..+#.....
	defb 017h,01bh,019h,019h,019h,01ah,017h,017h,01bh,019h,019h,019h,01ah,017h,017h,008h	; b47a  ................
	defb 009h,016h,017h,009h,001h,0a6h,0a7h,008h,016h,017h,017h,017h,017h,017h,017h,017h	; b48a  ................
	defb 017h,017h,017h,017h,017h,017h,009h,016h,017h,009h,000h,017h,017h,017h,017h,017h	; b49a  ................
	defb 017h,009h,001h,0a6h,0a7h,007h,009h,016h,017h,017h,017h,017h,017h,017h,017h,017h	; b4aa  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; b4ba  ................
	defb 017h,017h,017h,017h,017h,017h,008h,016h,017h,008h,000h,017h,017h,017h,017h,017h	; b4ca  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,008h	; b4da  ................
	defb 009h,016h,017h,009h,001h,059h,08bh,008h,016h,017h,011h,00ah,00ah,00ch,010h,01ch	; b4ea  .....Y..........
	defb 017h,011h,00ah,00ah,00ah,00ah,009h,016h,017h,009h,015h,00ah,00ch,00ch,010h,01ch	; b4fa  ................
	defb 017h,009h,001h,059h,08bh,007h,025h,00bh,00ch,00ch,00ch,00ch,00ch,00ch,010h,01ch	; b50a  ...Y..%.........
	defb 017h,011h,00ah,00ah,00ah,00ch,00ch,028h,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; b51a  .......(........
	defb 00ch,00ch,00ch,00ch,00ch,00ch,008h,016h,017h,008h,015h,00ah,00ch,00ch,010h,01ch	; b52a  ................
	defb 017h,011h,00ah,00ah,00ah,00ah,00ah,00ch,00ch,00ch,00ch,00ch,010h,01ch,017h,008h	; b53a  ................
	defb 009h,016h,017h,009h,001h,0a6h,0a7h,008h,016h,017h,008h,003h,002h,002h,00dh,016h	; b54a  ................
	defb 017h,008h,003h,002h,002h,002h,009h,016h,017h,009h,005h,002h,002h,002h,00dh,016h	; b55a  ................
	defb 017h,009h,001h,0a6h,0a7h,007h,02dh,002h,002h,002h,002h,002h,002h,002h,00dh,016h	; b56a  ......-.........
	defb 017h,008h,003h,002h,002h,004h,012h,01fh,020h,013h,005h,002h,002h,002h,002h,002h	; b57a  ........ .......
	defb 002h,002h,002h,002h,002h,002h,008h,016h,017h,008h,005h,002h,002h,002h,00dh,016h	; b58a  ................
	defb 017h,008h,003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,00dh,016h,017h,008h	; b59a  ................
	defb 009h,016h,017h,009h,001h,059h,08bh,008h,016h,017h,008h,001h,059h,08bh,009h,016h	; b5aa  .....Y......Y...
	defb 017h,008h,001h,007h,007h,007h,009h,016h,017h,009h,001h,007h,007h,007h,009h,016h	; b5ba  ................
	defb 017h,009h,001h,059h,08bh,059h,08bh,059h,08bh,059h,08bh,059h,08bh,007h,009h,016h	; b5ca  ...Y.Y.Y.Y.Y....
	defb 017h,008h,001h,007h,007h,007h,009h,016h,017h,008h,001h,059h,08bh,059h,08bh,059h	; b5da  ...........Y.Y.Y
	defb 08bh,059h,08bh,059h,08bh,007h,008h,016h,017h,008h,001h,007h,007h,007h,009h,016h	; b5ea  .Y.Y............
	defb 017h,008h,001h,059h,08bh,059h,08bh,059h,08bh,059h,08bh,007h,009h,016h,017h,008h	; b5fa  ...Y.Y.Y.Y......
	defb 009h,016h,017h,009h,001h,0a6h,0a7h,008h,016h,017h,008h,001h,0a6h,0a7h,009h,016h	; b60a  ................
	defb 017h,008h,001h,007h,007h,007h,009h,016h,017h,009h,001h,007h,007h,007h,009h,016h	; b61a  ................
	defb 017h,009h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,008h,016h	; b62a  ................
	defb 017h,009h,001h,007h,007h,007h,008h,016h,017h,009h,001h,0a6h,0a7h,0a6h,0a7h,0a6h	; b63a  ................
	defb 0a7h,0a6h,0a7h,0a6h,0a7h,007h,008h,016h,017h,008h,001h,007h,007h,007h,009h,016h	; b64a  ................
	defb 017h,008h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,009h,016h,017h,008h	; b65a  ................
	defb 009h,016h,017h,009h,001h,059h,08bh,008h,016h,017h,008h,001h,059h,08bh,009h,016h	; b66a  .....Y......Y...
	defb 017h,008h,001h,007h,007h,007h,009h,016h,017h,009h,001h,007h,007h,007h,009h,016h	; b67a  ................
	defb 017h,009h,001h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,008h,016h	; b68a  ................
	defb 017h,009h,006h,007h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,007h,007h	; b69a  ................
	defb 007h,007h,007h,007h,007h,007h,008h,016h,017h,008h,001h,007h,007h,007h,009h,016h	; b6aa  ................
	defb 017h,008h,001h,059h,08bh,059h,08bh,059h,08bh,059h,08bh,007h,009h,016h,017h,008h	; b6ba  ...Y.Y.Y.Y......
	defb 009h,016h,017h,009h,001h,0a6h,0a7h,008h,016h,017h,008h,001h,0a6h,0a7h,009h,016h	; b6ca  ................
	defb 017h,008h,001h,007h,007h,007h,009h,016h,017h,009h,001h,007h,007h,007h,009h,016h	; b6da  ................
	defb 017h,00fh,00bh,00ch,00ch,00ch,00ch,00ah,00ah,00ah,00ah,00ah,00ah,00ah,008h,016h	; b6ea  ................
	defb 017h,009h,014h,00ch,00ch,00ah,00eh,018h,017h,00fh,00bh,00ch,00ch,00ch,00ch,00ch	; b6fa  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00eh,018h,017h,008h,001h,007h,007h,007h,009h,016h	; b70a  ................
	defb 017h,008h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,009h,016h,017h,008h	; b71a  ................
	defb 009h,016h,017h,009h,001h,059h,08bh,008h,016h,017h,008h,001h,059h,08bh,009h,016h	; b72a  .....Y......Y...
	defb 017h,008h,001h,007h,007h,007h,009h,016h,017h,009h,001h,007h,007h,007h,009h,016h	; b73a  ................
	defb 017h,01bh,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,029h,016h	; b74a  ..............).
	defb 017h,02bh,023h,019h,019h,019h,01ah,017h,017h,01bh,019h,019h,019h,019h,019h,019h	; b75a  .+#.............
	defb 019h,019h,019h,019h,019h,019h,01ah,017h,017h,008h,001h,007h,007h,007h,008h,016h	; b76a  ................
	defb 017h,009h,001h,059h,08bh,059h,08bh,059h,08bh,059h,08bh,007h,008h,016h,017h,008h	; b77a  ...Y.Y.Y.Y......
	defb 009h,016h,017h,009h,001h,0a6h,0a7h,008h,016h,017h,008h,001h,0a6h,0a7h,009h,016h	; b78a  ................
	defb 017h,008h,001h,007h,007h,007h,009h,016h,017h,009h,001h,007h,007h,007h,009h,016h	; b79a  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,008h,016h	; b7aa  ................
	defb 017h,008h,000h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; b7ba  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,008h,001h,007h,007h,007h,008h,016h	; b7ca  ................
	defb 017h,009h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,008h,016h,017h,008h	; b7da  ................
	defb 009h,016h,017h,00fh,00bh,00ch,00ah,00eh,018h,017h,008h,001h,059h,08bh,009h,016h	; b7ea  ............Y...
	defb 017h,008h,001h,007h,007h,007h,009h,016h,017h,009h,001h,007h,007h,007h,025h,00bh	; b7fa  ..............%.
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,008h,016h	; b80a  ................
	defb 017h,008h,015h,00ah,00ah,00ch,010h,01ch,017h,011h,00ah,00ah,00ch,00ch,010h,01ch	; b81a  ................
	defb 017h,011h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,024h,02ch,007h,007h,007h,008h,016h	; b82a  .........$,.....
	defb 017h,009h,001h,059h,08bh,059h,08bh,059h,08bh,059h,08bh,007h,008h,016h,017h,008h	; b83a  ...Y.Y.Y.Y......
	defb 009h,016h,017h,01bh,019h,019h,019h,01ah,017h,017h,008h,001h,0a6h,0a7h,009h,016h	; b84a  ................
	defb 017h,009h,001h,007h,007h,007h,009h,016h,017h,009h,001h,007h,007h,007h,02dh,002h	; b85a  ..............-.
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,008h,016h	; b86a  ................
	defb 017h,008h,005h,002h,002h,002h,00dh,016h,017h,008h,003h,002h,002h,002h,00dh,016h	; b87a  ................
	defb 017h,008h,003h,002h,002h,002h,002h,002h,002h,01eh,007h,007h,007h,007h,008h,016h	; b88a  ................
	defb 017h,009h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,008h,016h,017h,008h	; b89a  ................
	defb 009h,016h,017h,017h,017h,017h,017h,017h,017h,017h,008h,001h,059h,08bh,009h,016h	; b8aa  ............Y...
	defb 017h,009h,001h,007h,007h,007h,009h,016h,017h,009h,001h,007h,007h,007h,007h,007h	; b8ba  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,008h,016h	; b8ca  ................
	defb 017h,008h,001h,007h,007h,007h,009h,016h,017h,009h,001h,007h,007h,007h,008h,016h	; b8da  ................
	defb 017h,009h,001h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,008h,016h	; b8ea  ................
	defb 017h,009h,001h,007h,007h,007h,007h,007h,007h,007h,007h,007h,008h,016h,017h,008h	; b8fa  ................
	defb 009h,016h,017h,011h,00ah,00ah,00ch,010h,01ch,017h,008h,001h,0a6h,0a7h,009h,016h	; b90a  ................
	defb 017h,009h,001h,007h,007h,007h,009h,016h,017h,00fh,00bh,00ch,00ch,00ch,00ch,00ch	; b91a  ................
	defb 00ch,00ch,00ch,00ch,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00eh,018h	; b92a  ................
	defb 017h,008h,001h,007h,007h,007h,009h,016h,017h,00fh,00bh,00ch,00ah,00ah,00ah,02ah	; b93a  ...............*
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00eh,018h	; b94a  ................
	defb 017h,00fh,00bh,00ch,00ch,00ch,00ch,00ah,00ah,00ah,00ah,00ah,00eh,018h,017h,008h	; b95a  ................
	defb 009h,016h,017h,008h,003h,002h,002h,00dh,016h,017h,008h,001h,059h,08bh,009h,016h	; b96a  ............Y...
	defb 017h,009h,001h,0a8h,0a9h,0aah,009h,016h,017h,01bh,019h,019h,019h,019h,019h,019h	; b97a  ................
	defb 019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,01ah,017h	; b98a  ................
	defb 017h,008h,001h,007h,007h,007h,009h,016h,017h,01bh,019h,019h,019h,019h,019h,019h	; b99a  ................
	defb 019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,01ah,017h	; b9aa  ................
	defb 017h,01bh,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,01ah,017h,017h,008h	; b9ba  ................
	defb 009h,016h,017h,008h,001h,007h,007h,009h,016h,017h,008h,001h,0a6h,0a7h,009h,016h	; b9ca  ................
	defb 017h,009h,001h,0abh,0ach,0adh,009h,016h,017h,017h,017h,017h,017h,017h,017h,017h	; b9da  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; b9ea  ................
	defb 017h,009h,001h,007h,007h,007h,009h,016h,017h,017h,017h,017h,017h,017h,017h,017h	; b9fa  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; ba0a  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,008h	; ba1a  ................
	defb 009h,016h,017h,008h,001h,007h,007h,009h,016h,017h,008h,001h,059h,08bh,009h,016h	; ba2a  ............Y...
	defb 017h,009h,001h,0aeh,0afh,0b0h,025h,00bh,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; ba3a  ......%.........
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,010h,01ch	; ba4a  ................
	defb 017h,009h,001h,007h,007h,007h,025h,00bh,00ch,00ch,00ch,00ch,00ch,00ch,00ch,028h	; ba5a  ......%........(
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,010h,01ch	; ba6a  ................
	defb 017h,011h,00ah,00ah,00ah,00ah,00ah,00ch,00ch,00ch,00ch,00ch,010h,01ch,017h,008h	; ba7a  ................
	defb 009h,016h,017h,008h,001h,007h,007h,009h,016h,017h,008h,001h,0a6h,0a7h,009h,016h	; ba8a  ................
	defb 017h,009h,001h,007h,007h,007h,02dh,002h,002h,002h,002h,002h,002h,002h,002h,002h	; ba9a  ......-.........
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,00dh,016h	; baaa  ................
	defb 017h,009h,001h,007h,007h,007h,02dh,002h,002h,002h,002h,002h,002h,004h,012h,01fh	; baba  ......-.........
	defb 020h,013h,005h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,00dh,016h	; baca   ...............
	defb 017h,008h,003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,00dh,016h,017h,008h	; bada  ................
	defb 009h,016h,017h,008h,001h,007h,007h,009h,016h,017h,008h,001h,059h,08bh,009h,016h	; baea  ............Y...
	defb 017h,009h,001h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; bafa  ................
	defb 007h,007h,007h,007h,007h,007h,0b1h,0b2h,0b3h,007h,007h,007h,007h,007h,008h,016h	; bb0a  ................
	defb 017h,009h,001h,007h,007h,007h,007h,007h,059h,08bh,059h,08bh,059h,08bh,009h,016h	; bb1a  ........Y.Y.Y...
	defb 017h,008h,001h,007h,007h,007h,007h,007h,007h,007h,007h,0a8h,0a9h,0aah,009h,016h	; bb2a  ................
	defb 017h,008h,001h,007h,007h,059h,08bh,059h,08bh,059h,08bh,007h,009h,016h,017h,008h	; bb3a  .....Y.Y.Y......
	defb 009h,016h,017h,008h,001h,007h,007h,009h,016h,017h,008h,001h,0a6h,0a7h,009h,016h	; bb4a  ................
	defb 017h,00fh,00bh,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; bb5a  ................
	defb 00ch,00ch,00ch,00ch,026h,02eh,0b4h,0b5h,0b6h,027h,00ah,00ah,00ah,00ah,00eh,018h	; bb6a  ....&....'......
	defb 017h,00fh,00bh,00ch,00ch,00ch,026h,02eh,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,009h,016h	; bb7a  ......&.........
	defb 017h,009h,001h,007h,007h,007h,007h,007h,007h,007h,007h,0abh,0ach,0adh,008h,016h	; bb8a  ................
	defb 017h,008h,001h,007h,007h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,009h,016h,017h,008h	; bb9a  ................
	defb 009h,016h,017h,009h,001h,007h,007h,008h,016h,017h,009h,001h,059h,08bh,009h,016h	; bbaa  ............Y...
	defb 017h,01bh,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h	; bbba  ................
	defb 019h,019h,019h,019h,00dh,001h,0b7h,0b8h,0b9h,008h,01dh,019h,019h,019h,01ah,017h	; bbca  ................
	defb 017h,01bh,019h,019h,019h,019h,00dh,001h,059h,08bh,059h,08bh,059h,08bh,009h,016h	; bbda  ........Y.Y.Y...
	defb 017h,009h,001h,007h,007h,007h,007h,007h,007h,007h,007h,0aeh,0afh,0b0h,008h,016h	; bbea  ................
	defb 017h,008h,001h,007h,007h,059h,08bh,059h,08bh,059h,08bh,007h,009h,016h,017h,008h	; bbfa  .....Y.Y.Y......
	defb 009h,016h,017h,009h,001h,007h,007h,008h,016h,017h,009h,001h,0a6h,0a7h,009h,016h	; bc0a  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bc1a  ................
	defb 017h,017h,017h,017h,009h,001h,007h,007h,007h,008h,016h,017h,017h,017h,017h,017h	; bc2a  ................
	defb 017h,017h,017h,017h,017h,017h,009h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,009h,016h	; bc3a  ................
	defb 017h,00fh,00bh,00ch,00ch,00ch,00ch,00ch,00ah,00ah,00ah,00ah,00ah,00ah,00eh,018h	; bc4a  ................
	defb 017h,008h,001h,007h,007h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,009h,016h,017h,008h	; bc5a  ................
	defb 009h,016h,017h,009h,001h,007h,007h,008h,016h,017h,009h,001h,059h,08bh,025h,00bh	; bc6a  ............Y.%.
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; bc7a  ................
	defb 00ch,010h,01ch,017h,009h,001h,007h,007h,007h,008h,016h,017h,017h,017h,017h,017h	; bc8a  ................
	defb 017h,017h,017h,017h,017h,017h,009h,001h,059h,08bh,059h,08bh,059h,08bh,009h,016h	; bc9a  ........Y.Y.Y...
	defb 017h,01bh,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,01ah,017h	; bcaa  ................
	defb 017h,008h,001h,007h,007h,059h,08bh,059h,08bh,059h,08bh,007h,008h,016h,017h,008h	; bcba  .....Y.Y.Y......
	defb 009h,016h,017h,009h,001h,007h,007h,008h,016h,017h,009h,001h,0a6h,0a7h,02dh,002h	; bcca  ..............-.
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; bcda  ................
	defb 002h,00dh,016h,017h,009h,001h,007h,007h,007h,008h,016h,017h,017h,017h,017h,017h	; bcea  ................
	defb 017h,017h,017h,017h,017h,017h,009h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,009h,016h	; bcfa  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bd0a  ................
	defb 017h,008h,001h,007h,007h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,008h,016h,017h,008h	; bd1a  ................
	defb 009h,016h,017h,009h,001h,007h,007h,008h,016h,017h,009h,001h,059h,08bh,059h,08bh	; bd2a  ............Y.Y.
	defb 059h,08bh,059h,08bh,059h,08bh,059h,08bh,059h,08bh,059h,08bh,059h,08bh,059h,08bh	; bd3a  Y.Y.Y.Y.Y.Y.Y.Y.
	defb 007h,009h,016h,017h,009h,001h,007h,007h,007h,008h,016h,017h,017h,017h,017h,017h	; bd4a  ................
	defb 017h,017h,017h,017h,017h,017h,009h,001h,059h,08bh,059h,08bh,059h,08bh,025h,00bh	; bd5a  ........Y.Y.Y.%.
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; bd6a  ................
	defb 00ah,024h,02ch,007h,007h,059h,08bh,059h,08bh,059h,08bh,007h,008h,016h,017h,008h	; bd7a  .$,..Y.Y.Y......
	defb 009h,016h,017h,009h,001h,007h,007h,008h,016h,017h,009h,001h,0a6h,0a7h,0a6h,0a7h	; bd8a  ................
	defb 0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h	; bd9a  ................
	defb 007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h,017h,017h,017h,017h,017h	; bdaa  ................
	defb 017h,017h,017h,017h,017h,017h,009h,001h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,02dh,002h	; bdba  ..............-.
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; bdca  ................
	defb 002h,01eh,007h,007h,007h,0a6h,0a7h,0a6h,0a7h,0a6h,0a7h,007h,008h,016h,017h,008h	; bdda  ................
	defb 009h,016h,017h,009h,001h,007h,007h,008h,016h,017h,009h,001h,007h,007h,007h,007h	; bdea  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; bdfa  ................
	defb 007h,008h,016h,017h,009h,001h,007h,007h,007h,008h,016h,017h,017h,017h,017h,017h	; be0a  ................
	defb 017h,017h,017h,017h,017h,017h,009h,001h,007h,007h,007h,007h,007h,007h,007h,007h	; be1a  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; be2a  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,008h,016h,017h,008h	; be3a  ................
	defb 009h,016h,017h,00fh,00bh,00ch,00ah,00eh,018h,017h,00fh,00bh,00ch,00ch,00ch,00ch	; be4a  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; be5a  ................
	defb 00ah,00eh,016h,017h,00fh,00bh,00ch,00ah,00ah,00eh,018h,017h,017h,017h,017h,017h	; be6a  ................
	defb 017h,017h,017h,017h,017h,017h,00fh,00bh,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; be7a  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; be8a  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00eh,018h,017h,008h	; be9a  ................
	defb 009h,016h,017h,01bh,019h,019h,019h,01ah,017h,017h,01bh,019h,019h,019h,019h,019h	; beaa  ................
	defb 019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h	; beba  ................
	defb 019h,01ah,017h,017h,01bh,019h,019h,019h,019h,01ah,017h,017h,017h,017h,017h,017h	; beca  ................
	defb 017h,017h,017h,017h,017h,017h,01bh,019h,019h,019h,019h,019h,019h,019h,019h,019h	; beda  ................
	defb 019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h	; beea  ................
	defb 019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,01ah,017h,017h,008h	; befa  ................
	defb 009h,016h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bf0a  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bf1a  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bf2a  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bf3a  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bf4a  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,008h	; bf5a  ................
	defb 00fh,00bh,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; bf6a  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; bf7a  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; bf8a  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; bf9a  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; bfaa  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00eh	; bfba  ................

; ----------------------------------------------------------------------
; DATOS relleno: Ceros y FFh
;   0xbfca..0xc000  (54 bytes)
DATA_relleno:
	defb 000h,0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bfca  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; bfda  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bfea  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; bffa
