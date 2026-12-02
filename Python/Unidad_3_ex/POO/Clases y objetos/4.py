class Tarjeta:

    def __init__(self, titular, saldo = 0):
        self.titular = titular
        self.saldo = saldo

    def pagar(self, cantidad):
        if cantidad > self.saldo:
            raise ValueError("Saldo insuficiente")

        self.saldo -= cantidad

    def recibir_ingreso(self, cantidad):
        self.saldo += cantidad


class TarjetaCredito(Tarjeta):

    def __init__(self, titular, limite_credito,
                 saldo = 0, deuda_acumulada = 0):

        super().__init__(titular, saldo)

        self.deuda_acumulada = deuda_acumulada
        self.limite_credito = limite_credito

    def posponer_pago(self, cantidad):
        if self.deuda_acumulada + cantidad > self.limite_credito:
            raise ValueError("Límite de crédito superado")

        self.deuda_acumulada += cantidad

    def pagar_deudas(self):
        self.pagar(self.deuda_acumulada)
        self.deuda_acumulada = 0


if __name__ == "__main__":

    tarjeta = Tarjeta("Pepe", 500)

    tarjeta.pagar(100)
    tarjeta.recibir_ingreso(200)

    print(tarjeta.saldo)

    tarjetaCredito = TarjetaCredito("Pedro", 1000, 500)

    tarjetaCredito.posponer_pago(200)
    tarjetaCredito.posponer_pago(100)

    print(tarjetaCredito.deuda_acumulada)
    print(tarjetaCredito.saldo)

    tarjetaCredito.pagar_deudas()

    print(tarjetaCredito.deuda_acumulada)
    print(tarjetaCredito.saldo)