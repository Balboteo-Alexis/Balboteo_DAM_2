// CHULETA DE DART 3 · Programación Multimedia · Relaciones 1, 2 y 3
// ÍNDICE — En VS Code pulsa Ctrl + F y busca @ seguido del número.
// Ejemplo: para leer un entero, busca @02 y pulsa Esc para volver al código.
//
// 01  Empezar un programa        main, import, print, ejecutar
// 02  Pedir datos por teclado    stdin, stdout, int?, tryParse, null, ??
// 03  Tipos y operaciones        int, double, String, bool, final, const, ~/ y %
// 04  Tomar decisiones           if, else, &&, ||, ==, switch por rangos
// 05  Repetir y acumular         for, while, do-while, contador, máximo, menú
// 06  Trabajar con listas        List, índices, add, remove, for-in, media
// 07  Buscar por clave           Map, consultar, actualizar, borrar, recorrer
// 08  Escribir funciones         void, return, =>, parámetros [] y {}
// 09  Resolver con recursividad  caso base, factorial, MCD
// 10  Manipular texto            trim, split, join, contains, invertir palabras
// 11  Validar formatos           RegExp, RGB, correo, DNI con letra
// 12  Elegir al azar y enumerar  Random, enum, values, byName, try-catch
// 13  Fechas y enlaces           DateTime, Duration, Uri, queryParameters
// 14  Organizar y probar         import local, lib/, test(), expect(), dart test
// 15  Algoritmos de clase        primo, Fibonacci, cociente, resto, cambio de base

import 'dart:io';
import 'dart:math';

// @01 — EMPEZAR. Ejecuta en la terminal: dart run chuleta_dart.dart
void main() {
  // Para practicar otro apartado, cambia esta llamada por la que te interese.
  entradaMuseo();
}

// @02 — TECLADO. El teclado entrega texto, aunque escribas 17.
void entradaMuseo() {
  stdout.write('Introduce la edad: '); // El cursor sigue en la misma línea.
  String texto = (stdin.readLineSync() ?? '').trim();
  int? edad = int.tryParse(texto); // '17' → 17; 'hola' o '' → null.
  if (edad == null || edad < 0) {
    print('Edad no válida');
    return; // Aquí termina la función.
  }
  int precio = precioEntrada(edad);
  print(precio == 0 ? 'Entrada gratis' : 'La entrada cuesta $precio €');
}
// Para decimales: double? peso = double.tryParse(texto.replaceAll(',', '.'));
// int.parse('hola') lanza FormatException. Usa tryParse para validar entradas.
// String? admite null. Dato ?? alternativa usa la alternativa si falta el dato.
// El signo ! en dato! afirma que hay valor. Si realmente era null, falla.

// @03 — TIPOS Y OPERADORES. int en minúscula; String con S mayúscula.
void tipos() {
  int piezas = 7;
  double coste = 2.50;
  String nombre = 'Sensor';
  bool disponible = piezas > 0;
  const int unidadesPorCaja = 3; // Valor conocido antes de ejecutar.
  final fecha = DateTime.now();  // Se asigna una vez, durante la ejecución.
  print('$nombre: ${(piezas * coste).toStringAsFixed(2)} €');
  print('$disponible · $fecha');
  print(piezas / unidadesPorCaja);  // División con decimales.
  print(piezas ~/ unidadesPorCaja); // 2 cajas completas.
  print(piezas % unidadesPorCaja);  // 1 pieza suelta.
  // var infiere el tipo: var n = 3; equivale aquí a int n = 3;
  // dynamic admite cambiar de tipo: dynamic dato = 3; dato = 'tres';
}

// @04 — CONDICIONES. = asigna; == compara; != significa distinto.
// && exige ambas condiciones; || exige al menos una; ! niega una condición.
String clasificar(int nota) {
  if (nota < 0 || nota > 10) {
    return 'Nota no válida';
  } else if (nota >= 5) {
    return 'Aprobado';
  } else {
    return 'Suspenso';
  }
}

int precioEntrada(int edad) {
  switch (edad) {
    case < 0:
      throw ArgumentError('La edad debe ser positiva o cero');
    case >= 0 && <= 5:
      return 0;
    case >= 6 && <= 17:
      return 5;
    case >= 18 && <= 64:
      return 9;
    default:
      return 6;
  }
}
// Dentro de un case: break sale del switch; return sale de toda la función.

// @05 — BUCLES. for cuando conoces las vueltas; while cuando esperas una señal.
void bucles() {
  for (int i = 1; i <= 3; i++) {
    print('Turno $i'); // 1, 2, 3
  }
  int cantidad = 0;
  double total = 0;
  double mayor = 0;
  while (true) {
    stdout.write('Peso en kg (0 para terminar): ');
    final linea = stdin.readLineSync();
    if (linea == null) break;
    final peso = double.tryParse(linea.trim().replaceAll(',', '.'));
    if (peso == null || peso < 0) {
      print('Peso no válido');
      continue; // Vuelve a pedir el dato.
    }
    if (peso == 0) break; // Termina antes de contar el 0.
    cantidad++;
    total += peso;
    if (peso > mayor) mayor = peso;
  }
  print('Capturas: $cantidad. Total: $total kg');
  if (cantidad > 0) print('Mayor: $mayor kg');
}

void menu() {
  String opcion;
  do {
    stdout.write('1. Saludar | 0. Salir: ');
    opcion = stdin.readLineSync()?.trim() ?? '0';
    if (opcion == '1') print('Hola');
  } while (opcion != '0'); // do-while entra al menos una vez.
}

// @06 — LISTAS. Primera posición: 0. Última posición: length - 1.
void listas() {
  List<int> notas = [6, 8, 5];
  notas.add(9);       // Añade al final.
  notas[0] = 7;       // Modifica la primera nota.
  notas.remove(5);    // Quita la primera aparición del valor 5.
  notas.removeAt(0);  // Quita el elemento de la posición 0.
  if (notas.isEmpty) return;
  int suma = 0;
  int mayor = notas.first;
  for (final nota in notas) {
    suma += nota;
    if (nota > mayor) mayor = nota;
  }
  print('Media: ${suma / notas.length}. Máxima: $mayor');
  for (int i = 0; i < notas.length; i++) {
    print('Posición $i: ${notas[i]}');
  }
}

// @07 — MAPAS. Una clave identifica un valor.
void inventario() {
  Map<String, int> stock = {'cable': 3};
  stock['sensor'] = 5; // Añade la clave o cambia su valor.
  stock['cable'] = (stock['cable'] ?? 0) + 2;
  print(stock['fusible'] ?? 0); // La consulta de una clave ausente devuelve null.
  print(stock.containsKey('sensor'));
  for (final entrada in stock.entries) {
    print('${entrada.key}: ${entrada.value}');
  }
  stock.remove('sensor');
  // stock.keys → claves; stock.values → cantidades.
}

// @08 — FUNCIONES. Se escriben como: tipoDevuelto nombre(parámetros) { ... }
void saludar(String nombre) => print('Hola, $nombre'); // void: solo actúa.
int sumar(int a, int b) => a + b; // => devuelve una expresión.

// [] = opcional por posición. presupuesto(2) → 40; presupuesto(2, 5) → 45.
double presupuesto(int horas, [double piezas = 0]) {
  return horas * 20.0 + piezas;
}

// {} = por nombre. Llamada: etiqueta(nombre: 'Sensor', urgente: true).
String etiqueta({required String nombre, bool urgente = false}) {
  return urgente ? '$nombre (urgente)' : nombre;
}

// @09 — RECURSIVIDAD. 1) ¿Cuándo paro? 2) ¿Qué llamada me acerca a ese punto?
int factorial(int n) {
  if (n < 0) throw ArgumentError('Introduce un entero mayor o igual que 0');
  if (n <= 1) return 1;
  return n * factorial(n - 1); // factorial(4) = 4 × 3 × 2 × 1.
}

int mcd(int a, int b) {
  if (b == 0) return a.abs();
  return mcd(b, a % b); // mcd(48, 18) → 6.
}

// @10 — CADENAS. Estos métodos devuelven un resultado que puedes guardar.
void cadenas() {
  String frase = '  Falla   el SENSOR  ';
  String limpia = frase.trim().toLowerCase();
  List<String> palabras = limpia.split(RegExp(r'\s+'));
  print(palabras.join(' '));          // falla el sensor
  print(palabras.reversed.join(' ')); // sensor el falla
  print(limpia.contains('sensor'));   // true
  print(palabras.where((p) => p == 'sensor').length); // Palabras exactas.
  print('GAT-0427'.substring(4));    // 0427 (desde el índice 4).
}

// @11 — VALIDACIONES. ^ inicio, $ fin, [0-9] un dígito, {4} cuatro veces.
// r'...' conserva las barras de la expresión. hasMatch devuelve bool.
bool esCodigo(String s) => RegExp(r'^GAT-[0-9]{4}$').hasMatch(s);
bool esRgb(String s) =>
    RegExp(r'^#([0-9A-Fa-f]{3}|[0-9A-Fa-f]{6})$').hasMatch(s);
bool esCorreoBasico(String s) =>
    RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(s);

bool esDni(String s) {
  final dni = s.trim().toUpperCase();
  if (!RegExp(r'^[0-9]{8}[A-Z]$').hasMatch(dni)) return false;
  const letras = 'TRWAGMYFPDXBNJZSQVHLCKE';
  final numero = int.parse(dni.substring(0, 8));
  return dni[8] == letras[numero % 23];
}

// @12 — AZAR Y ENUM. nextInt(n) genera enteros desde 0 hasta n - 1.
enum Rareza { comun, rara, epica }

void sorteo() {
  final azar = Random();
  print(azar.nextInt(6) + 1); // Dado del 1 al 6.
  final opciones = Rareza.values;
  final carta = opciones[azar.nextInt(opciones.length)];
  print(carta.name);
  try {
    print(Rareza.values.byName('legendaria'));
  } on ArgumentError {
    print('Rareza desconocida');
  }
}

// @13 — FECHAS Y URI. Ejemplo: una visita siete días después del aviso.
void agenda() {
  final aviso = DateTime(2026, 12, 2);
  final visita = aviso.add(const Duration(days: 7));
  print(visita.day);                    // 9
  print(visita.difference(aviso).inDays); // 7
  print(DateTime.tryParse('2026-12-02')); // Formato año-mes-día.
  final enlace = Uri.parse('https://ejemplo.es/avisos?id=27&q=pieza%20rota');
  print(enlace.host);                 // ejemplo.es
  print(enlace.path);                 // /avisos
  print(enlace.queryParameters['q']); // pieza rota
  print(Uri.encodeComponent('pieza rota')); // pieza%20rota
  print(Uri.decodeComponent('pieza%20rota')); // pieza rota
}

// @14 — ARCHIVOS Y TESTS. Plantilla para un proyecto llamado repaso.
// Si dos .dart están en la misma carpeta, importa por nombre:
//   import 'validaciones.dart';
// Los import van al principio del archivo. Después: print(esCodigo('GAT-0427'));
//
// En un proyecto Dart, guarda esCodigo (apartado 11) en lib/validaciones.dart.
// Desde la raíz del proyecto: dart pub add dev:test
// Copia el bloque siguiente en test/validaciones_test.dart y ejecuta: dart test
/*
import 'package:repaso/validaciones.dart'; // repaso = name de pubspec.yaml
import 'package:test/test.dart';

void main() {
  test('El código exige cuatro cifras', () {
    expect(esCodigo('GAT-0427'), isTrue);
    expect(esCodigo('GAT-427'), isFalse);
  });
}
*/

// @15 — ALGORITMOS. Ejemplos para recordar la estructura de cada operación.
bool esPrimo(int n) {
  if (n < 2) return false;
  for (int divisor = 2; divisor * divisor <= n; divisor++) {
    if (n % divisor == 0) return false;
  }
  return true;
}

List<int> fibonacci(int cantidad) {
  List<int> serie = [];
  int a = 0;
  int b = 1;
  for (int i = 0; i < cantidad; i++) {
    serie.add(a);
    final siguiente = a + b;
    a = b;
    b = siguiente;
  }
  return serie; // fibonacci(5) → [0, 1, 1, 2, 3]
}

void conversiones() {
  print(17 ~/ 5); // Cociente entero: 3
  print(17 % 5);  // Resto: 2
  print(13.toRadixString(2));       // Decimal a binario: '1101'
  print(int.parse('1101', radix: 2)); // Binario a decimal: 13
  print(255.toRadixString(16));     // Hexadecimal: 'ff'
}
