# Por dentro

| | |
|---|---|
| Bytes explicados | 16.384, el 100 % |
| Código | 5.108 bytes |
| Datos | 11.276 bytes |
| Instrucciones | 2.431 |
| Comentadas | 974, el 40,1 % |
| Rutinas y etiquetas | 264 |
| sha1 del volcado | `f72681f09b52d530ec905e8df21c4a15e30201ab` |

El listado reensambla en **el mismo cartucho, byte a byte**. De los comentarios, 128 están escritos a mano, además de los nombres de las rutinas; el resto dicen qué variable, qué dato o qué rutina es cada cosa.

## La calle es el dibujo

No hay un mapa de paredes. `mira_alrededor` (0x870A) mira qué carácter tiene el coche a cada lado: si es asfalto, se pasa; si es la boca de un puente, se pasa por debajo. La usan el coche y los tres perseguidores.

## Las figuras

![las figuras](../imagenes/figuras.png)

*El coche, y los tres perseguidores, cada uno con su dibujo.*

## Lo que sobra

- Al cargar los caracteres copia 256 y solo hay 186. Los otros 70 son **colores tomados por dibujos**. No se ven.
- El motor de sonido sabe guardar la música, callarla y seguir luego por donde iba. Nadie se lo pide.

## Qué se ha comprobado

- Una partida entera de un programa nuestro, con las teclas: pasó dos rondas y acabó en la tercera, con 55.790 puntos. Ensaya cada jugada en una copia de la máquina, cosa que un jugador no puede hacer. De la cuarta y la quinta conocemos el plano y el código, pero no las hemos jugado.
- Que por debajo de un puente no te cogen, y las cuentas de la gasolina: en marcha.
- En las imágenes no se ha escrito nada en la memoria.
- No hemos jugado con joystick.
- No está probado en un MSX de verdad.
