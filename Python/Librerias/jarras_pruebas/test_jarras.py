import pytest

from jarras import *


def test_llenar_Jarra_feliz():
    resultado_esperado = 6

    jarra = Jarra(1000)


    jarra.llenar()
