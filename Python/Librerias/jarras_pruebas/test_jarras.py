import pytest

from jarras import *

# Jarra vacia
def test_llenar_Jarra_feliz():
    
    resultado_esperado = 0

    jarra = Jarra(1000)
    
    contenido_real = jarra.contenido

    assert contenido_real == resultado_esperado
    
def test_Jarra_capacidad_0():
    
    with pytest.raises(ValueError):
        jarra = Jarra(0)
    
def test_Jarra_contenido_menos1():
    with pytest.raises(ValueError):
        jarra = Jarra(100,-1)
    
def test_Jarra_contenido_mayor_que_capacidad():
    resultado_esperado = 1000
    
    jarra = Jarra(1000,1100)
        
    contenido_real = jarra.contenido
    
    assert contenido_real == resultado_esperado



@pytest.mark.parametrize("capacidad, contenido, salida",[
    (10,0,10),
    (10,5,10),
    (10,10,10)
])
def test_jarra_llenar_parametrizado(capacidad,contenido,salida):
    
            
    jarra = Jarra(capacidad,contenido)
    jarra.llenar()
        
    contenido_real = jarra.contenido
            
    assert contenido_real ==salida


@pytest.mark.parametrize("capacidad, contenido, salida",[
    (10,0,0),
    (10,5,0),
    (10,10,0)
])
def test_jarra_vaciar_parametrizado(capacidad,contenido,salida):
    
            
    jarra = Jarra(capacidad,contenido)
    jarra.vaciar()
        
    contenido_real = jarra.contenido
            
    assert contenido_real == salida

def test_Jarra_servir_mas_de_lo_que_puede():
    jarra = Jarra(20)
    with pytest.raises(ValueError):
        jarra.servir(50)




@pytest.mark.parametrize("capacidad, contenido,servir, salida",[
    (10,10,10,0),
    (10,5,5,0),
    (10,7,5,2),
    (10,0,0,0)
    
])
def test_Jarra_servir_parametrizado(capacidad,contenido,servir,salida):
    jarra = Jarra(capacidad,contenido)
    jarra.servir(servir)
    assert jarra.contenido == salida
    
    
    
    
@pytest.mark.parametrize("capacidad, contenido, excepcion_esperada, mensaje_esperado", [
    (0, 100, ValueError, "La capacidad debe ser superior a 0"),
    (100, -1, ValueError, "El contenido debe ser igual o superior a 0")
])
def test_constructor_jarra_error(capacidad, contenido, excepcion_esperada, mensaje_esperado):
    with pytest.raises(excepcion_esperada, match=mensaje_esperado):
        Jarra(capacidad, contenido)