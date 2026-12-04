// Alexis Balboteo González

import 'dart:io';

void main() {
  const double usd = 1.08;
  const double eur = 1;

  double euros = 0;
  String moneda = '';
  double resultado = 0;

  try {
    stdout.write("Introduce el importe en euros: ");
    euros = double.parse(stdin.readLineSync()!);

    if (euros < 0) {
      print("El importe es no numérico, vacío o negativo");
      print("Operación terminada");
    } else {
      stdout.write("A qué moneda quieres el dinero(EUR o USD): ");
      moneda = stdin.readLineSync()!;
      moneda = moneda.toLowerCase();

      print(euros);

      switch (moneda) {
        case 'usd':
          resultado = euros / usd;
          break;

        case 'eur':
          resultado = euros / eur;
          break;

        default:
          print("moneda no válida");
      }
      print("El resultado es de:  $resultado");
    }
  } catch (ex1) {
    print("El importe es no numérico, vacío o negativo");
    print("Operación terminada");
  }
}
