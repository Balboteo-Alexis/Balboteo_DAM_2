from abc import ABC, abstractmethod
import math


class CuerpoGeometrico(ABC):

    @abstractmethod
    def superficie(self):
        pass

    @abstractmethod
    def volumen(self):
        pass


class Cubo(CuerpoGeometrico):

    def __init__(self, lado = 1):
        self.lado = lado

    def __str__(self):
        return f"Cubo(Lado = {self.lado})"

    def volumen(self):
        return self.lado ** 3

    def superficie(self):
        return 6 * self.lado ** 2


class Cilindro(CuerpoGeometrico):

    def __init__(self, radio = 1, altura = 1):
        self.radio = radio
        self.altura = altura

    def __str__(self):
        return f"Cilindro(Radio = {self.radio}, Altura = {self.altura})"

    def volumen(self):
        return math.pi * self.radio ** 2 * self.altura

    def superficie(self):
        return 2 * math.pi * self.radio * (self.radio + self.altura)


if __name__ == "__main__":

    cilindro = Cilindro(2, 4)
    cubo = Cubo(3)

    print(cubo)
    print(cubo.superficie())
    print(cubo.volumen())

    print(cilindro)
    print(cilindro.superficie())
    print(cilindro.volumen())