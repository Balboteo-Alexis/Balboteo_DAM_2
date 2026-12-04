import pytest

from libreria import *


def test_sumatorio_de_3():
    # 1.preparacion

    entrada = 3
    resultado_esperado = 6

    # 2.Accion

    resultado_obtenido = sumatorio(entrada)

    # 3. Validacion

    assert resultado_obtenido == resultado_esperado


def test_sumatorio_de_0():
    # 1.preparacion

    entrada = 0
    resultado_esperado = 0

    # 2.Accion

    resultado_obtenido = sumatorio(entrada)

    # 3. Validacion

    assert resultado_obtenido == resultado_esperado


def test_sumatorio_error_que_cero():
    with pytest.raises(ValueError):
        sumatorio(-1)


def test_sumatorio_de_hola():
    with pytest.raises(TypeError):
        sumatorio(True)


def test_factorial_de_4():
    # 1.preparacion

    entrada = 4
    resultado_esperado = 24

    # 2.Accion

    resultado_obtenido = factorial(entrada)

    # 3. Validacion

    assert resultado_obtenido == resultado_esperado


def test_factorial_de_0():
    # 1.preparacion

    entrada = 0
    resultado_esperado = 1

    # 2.Accion

    resultado_obtenido = factorial(entrada)

    # 3. Validacion

    assert resultado_obtenido == resultado_esperado


def test_factorial_error_de_menos2():
    with pytest.raises(ValueError):
        factorial(-2)
