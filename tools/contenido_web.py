#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Mega Phoenix'
EDITOR = 'Dinamic'
ANIO = 1991
REPOSITORIO = 'https://github.com/antxiko/MegaPhoenix-disassembly'
SHA1 = '569d50e0a19243cabf5332da78d8317dd35a937d'
TAM = 33086
CODIGO = 12733
DATOS = 20353
RUTINAS = 611
INSTRUCCIONES = 6300
COMENTARIOS = 2680


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Mega Phoenix</em> es un juego de Dinamic de 1991 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Mega Phoenix</em> is a 1991 Dinamic game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Mega Phoenix - desensamblado comentado',
        'claim': 'P&aacute;jaros, &aacute;guilas que salen de huevos, el MegaPhoenix y una nave con el piloto dentro. '
                 'Aqu&iacute; est&aacute;n <b>las seis oleadas enteras</b>, cu&aacute;nto vale cada cosa y <b>por qu&eacute; '
                 'conviene dejar que la nave se acerque</b>. Y sus fallos: <b>desde los 650.000 puntos, una vida por cada '
                 'p&aacute;jaro</b>, y la basura que sale en la pantalla de los primeros MSX.',
        'ficha': ['Dinamic - <b>1991</b>',
                  'programa de <b>Pablo Ariza</b> y <b>Marcos Jour&oacute;n</b>',
                  '<b>una cinta</b>',
                  '<b>MSX</b>, 64 KB',
                  '<b>6 oleadas</b>, sin final',
                  'Volcado <b>569d50e0...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro. A casi todas las escenas se llega escribiendo en la memoria del '
                 'juego.'},
 'en': {'titulo': 'Mega Phoenix - commented disassembly',
        'claim': 'Birds, eagles that hatch from eggs, the MegaPhoenix and a ship with its pilot inside. Here are <b>the six '
                 'waves in full</b>, what everything is worth and <b>why it pays to let the ship come closer</b>. And its bugs: '
                 '<b>from 650,000 points on, a life for every bird</b>, and the rubbish that shows up on the screen of the first '
                 'MSX machines.',
        'ficha': ['Dinamic - <b>1991</b>',
                  'program by <b>Pablo Ariza</b> and <b>Marcos Jour&oacute;n</b>',
                  '<b>one tape</b>',
                  '<b>MSX</b>, 64 KB',
                  '<b>6 waves</b>, no ending',
                  'Dump <b>569d50e0...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours. Almost every scene is reached by writing into the '
                 "game's memory."}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the keys, the four ships and the shield',
   'las teclas, las cuatro naves y el escudo'),
  ('THE-WAVES.html',
   'LAS-OLEADAS.html',
   'The waves',
   'Las oleadas',
   'the six of them in full, the points and the levels',
   'las seis enteras, los puntos y los niveles'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'birds, eagles, the mothership and the lettering',
   'los p&aacute;jaros, las &aacute;guilas, la nave nodriza y la letra'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'the tune and eleven effects in MP3',
   'la m&uacute;sica y once efectos en MP3'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'the messages, the credits and an agent in the score table',
   'los letreros, los cr&eacute;ditos y un agente en los r&eacute;cords')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the rain of lives, the rubbish on screen and what was left on the tape',
   'la lluvia de vidas, la basura en pantalla y lo que se qued&oacute; en la cinta')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the tape in two halves and a difficulty written into the code',
   'la cinta en dos mitades y una dificultad escrita dentro del c&oacute;digo')]]

VIEJAS = {}

LOGOTIPO = 'oleada_5.png'
