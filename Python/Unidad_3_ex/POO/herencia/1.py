class Vehiculo:

    def __init__(self, marca, velocidad = 0):
        if velocidad < 0:
            raise ValueError("Velocidad incorrecta")

        self.marca = marca
        self.velocidad = velocidad

    def __str__(self):
        return f"Marca: {self.marca} | Velocidad: {self.velocidad}"

    def __eq__(self, otro):
        return self.marca == otro.marca and self.velocidad == otro.velocidad

    def acelerar(self, cantidad):
        self.velocidad += cantidad

    def frenar(self):
        self.velocidad = 0


class Coche(Vehiculo):

    def __init__(self, marca, velocidad, puertas):
        super().__init__(marca, velocidad)

        if puertas <= 0:
            raise ValueError("Número de puertas incorrecto")

        self.puertas = puertas

    def __str__(self):
        return f"{super().__str__()} | Puertas: {self.puertas}"

    def __eq__(self, otro):
        return super().__eq__(otro) and self.puertas == otro.puertas

    def acelerar(self, cantidad):
        super().acelerar(cantidad)
        print("El coche está acelerando")

    def tocar_claxon(self):
        print("¡Piiii!")


if __name__ == "__main__":

    coche1 = Coche("Seat", 0, 5)
    coche2 = Coche("BMW", 0, 3)

    print(coche1)
    print(coche2)

    print(coche1 == coche2)

    # Método sobrescrito
    coche1.acelerar(50)

    # Método heredado
    coche1.frenar()

    # Método propio del hijo
    coche1.tocar_claxon()

    # Atributo heredado
    print(coche1.velocidad)

    # Atributo propio
    print(coche1.puertas)