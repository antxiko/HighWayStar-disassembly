# Secrets

## Nothing is left to chance

Nothing in the game is random. The flags, bags and skulls are always in the same place, and the pursuers always decide the same way. **The same keys give the same game.** We noticed when playing twelve at once: they were carbon copies.

## How your pursuers think

They only decide at crossings. They look at whether you are further away sideways or up and down, and go that way; if there is no street, they try left, down, right and up, in that order.

The car takes a step every 16 loops of the game, and they take one every 22, 24 and 20. **You are faster than all three.**

## The same game in other clothes

Almost the whole engine is also in [Funky Mouse](https://antxiko.github.io/FunkyMouse-disassembly/), from 1984: the city is a house, the bridges are boxes, the car is a mouse and the pursuers are cats. Even the numbers are the same: 16, 22, 24 and 20.

High Way Star is dated 1983 and signed **Way Limit**, with two names, Y. Itakura and R. Tokuda. Funky Mouse is signed ZAP Corp. Who did what, we don't know.

![the title screen](imagenes/portada.png)

## A call that falls short

Every time the car turns, the game calls the BIOS at 003Dh. No routine starts there: it lands **in the middle of another one**. In our BIOS it ends up by luck in the next one, which sets the function keys back to factory settings, and nothing happens.
