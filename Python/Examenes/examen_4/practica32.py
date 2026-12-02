# Autor: Alexis Balboteo    2/12/2026
from abc import ABC, abstractmethod


class Empleado(ABC):

    def __init__(self, id_empleado: int, nombre: str, salario_base: float = 0):
        self.id_empleado = id_empleado
        self.nombre = nombre
        self.salario_base = salario_base

    @abstractmethod
    def calcular_salario(self) -> float:
        pass

    @abstractmethod
    def obtener_rol(self) -> str:
        pass

    def __str__(self):
        return (
            f" {self.nombre} | Rol: {self.obtener_rol()} | Salario: {self.salario_base}"
        )

    def __gt__(self, otroEmpleado):
        resultado = False
        if self.salario_base > otroEmpleado.salario_base:
            resultado = True
        return resultado


class EmpleadoTiempoCompleto(Empleado):

    def __init__(
        self, id_empleado: int, nombre: str, salario_base: float, bono_fijo=100):

        super().__init__(id_empleado, nombre, salario_base)
        self.bono_fijo = bono_fijo

    def calcular_salario(self) -> float:
        return self.salario_base + self.bono_fijo

    def obtener_rol(self) -> str:
        return "Tiempo Completo"


class EmpleadoTiempoParcial(Empleado):

    def __init__(self, id_empleado: int, nombre: str, horas, salario_hora):
        super().__init__(id_empleado, nombre)
        self.horas = horas
        self.salario_hora = salario_hora

    def calcular_salario(self) -> float:
        return self.horas * self.salario_hora

    def obtener_rol(self) -> str:
        return "Tiempo Parcial"


class Gerente(Empleado):

    def __init__(
        self,
        id_empleado: int,
        nombre: str,
        salario_base: float,
        empleados_a_cargo: int = 0,
        comision_por_empleado: float = 0,
    ):
        super().__init__(id_empleado, nombre, salario_base)
        self.empleados_a_cargo = empleados_a_cargo
        self.comision_por_empleado = comision_por_empleado

    def calcular_salario(self) -> float:
        return self.salario_base + (self.comision_por_empleado * self.empleados_a_cargo)

    def obtener_rol(self) -> str:
        return "Gerente"


if __name__ == "__main__":

    empleado1 = EmpleadoTiempoCompleto(1, "Pikachu", 1000, 200)
    empleado2 = EmpleadoTiempoParcial(2, "Charizard", 40, 7.5)
    empleado3 = Gerente(3, "Bulbasur", 1500, 10, 50)

    print(f"Empleado 1 salario:  {empleado1.calcular_salario()}")
    print(f"Empleado 2 salario:  {empleado2.calcular_salario()}")
    print(f"Empleado 3 salario:  {empleado3.calcular_salario()}")

    print("------------")

    print(empleado1)
    print(empleado2.__str__())
    print(empleado3.__str__())
    print(empleado1.__gt__(empleado3))
