class NombreClase:

    def __init__(self, atributo1, atributo2 = 0):
        self.atributo1 = atributo1
        self.atributo2 = atributo2

    def __str__(self):
        return f"{self.atributo1}, {self.atributo2}"

    def __eq__(self, otro):
        return self.atributo1 == otro.atributo1

    def metodo(self):
        pass

    def metodo_con_parametro(self, cantidad):
        pass

    def metodo_con_objeto(self, otro):
        pass
    
    
    
if __name__ == "__main__":

    # Crear objetos
    objeto1 = NombreClase(10, 20)
    objeto2 = NombreClase(30, 40)

    # Mostrar objetos (__str__)
    print(objeto1)
    print(objeto2)

    # Comparar objetos (__eq__)
    print(objeto1 == objeto2)

    # Acceder a un atributo
    print(objeto1.atributo1)

    # Modificar un atributo
    objeto1.atributo1 = 50

    # Llamar a un método
    objeto1.metodo()

    # Llamar a un método con parámetro
    objeto1.metodo_con_parametro(20)

    # Llamar a un método pasando otro objeto
    objeto1.metodo_con_objeto(objeto2)

    # Mostrar el resultado de un método
    print(objeto1.metodo())