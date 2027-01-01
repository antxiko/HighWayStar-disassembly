#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'High Way Star'
EDITOR = 'Way Limit'
ANIO = 1984
REPOSITORIO = 'https://github.com/antxiko/HighWayStar-disassembly'
SHA1 = 'f72681f09b52d530ec905e8df21c4a15e30201ab'
TAM = 16384
CODIGO = 5108
DATOS = 11276
RUTINAS = 264
INSTRUCCIONES = 2431
COMENTARIOS = 974


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>High Way Star</em> es un juego de Way Limit y ASCII de 1984 para MSX. Todos los derechos sobre el juego siguen '
       'siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>High Way Star</em> is a 1984 Way Limit and ASCII game for the MSX. All rights in the game remain with their holders. '
       'This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'High Way Star - desensamblado comentado',
        'claim': 'Cinco banderas, tres perseguidores y poca gasolina. Aqu&iacute; est&aacute; <b>la ciudad entera</b>, con lo '
                 'que hay en cada ronda, y lo que nadie te cuenta: <b>nada se deja al azar</b>.',
        'ficha': ['<b>ASCII, 1984</b>', 'de <b>Way Limit</b>', '<b>16 KB</b>', '<b>MSX</b>', 'Volcado <b>f72681f0...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'High Way Star - commented disassembly',
        'claim': 'Five flags, three pursuers and not much petrol. Here is <b>the whole city</b>, with what lies in it each '
                 'round, and something nobody tells you: <b>nothing is left to chance</b>.',
        'ficha': ['<b>ASCII, 1984</b>', 'by <b>Way Limit</b>', '<b>16 KB</b>', '<b>MSX</b>', 'Dump <b>f72681f0...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or '
                 '<b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'flags, petrol and bridges', 'banderas, gasolina y puentes'),
  ('THE-CITY.html', 'LA-CIUDAD.html', 'The city', 'La ciudad', 'all of it, round by round', 'entera, ronda a ronda'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'two tunes and three noises, in MP3',
   'dos m&uacute;sicas y tres ruidos, en MP3')],
 [('SECRETS.html', 'SECRETOS.html', 'Secrets', 'Secretos', 'no chance, and a twin game', 'sin azar, y un juego gemelo')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'rotulo.png'
