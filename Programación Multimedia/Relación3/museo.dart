import 'dart:io';

void main() {
  int precio = 0;

  stdout.write("Introduce la edad del visitante: ");
  int edad = int.parse(stdin.readLineSync()!);

  if (edad >= 0) {
    switch (edad) {
      case >= 0 && <= 5:
        precio = 0;
        break;

      case >= 6 && <= 17:
        precio = 5;
        break;

      case >= 18 && <= 64:
        precio = 9;
        break;

      default:
        precio = 6;
    }

    print("La entrada cuesta:${precio} ");
  }else{
    print("edad no valida");
  }
}
