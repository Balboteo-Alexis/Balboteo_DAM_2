class Padre:

    def __init__(self, atributo1, atributo2):
        self.atributo1 = atributo1
        self.atributo2 = atributo2

    def __str__(self):
        return f"{self.atributo1}, {self.atributo2}"

    def __eq__(self, otro):
        return self.atributo1 == otro.atributo1

    def metodo(self):
        pass


class Hijo(Padre):

    def __init__(self, atributo1, atributo2, atributo3):
        super().__init__(atributo1, atributo2)
        self.atributo3 = atributo3

    def __str__(self):
        return f"{super().__str__()}, {self.atributo3}"

    def __eq__(self, otro):
        return super().__eq__(otro) and self.atributo3 == otro.atributo3

    def metodo(self):
        pass

    def metodo_propio(self):
        pass


if __name__ == "__main__":

    padre = Padre(10, 20)
    hijo1 = Hijo(10, 20, 30)
    hijo2 = Hijo(40, 50, 60)

    print(padre)
    print(hijo1)

    print(hijo1 == hijo2)

    # Acceder a un atributo heredado
    print(hijo1.atributo1)

    # Acceder a un atributo propio
    print(hijo1.atributo3)

    # Llamar a métodos
    hijo1.metodo()
    hijo1.metodo_propio()