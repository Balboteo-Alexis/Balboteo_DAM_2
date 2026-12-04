#  pip install pytest


def sumatorio(n: int) -> int:
    if not isinstance(n, int) or isinstance(n, bool):
        raise TypeError("Solo se aceptan enteros")
    if n < 0:
        raise ValueError("El numero debe ser igual o superio a cero")
    sumatorio = 0
    for i in range(1, n + 1):
        sumatorio += i
    return sumatorio


def factorial(n: int) -> int:
    if n < 0:
        raise ValueError("El numero debe ser superio a cero")

    factorial = 1
    for i in range(1, n + 1):
        factorial *= i
    return factorial
