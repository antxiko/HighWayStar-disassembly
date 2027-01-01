"""El cartucho ejecutado. Hace falta la BIOS de un MSX1 japones (variable MSX_BIOS)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import partida as J  # noqa: E402


class Juego(unittest.TestCase):
    def setUp(self):
        self.p = J.Partida()
        self.p.empieza()

    def lejos(self):
        for a in (0xE016, 0xE020, 0xE030):
            self.p.m.mem[a], self.p.m.mem[a + 1] = 93, 3

    def test_se_llega_a_todo(self):
        """A todas las banderas de las cinco rondas y a las dos gasolineras."""
        m, r = self.p.m, J.Maquina().cartucho
        for k in range(5):
            a = 0x23A3 + (r[0x3C6 + 2 * k] | r[0x3C7 + 2 * k] << 8)
            for q in range(5):
                self.assertIn((r[a + 0x31 + 2 * q], r[a + 0x32 + 2 * q]), self.p.calle)
        for g in J.GASOLINERAS:
            self.assertIn(g, self.p.calle)

    def test_la_gasolina(self):
        """Dos menos por paso; diez mas en la gasolinera, hasta 1.280."""
        p = self.p
        self.lejos()
        g = p.gasolina()
        p.pasos(5)
        self.assertEqual(g - p.gasolina(), 10)
        p.m.mem[0xE012], p.m.mem[0xE013], p.m.mem[0xE014] = 8, 25, 0xFF
        g = p.gasolina()
        p.pasos(5)
        self.assertEqual(p.gasolina() - g, 50)
        p.pasos(60)
        self.assertIn(p.gasolina(), (1278, 1280, 1286, 1288, 1284, 1282))

    def test_por_debajo_de_un_puente_no_le_cogen(self):
        p, m = self.p, self.p.m
        p.m.mem[0xE015] = 0
        m.mem[0xE057] = 200
        m.mem[0xE014] = 0xFF
        for a in (0xE016, 0xE020, 0xE030):
            m.mem[a], m.mem[a + 1] = p.yo()
            m.mem[a + 3] = 0x11
        m.cuadros(1)
        self.assertIsNone(m.hasta(J.MUERE, tope=3))
        m.mem[0xE015] = 6
        self.assertEqual(m.hasta(J.MUERE, tope=60), J.MUERE)


if __name__ == "__main__":
    unittest.main()
