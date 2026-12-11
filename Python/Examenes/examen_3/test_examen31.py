import pytest

from practica31 import *

@pytest.mark.parametrize("compannia, acciones, cambio,resultado",[
    ("nvda", 10, "euro", 1562.0),
    ("sony", 5, "dolar",132.88),
    ("bmw", 20, "libra",964.79)
])
def test_convertir_cacciones(compannia, acciones, cambio,resultado):
    
    assert convertir_acciones(compannia, acciones, cambio) == resultado
    
    
    
    
def test_convertir_acciones_moneda_inexistente():
    
    with pytest.raises(ValueError):
           convertir_acciones("bmw", 20, "laaaalibra")
               
               
                
def test_convertir_acciones_moneda_inexistente():
    
    with pytest.raises(ValueError):
           convertir_acciones("bmw", 20, "laaaalibra")



    
def test_convertir_acciones_compannia_inexistente():
    
    with pytest.raises(ValueError):
           convertir_acciones("bmaaw", 20, "libra")
 