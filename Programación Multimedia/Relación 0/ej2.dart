// CHULETA DART 3. Busca [04] con Ctrl+F. Ejecuta dart chuleta_dart.dart 04
// [01] Programa mínimo y comentarios
// [02] Variables y tipos
// [03] final, const y late
// [04] Teclado: pedir texto
// [05] Teclado: pedir enteros y decimales
// [06] Conversiones
// [07] Operadores aritméticos
// [08] Comparaciones y lógica
// [09] Null safety
// [10] String e interpolación
// [11] if, else if, else y ternario
// [12] switch clásico y expresión switch
// [13] for, for-in, break y continue
// [14] while y do-while
// [15] List: declarar, acceder y recorrer
// [16] List: modificar, ordenar y copiar
// [17] Set: valores únicos
// [18] Map: declarar, consultar, actualizar y recorrer
// [19] Colecciones anidadas
// [20] Matrices y List.generate
// [21] Iterable: where, map y expand
// [22] Iterable: buscar y comprobar
// [23] fold, reduce y media
// [24] Spread y control de flujo en colecciones
// [25] Funciones void, con retorno y de flecha
// [26] Parámetros posicionales opcionales
// [27] Parámetros nombrados y required
// [28] Funciones anónimas y callbacks
// [29] Funciones locales y closures
// [30] Recursividad
// [31] Genéricos y typedef
// [32] Excepciones y validación
// [33] Clase, objeto, atributos y métodos
// [34] Constructores nombrados, redirección y const
// [35] Inicializadores y factory
// [36] Encapsulación, getters y setters
// [37] Miembros static
// [38] Herencia y polimorfismo
// [39] Clases abstractas e interfaces
// [40] Mixins
// [41] Enums
// [42] Cascadas, igualdad e identidad
// [43] Extensiones
// [44] Records y patrones de Dart 3
// [45] Future, async y await
// [46] Generadores y streams
// [47] Imports, matemáticas y aleatorios
// [48] DateTime y Duration
// [49] Expresiones regulares
// [50] Ejercicio resuelto: estadísticas de notas
// [51] Ejercicio resuelto: frecuencia de palabras
// [52] Ejercicio resuelto: agenda con menú
// [53] Ejercicio resuelto: carrito con POO
// [54] Ejercicio resuelto: números primos y tabla
// [55] Ejercicio resuelto: sumar filas y columnas
// [56]–[75] Relación 1, ejercicios 1 a 20.
import 'dart:io';
import 'dart:async';
import 'dart:math' as math;
import 'dart:math' show Random, sqrt;

Future<void> main(List<String> args) async {
  final ejemplos = <FutureOr<void> Function()>[
    s01,
    s02,
    s03,
    s04,
    s05,
    s06,
    s07,
    s08,
    s09,
    s10,
    s11,
    s12,
    s13,
    s14,
    s15,
    s16,
    s17,
    s18,
    s19,
    s20,
    s21,
    s22,
    s23,
    s24,
    s25,
    s26,
    s27,
    s28,
    s29,
    s30,
    s31,
    s32,
    s33,
    s34,
    s35,
    s36,
    s37,
    s38,
    s39,
    s40,
    s41,
    s42,
    s43,
    s44,
    s45,
    s46,
    s47,
    s48,
    s49,
    s50,
    s51,
    s52,
    s53,
    s54,
    s55,
    s56,
    s57,
    s58,
    s59,
    s60,
    s61,
    s62,
    s63,
    s64,
    s65,
    s66,
    s67,
    s68,
    s69,
    s70,
    s71,
    s72,
    s73,
    s74,
    s75,
  ];
  final n = args.isEmpty ? null : int.tryParse(args.first);
  if (n == null || n < 1 || n > ejemplos.length) {
    print('Uso: dart chuleta_dart.dart NUMERO (01 a 75)');
    return;
  }
  await ejemplos[n - 1]();
}

// [01] Programa mínimo y comentarios
// Para un ejercicio independiente usa void main() { ... }. print añade un salto. // comenta una línea y /* ... */ un bloque.
void s01() {
  print('Hola, Dart');
  stdout.write('A');
  stdout.writeln('B');
}

// [02] Variables y tipos
// var infiere un tipo que se mantiene. num admite int y double. Object admite cualquier valor no nulo; dynamic difiere las comprobaciones.
void s02() {
  int edad = 19;
  double precio = 3.5;
  num n = 2;
  n = 2.5;
  bool activo = true;
  var nombre = 'Ana';
  Object dato = 42;
  dynamic libre = 'Hola';
  print([edad, precio, n, activo, nombre, dato, libre]);
}

// [03] final, const y late
// final se asigna una vez. const exige un valor de compilación. late pospone la inicialización.
void s03() {
  final ahora = DateTime.now();
  const limite = 10;
  late final String mensaje;
  mensaje = 'Listo';
  final lista = [1];
  lista.add(2);
  print([ahora, limite, mensaje, lista]);
}

// [04] Teclado: pedir texto
// Importa dart:io. stdout.write muestra el aviso sin salto. readLineSync devuelve String? y null al terminar la entrada.
void s04() {
  stdout.write('Nombre: ');
  final nombre = stdin.readLineSync()?.trim();
  if (nombre == null || nombre.isEmpty) {
    print('Sin nombre');
    return;
  }
  print('Hola, $nombre');
}

// [05] Teclado: pedir enteros y decimales
// Copia también leerEntero y leerDecimal al final del archivo. Repiten la pregunta si el formato falla y devuelven null al terminar la entrada.
void s05() {
  final edad = leerEntero('Edad: ');
  if (edad == null) return;
  final nota = leerDecimal('Nota: ');
  if (nota == null) return;
  print('Edad $edad, nota $nota');
}

// [06] Conversiones
// parse lanza FormatException si el formato falla. tryParse devuelve null. toStringAsFixed devuelve String.
void s06() {
  final n = int.parse('42');
  final x = double.parse('3.14159');
  print([
    n.toDouble(),
    x.toInt(),
    x.round(),
    x.floor(),
    x.ceil(),
    x.toStringAsFixed(2),
    int.tryParse('abc'),
  ]);
}

// [07] Operadores aritméticos
// / devuelve double, ~/ trunca hacia cero y % calcula el módulo. ++ y -- incrementan o decrementan.
void s07() {
  var a = 7;
  const b = 3;
  print([a + b, a - b, a * b, a / b, a ~/ b, a % b]);
  a += 2;
  a++;
  print(a);
}

// [08] Comparaciones y lógica
// == compara igualdad; = asigna. && exige ambas condiciones; dos barras verticales indican OR. ! niega.
void s08() {
  final x = 7;
  print([
    x == 7,
    x != 3,
    x >= 5,
    x <= 8,
    x > 0 && x < 10,
    x < 0 || x > 100,
    !x.isEven,
  ]);
}

// [09] Null safety
// T? admite null, ?. accede si hay valor, ?? da un alternativo y ??= asigna si es null. x! falla en ejecución si x es null.
void s09() {
  String? texto = obtenerTexto();
  print(texto?.length);
  print(texto ?? 'Sin texto');
  if (texto != null) print(texto.toUpperCase());
  texto ??= 'Ahora tiene valor';
  print(texto);
}

// [10] String e interpolación
// Usa $variable o ${expresión}. substring incluye el inicio y excluye el fin. split separa y join une.
void s10() {
  const nombre = 'Ana';
  final frase = '  Hola $nombre (${nombre.length})  '.trim();
  print([
    frase,
    frase.toUpperCase(),
    frase.contains('Ana'),
    frase.substring(0, 4),
    frase.replaceAll('Ana', 'Eva'),
    'a,b,c'.split(',').join(' / '),
  ]);
}

// [11] if, else if, else y ternario
// El primer caso verdadero se ejecuta. El ternario elige un valor entre dos.
void s11() {
  final nota = 7.5;
  if (nota >= 9) {
    print('Sobresaliente');
  } else if (nota >= 5) {
    print('Aprobado');
  } else {
    print('Suspenso');
  }
  print(nota >= 5 ? 'Apto' : 'No apto');
}

// [12] switch clásico y expresión switch
// default cubre el resto en un switch clásico. En una expresión de Dart 3 se usa _ para el caso general.
void s12() {
  final opcion = 2;
  switch (opcion) {
    case 1:
      print('Alta');
      break;
    case 2:
      print('Consulta');
      break;
    default:
      print('Otra');
  }
  final nota = 7;
  print(switch (nota) {
    >= 9 => 'Sobresaliente',
    >= 5 => 'Aprobado',
    _ => 'Suspenso',
  });
}

// [13] for, for-in, break y continue
// Usa for con índice si lo necesitas y for-in si basta el elemento. continue salta una vuelta; break sale.
void s13() {
  final nombres = ['Ana', 'Luis', 'Eva'];
  for (var i = 0; i < nombres.length; i++) {
    print('$i: ${nombres[i]}');
  }
  for (final nombre in nombres) {
    if (nombre == 'Luis') continue;
    if (nombre == 'Eva') break;
    print(nombre);
  }
}

// [14] while y do-while
// while comprueba al principio. do-while ejecuta el cuerpo al menos una vez.
void s14() {
  var i = 0;
  while (i < 3) {
    print(i);
    i++;
  }
  do {
    print(i);
  } while (i < 3);
}

// [15] List: declarar, acceder y recorrer
// Las listas son ordenadas y admiten repetidos. Índices desde 0 hasta length - 1.
void s15() {
  final ns = <int>[10, 20, 10];
  print(ns[0]);
  if (ns.isNotEmpty) print([ns.first, ns.last]);
  for (final n in ns) {
    print(n);
  }
  final fija = List<int>.filled(3, 0);
  fija[1] = 8;
  print(fija);
}

// [16] List: modificar, ordenar y copiar
// remove borra la primera coincidencia; removeAt usa un índice. sort modifica la lista; un spread hace una copia superficial.
void s16() {
  final ns = [4, 1, 2, 2];
  ns.add(9);
  ns.addAll([7, 8]);
  ns.insert(0, 6);
  ns[0] = 5;
  ns.remove(2);
  ns.removeAt(0);
  ns.removeWhere((n) => n > 7);
  ns.sort((a, b) => b.compareTo(a));
  final copia = [...ns];
  print([copia, copia.reversed.toList(), copia.indexOf(999)]);
}

// [17] Set: valores únicos
// Usa <int>{} para un Set vacío; {} sin contexto crea un Map.
void s17() {
  final a = <int>{1, 2, 3};
  final b = <int>{3, 4};
  a.add(2);
  a.remove(1);
  print([
    a.contains(3),
    a.union(b),
    a.intersection(b),
    a.difference(b),
    [1, 1, 2].toSet(),
  ]);
}

// [18] Map: declarar, consultar, actualizar y recorrer
// Cada clave es única. map[clave] devuelve V? porque puede faltar la clave. containsKey distingue ausencia de valor null.
void s18() {
  final notas = <String, double>{'Ana': 8.5, 'Luis': 6};
  notas['Eva'] = 9;
  notas.update('Luis', (anterior) => anterior + 0.5, ifAbsent: () => 0.5);
  print(notas['Nadie'] ?? 'Sin nota');
  print(notas.containsKey('Eva'));
  for (final e in notas.entries) {
    print('${e.key}: ${e.value}');
  }
  notas.forEach((k, v) => print('$k -> $v'));
  notas.remove('Eva');
  print([notas.keys.toList(), notas.values.toList()]);
}

// [19] Colecciones anidadas
// Ejemplo de List<Map> y Map<String,List>. putIfAbsent crea la lista solo si falta la clave.
void s19() {
  final alumnos = <Map<String, String>>[
    {'nombre': 'Ana', 'grupo': 'A'},
    {'nombre': 'Eva', 'grupo': 'A'},
  ];
  final grupos = <String, List<String>>{};
  for (final alumno in alumnos) {
    final grupo = alumno['grupo'];
    final nombre = alumno['nombre'];
    if (grupo != null && nombre != null)
      grupos.putIfAbsent(grupo, () => <String>[]).add(nombre);
  }
  print(grupos);
}

// [20] Matrices y List.generate
// Genera una lista nueva para cada fila; List.filled con una sola fila reutilizaría esa referencia.
void s20() {
  final m = List.generate(2, (f) => List.generate(3, (c) => f + c));
  m[0][2] = 9;
  for (final fila in m) {
    print(fila.join(' '));
  }
}

// [21] Iterable: where, map y expand
// where filtra; map transforma; expand concatena las secuencias resultantes. toList materializa el resultado.
void s21() {
  final ns = [1, 2, 3, 4];
  print(ns.where((n) => n.isEven).map((n) => n * 2).toList());
  print(
    [
      [1, 2],
      [3],
    ].expand((fila) => fila).toList(),
  );
}

// [22] Iterable: buscar y comprobar
// firstWhere puede usar orElse. any pide al menos uno, every pide todos. take y skip operan por posición.
void s22() {
  final ns = [3, 8, 10];
  print([
    ns.firstWhere((n) => n.isEven, orElse: () => -1),
    ns.any((n) => n < 5),
    ns.every((n) => n > 0),
    ns.take(2).toList(),
    ns.skip(1).toList(),
  ]);
}

// [23] fold, reduce y media
// fold recibe un inicial y funciona con vacío. reduce requiere al menos un elemento. Valida antes de dividir por length.
void s23() {
  final ns = [4, 2, 9];
  final suma = ns.fold<int>(0, (total, n) => total + n);
  final maximo = ns.reduce(math.max);
  print('Suma $suma, máximo $maximo, media ${suma / ns.length}');
}

// [24] Spread y control de flujo en colecciones
// ... expande elementos. ...? acepta una colección nullable. if y for pueden incluir elementos en un literal.
void s24() {
  final base = [1, 2];
  List<int>? extra = obtenerLista();
  print([
    0,
    ...base,
    ...?extra,
    if (base.isNotEmpty) 3,
    for (final n in base) n * 10,
  ]);
  print({
    'a': 1,
    ...{'b': 2},
    for (final n in base) 'n$n': n,
  });
}

// [25] Funciones void, con retorno y de flecha
// El tipo va antes del nombre. return devuelve un valor. => admite una única expresión.
void s25() {
  void saludar(String nombre) {
    print('Hola, $nombre');
  }

  int sumar(int a, int b) {
    return a + b;
  }

  int cuadrado(int n) => n * n;
  saludar('Ana');
  print([sumar(2, 3), cuadrado(4)]);
}

// [26] Parámetros posicionales opcionales
// Los obligatorios van primero. Los opcionales se agrupan entre []. Sin valor por defecto, su tipo debe admitir null.
void s26() {
  String presentar(String nombre, [String saludo = 'Hola', int? edad]) =>
      edad == null ? '$saludo, $nombre' : '$saludo, $nombre ($edad)';
  print(presentar('Ana'));
  print(presentar('Luis', 'Buenas', 20));
}

// [27] Parámetros nombrados y required
// Las llaves agrupan los parámetros nombrados. Se pasan con nombre: valor. required obliga a suministrarlo.
void s27() {
  double precioFinal(
    double base, {
    required double iva,
    double descuento = 0,
  }) => base * (1 - descuento) * (1 + iva);
  print(precioFinal(100, iva: 0.21, descuento: 0.1).toStringAsFixed(2));
}

// [28] Funciones anónimas y callbacks
// int Function(int) describe una función que toma int y devuelve int. Pasar una función no requiere paréntesis.
void s28() {
  int aplicar(int valor, int Function(int) operacion) => operacion(valor);
  final triple = (int n) {
    return n * 3;
  };
  print([aplicar(5, triple), aplicar(5, (n) => n + 1)]);
  [1, 2].forEach((n) => print(n));
}

// [29] Funciones locales y closures
// Una función interna puede conservar variables de su ámbito incluso después de que termine la función exterior.
void s29() {
  int Function() crearContador() {
    var total = 0;
    return () => ++total;
  }

  final contar = crearContador();
  print([contar(), contar(), contar()]);
}

// [30] Recursividad
// Define un caso base y un paso que se acerque a él. El ejemplo calcula 5! = 120.
void s30() {
  int factorial(int n) {
    if (n < 0) throw ArgumentError.value(n);
    if (n <= 1) return 1;
    return n * factorial(n - 1);
  }

  print(factorial(5));
}

// [31] Genéricos y typedef
// T conserva el tipo del argumento. typedef define un alias. Mira también Caja<T> al final.
void s31() {
  T? primeroONulo<T>(List<T> lista) => lista.isEmpty ? null : lista.first;
  final caja = Caja<String>('hola');
  final Transformar<int> duplicar = (n) => n * 2;
  print([
    caja.valor,
    primeroONulo([4, 5]),
    duplicar(3),
  ]);
}

// [32] Excepciones y validación
// on filtra por tipo, catch captura y finally se ejecuta al salir del try. throw lanza y rethrow propaga la excepción capturada.
void s32() {
  try {
    final edad = int.parse('abc');
    if (edad < 0) throw ArgumentError.value(edad);
  } on FormatException catch (e) {
    print('Formato inválido: ${e.message}');
  } on ArgumentError catch (e) {
    print('Valor inválido: $e');
  } finally {
    print('Fin');
  }
}

// [33] Clase, objeto, atributos y métodos
// Ver class Alumno al final. this.nombre inicializa el atributo desde el constructor. final impide reasignarlo.
void s33() {
  final alumna = Alumno('Ana', 7);
  alumna.nota = 8;
  alumna.mostrar();
}

// [34] Constructores nombrados, redirección y const
// Ver class Punto. Un constructor nombrado utiliza Clase.nombre y puede delegar en otro. const exige campos de instancia final.
void s34() {
  const origen = Punto.origen();
  print([origen, const Punto(2, 3)]);
}

// [35] Inicializadores y factory
// Ver class Rectangulo. La lista tras : inicializa antes del cuerpo. factory puede devolver una instancia ya existente o crear una nueva.
void s35() {
  final cuadrado = Rectangulo.cuadrado(4);
  print(cuadrado.area);
}

// [36] Encapsulación, getters y setters
// Ver class Cuenta. El prefijo _ da privacidad a nivel de biblioteca. Un getter se lee como campo y un setter se asigna.
void s36() {
  final cuenta = Cuenta();
  cuenta.saldo = 50;
  cuenta.ingresar(20);
  print(cuenta.saldo);
}

// [37] Miembros static
// Ver class Conversor. Se accede mediante Clase.miembro, sin crear una instancia.
void s37() {
  print(Conversor.metrosACentimetros(2.5));
}

// [38] Herencia y polimorfismo
// Ver Animal, Perro y Gato. extends hereda implementación, super llama al padre y @override indica redefinición.
void s38() {
  final animales = <Animal>[Perro('Toby'), Gato('Michi')];
  for (final a in animales) {
    print('${a.nombre}: ${a.sonido()}');
  }
}

// [39] Clases abstractas e interfaces
// Ver Figura, Dibujable y Circulo. Una abstract no se instancia; implements obliga a implementar todos sus miembros de instancia.
void s39() {
  final circulo = Circulo(2);
  print('${circulo.dibujar()}: ${circulo.area().toStringAsFixed(2)}');
}

// [40] Mixins
// Ver Identificable y ProductoConId. with añade el comportamiento del mixin; la clase aporta los miembros abstractos.
void s40() {
  print(ProductoConId('P01').etiqueta());
}

// [41] Enums
// Ver Estado y Prioridad. Un enum representa un conjunto cerrado. values lista las opciones y name devuelve el nombre.
void s41() {
  print(Estado.hecho.name);
  for (final p in Prioridad.values) {
    print('${p.name}: ${p.peso}');
  }
}

// [42] Cascadas, igualdad e identidad
// .. ejecuta varias operaciones sobre el mismo objeto. Las listas usan identidad para ==. Si redefinimos == en una clase también redefinimos hashCode.
void s42() {
  final a = <int>[]
    ..add(2)
    ..add(1)
    ..sort();
  final b = [...a];
  final mismoContenido =
      a.length == b.length &&
      [for (var i = 0; i < a.length; i++) a[i] == b[i]].every((igual) => igual);
  print([a, identical(a, b), a == b, mismoContenido]);
}

// [43] Extensiones
// Ver TextoDeExamen. Una extensión añade métodos que se resuelven a partir del tipo estático del receptor.
void s43() {
  print('dart'.capitalizar());
}

// [44] Records y patrones de Dart 3
// Los records agrupan valores con tipo. Los patrones permiten desestructurarlos o comprobar la forma de una lista.
void s44() {
  final (x, y) = (2, 4);
  final (:minimo, :maximo) = (minimo: x, maximo: y);
  print('$minimo a $maximo');
  final datos = [1, 2, 3, 4];
  if (datos case [final primero, ...final resto]) {
    print('$primero, $resto');
  }
}

// [45] Future, async y await
// Future<T> representa un resultado futuro. await obtiene el resultado dentro de async. Future.wait espera varias tareas.
Future<void> s45() async {
  Future<String> cargar() async {
    await Future<void>.delayed(const Duration(milliseconds: 20));
    return 'Ana';
  }

  try {
    print(await cargar());
    print(await Future.wait([cargar(), cargar()]));
  } catch (e) {
    print('Fallo: $e');
  }
}

// [46] Generadores y streams
// sync* produce Iterable. async* produce Stream. yield emite un dato y await for recibe los datos del stream.
Future<void> s46() async {
  Iterable<int> pares() sync* {
    for (var n = 0; n <= 4; n += 2) {
      yield n;
    }
  }

  Stream<int> emitir() async* {
    for (final n in pares()) {
      yield n;
    }
  }

  print(pares().toList());
  await for (final n in emitir()) {
    print('Stream: $n');
  }
}

// [47] Imports, matemáticas y aleatorios
// Los imports van arriba. dart:core se importa automáticamente. nextInt(6) produce valores de 0 a 5.
void s47() {
  final azar = math.Random(1);
  print([
    1 + azar.nextInt(6),
    math.sqrt(81),
    math.pow(2, 3),
    math.min(7, 2),
    math.max(7, 2),
  ]);
}

// [48] DateTime y Duration
// add desplaza fechas, difference calcula un intervalo, tryParse devuelve null si falla el formato.
void s48() {
  final fecha = DateTime.utc(2026, 12, 3);
  final manana = fecha.add(const Duration(days: 1));
  print([
    manana.toIso8601String(),
    manana.difference(fecha).inDays,
    fecha.isBefore(manana),
    DateTime.tryParse('2026-12-03'),
  ]);
}

// [49] Expresiones regulares
// Una cadena raw r'...' conserva las barras y los signos de dólar. ^ y $ delimitan; \d representa un dígito.
void s49() {
  final codigo = RegExp(r'^[A-Z]{2}\d{3}$');
  print([codigo.hasMatch('AB123'), codigo.hasMatch('AB12')]);
  print(
    RegExp(r'\d+').allMatches('Ana 17 y Luis 20').map((m) => m[0]).toList(),
  );
}

// [50] Ejercicio resuelto: estadísticas de notas
// Lee una cantidad positiva y notas de 0 a 10. Calcula media, mínimo, máximo y aprobados.
void s50() {
  final cantidad = leerEntero('¿Cuántas notas? ');
  if (cantidad == null || cantidad <= 0) {
    print('Indica una cantidad positiva');
    return;
  }
  final notas = <double>[];
  while (notas.length < cantidad) {
    final nota = leerDecimal('Nota ${notas.length + 1}: ');
    if (nota == null) return;
    if (nota < 0 || nota > 10) {
      print('La nota debe estar entre 0 y 10');
      continue;
    }
    notas.add(nota);
  }
  final media = notas.fold<double>(0, (s, n) => s + n) / notas.length;
  print(
    'Media ${media.toStringAsFixed(2)}, mínimo ${notas.reduce(math.min)}, máximo ${notas.reduce(math.max)}, aprobados ${notas.where((n) => n >= 5).length}',
  );
}

// [51] Ejercicio resuelto: frecuencia de palabras
// Normaliza a minúsculas, incrementa un contador por palabra y ordena por frecuencia y después por nombre.
void s51() {
  const frase = 'Dart, dart y más Dart. Hola, hola.';
  final frecuencias = <String, int>{};
  for (final m in RegExp(r'[a-záéíóúüñ0-9]+').allMatches(frase.toLowerCase())) {
    final palabra = m[0]!;
    frecuencias.update(palabra, (n) => n + 1, ifAbsent: () => 1);
  }
  final entradas = frecuencias.entries.toList()
    ..sort((a, b) {
      final orden = b.value.compareTo(a.value);
      return orden == 0 ? a.key.compareTo(b.key) : orden;
    });
  for (final e in entradas) {
    print('${e.key}: ${e.value}');
  }
}

// [52] Ejercicio resuelto: agenda con menú
// Alta, consulta, listado y borrado en un Map. El teléfono es String para preservar ceros iniciales.
void s52() {
  final agenda = <String, String>{};
  while (true) {
    print('1. Alta  2. Buscar  3. Listar  4. Borrar  0. Salir');
    final opcion = leerEntero('Opción: ');
    if (opcion == null || opcion == 0) return;
    if (opcion == 3) {
      for (final e in agenda.entries) {
        print('${e.key}: ${e.value}');
      }
      continue;
    }
    if (opcion < 1 || opcion > 4) {
      print('Opción inválida');
      continue;
    }
    stdout.write('Nombre: ');
    final nombre = stdin.readLineSync()?.trim().toLowerCase();
    if (nombre == null) return;
    if (nombre.isEmpty) continue;
    switch (opcion) {
      case 1:
        stdout.write('Teléfono: ');
        final telefono = stdin.readLineSync()?.trim();
        if (telefono == null) return;
        if (telefono.isNotEmpty) agenda[nombre] = telefono;
        break;
      case 2:
        print(agenda[nombre] ?? 'Contacto inexistente');
        break;
      case 4:
        print(
          agenda.remove(nombre) == null ? 'Contacto inexistente' : 'Borrado',
        );
        break;
    }
  }
}

// [53] Ejercicio resuelto: carrito con POO
// Ver Articulo y Carrito. Los importes se acumulan en céntimos enteros y se convierten al mostrar.
void s53() {
  final carrito = Carrito()
    ..agregar(const Articulo('Cuaderno', 245), 2)
    ..agregar(const Articulo('Boli', 150), 1);
  carrito.mostrar();
}

// [54] Ejercicio resuelto: números primos y tabla
// Comprueba divisores hasta la raíz cuadrada. Después practica un for con la tabla del siete.
void s54() {
  bool esPrimo(int n) {
    if (n < 2) return false;
    for (var d = 2; d <= n ~/ d; d++) {
      if (n % d == 0) return false;
    }
    return true;
  }

  print([
    for (var n = 1; n <= 20; n++)
      if (esPrimo(n)) n,
  ]);
  for (var i = 1; i <= 10; i++) {
    print('7 × $i = ${7 * i}');
  }
}

// [55] Ejercicio resuelto: sumar filas y columnas
// La matriz debe ser rectangular. Reinicia la suma de fila en cada vuelta y conserva el acumulador de columnas.
void s55() {
  final matriz = [
    [1, 2, 3],
    [4, 5, 6],
  ];
  if (matriz.isEmpty) return;
  final columnas = List<int>.filled(matriz.first.length, 0);
  for (final fila in matriz) {
    var total = 0;
    for (var c = 0; c < fila.length; c++) {
      total += fila[c];
      columnas[c] += fila[c];
    }
    print('Suma de fila: $total');
  }
  print('Sumas de columnas: $columnas');
}

String? obtenerTexto() => null;
List<int>? obtenerLista() => null;
int? leerEntero(String p) {
  while (true) {
    stdout.write(p);
    final s = stdin.readLineSync();
    if (s == null) return null;
    final n = int.tryParse(s.trim());
    if (n != null) return n;
    print('Introduce un entero');
  }
}

double? leerDecimal(String p) {
  while (true) {
    stdout.write(p);
    final s = stdin.readLineSync();
    if (s == null) return null;
    final n = double.tryParse(s.trim().replaceAll(',', '.'));
    if (n != null && n.isFinite) return n;
    print('Introduce un decimal');
  }
}

typedef Transformar<T> = T Function(T);

class Caja<T> {
  Caja(this.valor);
  T valor;
}

class Alumno {
  Alumno(this.nombre, this.nota);
  final String nombre;
  double nota;
  bool get aprobado => nota >= 5;
  void mostrar() => print('$nombre: $nota, aprobado: $aprobado');
}

class Punto {
  const Punto(this.x, this.y);
  const Punto.origen() : this(0, 0);
  final int x, y;
  @override
  String toString() => '($x, $y)';
}

class Rectangulo {
  Rectangulo(double x, double y) : assert(x > 0 && y > 0), area = x * y;
  factory Rectangulo.cuadrado(double x) => Rectangulo(x, x);
  final double area;
}

class Cuenta {
  double _saldo = 0;
  double get saldo => _saldo;
  set saldo(double n) {
    if (n < 0 || !n.isFinite) throw ArgumentError.value(n);
    _saldo = n;
  }

  void ingresar(double n) {
    if (n <= 0) throw ArgumentError.value(n);
    saldo = _saldo + n;
  }
}

class Conversor {
  static double metrosACentimetros(double n) => n * 100;
}

class Animal {
  Animal(this.nombre);
  final String nombre;
  String sonido() => '...';
}

class Perro extends Animal {
  Perro(super.nombre);
  @override
  String sonido() => 'guau';
}

class Gato extends Animal {
  Gato(super.nombre);
  @override
  String sonido() => 'miau';
}

abstract class Figura {
  double area();
}

abstract interface class Dibujable {
  String dibujar();
}

class Circulo extends Figura implements Dibujable {
  Circulo(this.radio);
  final double radio;
  @override
  double area() => math.pi * radio * radio;
  @override
  String dibujar() => 'Círculo de radio $radio';
}

mixin Identificable {
  String get id;
  String etiqueta() => 'ID: $id';
}

class ProductoConId with Identificable {
  ProductoConId(this.id);
  @override
  final String id;
}

enum Estado { pendiente, hecho }

enum Prioridad {
  baja(1),
  media(2),
  alta(3);

  const Prioridad(this.peso);
  final int peso;
}

extension TextoDeExamen on String {
  String capitalizar() => isEmpty ? this : this[0].toUpperCase() + substring(1);
}

class Articulo {
  const Articulo(this.nombre, this.centimos);
  final String nombre;
  final int centimos;
}

class Carrito {
  final _lineas = <(Articulo, int)>[];
  void agregar(Articulo a, int n) {
    if (n <= 0) throw ArgumentError.value(n);
    _lineas.add((a, n));
  }

  void mostrar() {
    var total = 0;
    for (final (a, n) in _lineas) {
      print('$n × ' + a.nombre);
      total += a.centimos * n;
    }
    print('Total EUR: ' + (total / 100).toStringAsFixed(2));
  }
}

// [56] Relación 1
// Ejercicio 1 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

/// Muestra un saludo y practica una suma.
void s56() {
  print('Hola mundo');

  int veces = 1;
  String nombre = 'Alexis';

  // Juntamos dos textos para saludar por el nombre.
  print('Hola, ' + nombre);

  /* Simulamos seis ejecuciones más para practicar la suma. */
  veces = veces + 6;
  print('En el ejemplo, el programa se ha ejecutado $veces veces.');
}

// [57] Relación 1
// Ejercicio 2 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

void s57() {
  int numero = 7;
  double precio = 2.5;
  String lenguaje = 'Dart';
  bool abierto = true;
  dynamic dato = 10;

  // Probamos una operación con cada tipo básico.
  print('Suma: ${numero + 3}');
  print('Precio de dos unidades: ${precio * 2} euros');
  print('Estoy aprendiendo ' + lenguaje);
  print('¿Está cerrado? ${!abierto}');
  print('Dato más uno: ${dato + 1}');
  dato = 'Ahora guardo texto';
  print(dato);

  // La lista va por posición, el mapa por clave y el conjunto evita repetidos.
  List<String> frutas = ['pera', 'manzana'];
  Map<String, int> edades = {'Alexis': 20};
  Set<int> numeros = {1, 2};
  numeros.add(2);
  print('Primera fruta: ${frutas[0]}');
  print('Edad guardada: ${edades['Alexis']}');
  print('Conjunto tras añadir el 2 otra vez: $numeros');

  // Un registro guarda varios datos juntos. $1 es el primer dato.
  var persona = ('Alexis', 20);
  print('Registro: $persona. Nombre: ${persona.$1}');

  print('Entero desde texto: ${int.parse('12')}');
  print('Decimal desde texto: ${double.parse('2.5')}');
  print('Booleano desde texto: ${bool.parse('true')}');
  // Para recuperar una lista o un mapa de un texto se puede usar JSON.
}

// [58] Relación 1
// Ejercicio 3 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

void s58() {
  const double pi = 3.141592653589793;
  int anyo = DateTime.now().year;
  bool bisiesto = anyo % 400 == 0 || (anyo % 4 == 0 && anyo % 100 != 0);

  // final permite calcular el valor al ejecutar y asignarlo una sola vez.
  // Con const fallaría porque el año actual se conoce al ejecutar el programa.
  final int diasDelAnyo;
  if (bisiesto) {
    diasDelAnyo = 366;
  } else {
    diasDelAnyo = 365;
  }

  print('Pi vale $pi.');
  print('El año $anyo tiene $diasDelAnyo días.');
}

// [59] Relación 1
// Ejercicio 4 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

void s59() {
  // String? permite guardar un texto o null, que significa que falta el dato.
  String? nombre;
  print('Nombre al empezar: $nombre');

  // ?? muestra un texto alternativo mientras falte el nombre.
  print('Nombre para mostrar: ${nombre ?? 'Desconocido'}');

  // ??= solo pone el valor si la variable sigue siendo null.
  nombre ??= 'Alexis';
  print('Nombre guardado: $nombre');
  print('Número de letras: ${nombre.length}');

  // ?. devuelve null si falta el texto, en lugar de consultar su longitud.
  Map<String, String> apodos = {'Ana': 'Ani'};
  String? apodo = apodos['Alexis'];
  print('Longitud del apodo: ${apodo?.length}');
}

// [60] Relación 1
// Ejercicio 5 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

void s60() {
  double lado1 = 5;
  double lado2 = 5;
  double lado3 = 3;

  print('Lados: $lado1, $lado2 y $lado3.');

  // Dos lados juntos siempre tienen que medir más que el tercero.
  if (lado1 <= 0 ||
      lado2 <= 0 ||
      lado3 <= 0 ||
      lado1 + lado2 <= lado3 ||
      lado1 + lado3 <= lado2 ||
      lado2 + lado3 <= lado1) {
    print('Estas medidas no forman un triángulo.');
  } else if (lado1 == lado2 && lado2 == lado3) {
    print('El triángulo es equilátero.');
  } else if (lado1 == lado2 || lado1 == lado3 || lado2 == lado3) {
    print('El triángulo es isósceles.');
  } else {
    print('El triángulo es escaleno.');
  }
}

// [61] Relación 1
// Ejercicio 6 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

void s61() {
  try {
    // parse convierte el texto a entero. Si no puede, salta al catch.
    stdout.write('Primer número entero: ');
    int primero = int.parse((stdin.readLineSync() ?? '').trim());
    stdout.write('Segundo número entero: ');
    int segundo = int.parse((stdin.readLineSync() ?? '').trim());

    stdout.write('Operador (+, -, *, /, %): ');
    String operador = (stdin.readLineSync() ?? '').trim();

    // No podemos dividir ni calcular el resto con divisor cero.
    if (segundo == 0 &&
        (operador == '/' || operador == '~/' || operador == '%')) {
      print('No se puede dividir entre cero.');
      return;
    }

    if (operador == '+') {
      print('Resultado: ${primero + segundo}');
    } else if (operador == '-') {
      print('Resultado: ${primero - segundo}');
    } else if (operador == '*') {
      print('Resultado: ${primero * segundo}');
    } else if (operador == '/' || operador == '~/') {
      print('Cociente entero: ${primero ~/ segundo}');
    } else if (operador == '%') {
      print('Resto: ${primero % segundo}');
    } else {
      print('Operador incorrecto.');
    }
  } on FormatException {
    print('Hay que introducir dos números enteros.');
  }
}

// [62] Relación 1
// Ejercicio 7 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

void s62() {
  double a = 1;
  double b = -3;
  double c = 2;

  if (a == 0) {
    print('Para que sea de segundo grado, a debe ser distinto de cero.');
    return;
  }

  // El discriminante indica si podemos sacar una raíz cuadrada real.
  double discriminante = b * b - 4 * a * c;

  if (discriminante < 0) {
    print('La ecuación no tiene raíces reales.');
  } else if (discriminante == 0) {
    double raiz = -b / (2 * a);
    print('Raíz doble: $raiz');
  } else {
    double raiz1 = (-b + sqrt(discriminante)) / (2 * a);
    double raiz2 = (-b - sqrt(discriminante)) / (2 * a);
    print('Primera raíz: $raiz1');
    print('Segunda raíz: $raiz2');
  }
}

// [63] Relación 1
// Ejercicio 8 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

void s63() {
  stdout.write('Escribe un número entero entre 1 y 10: ');

  // readLineSync devuelve String? porque la entrada puede terminar sin texto.
  String? entrada = stdin.readLineSync();
  if (entrada == null) {
    print('No se ha leído ningún número.');
    return;
  }

  try {
    // Después de comprobar el null, Dart permite usar entrada como String.
    int numero = int.parse(entrada.trim());

    if (numero < 1 || numero > 10) {
      print('El número debe estar entre 1 y 10.');
      return;
    }

    for (int i = 1; i <= 10; i++) {
      print('$numero x $i = ${numero * i}');
    }
  } on FormatException {
    print('Debes escribir un número entero.');
  }
}

// Pruebas manuales:
// 5 -> tabla del 5, termina en 5 x 10 = 50.
// 1 y 10 -> ambos se aceptan.
// 11 -> avisa de que está fuera del rango.
// hola o pulsar Intro sin escribir -> pide un número entero.

// [64] Relación 1
// Ejercicio 9 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

void s64() {
  // El primer bucle elige la tabla y el segundo escribe sus diez filas.
  for (int numero = 1; numero <= 10; numero++) {
    print('Tabla del $numero');
    for (int i = 1; i <= 10; i++) {
      print('$numero x $i = ${numero * i}');
    }
    print('');
  }
}

// [65] Relación 1
// Ejercicio 10 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

void s65() {
  int n = 10;
  int suma = 0;

  // Vamos sumando los números uno a uno.
  for (int numero = 1; numero <= n; numero++) {
    suma = suma + numero;
  }
  print('La suma del 1 al $n es $suma.');
}

// [66] Relación 1
// Ejercicio 11 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

void s66() {
  int n = 5;
  int factorial = 1;

  // El factorial de 5 se calcula multiplicando 1 x 2 x 3 x 4 x 5.
  for (int numero = 1; numero <= n; numero++) {
    factorial = factorial * numero;
  }
  print('El factorial de $n es $factorial.');
}

// [67] Relación 1
// Ejercicio 12 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

void s67() {
  int a = 48;
  int b = 18;
  print('Buscamos el MCD de $a y $b.');

  // En cada paso de Euclides usamos el divisor y el resto para seguir.
  while (b != 0) {
    int resto = a % b;
    a = b;
    b = resto;
  }
  print('El máximo común divisor es $a.');
}

// [68] Relación 1
// Ejercicio 13 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

void s68() {
  int dividendo = 37;
  int divisor = 5;
  int cociente = 0;
  int resto = dividendo;

  // Cada vez que cabe el divisor lo restamos y sumamos uno al cociente.
  while (resto >= divisor) {
    resto = resto - divisor;
    cociente = cociente + 1;
  }

  print('Al dividir $dividendo entre $divisor:');
  print('Cociente: $cociente');
  print('Resto: $resto');
  print('Comprobación: $divisor x $cociente + $resto = $dividendo');
}

// [69] Relación 1
// Ejercicio 14 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

void s69() {
  Random azar = Random();

  // nextInt(6) va del 0 al 5. Al sumar 1 obtenemos una cara del dado.
  int cara = azar.nextInt(6) + 1;
  print('Ha salido un $cara.');
}

// [70] Relación 1
// Ejercicio 15 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

void s70() {
  int tiradas = 1000;
  Random azar = Random();

  for (int ronda = 1; ronda <= 2; ronda++) {
    // Dejamos la posición 0 libre para usar el número de la cara como índice.
    List<int> veces = [0, 0, 0, 0, 0, 0, 0];

    if (ronda == 1) {
      print('Dado normal ($tiradas tiradas)');
    } else {
      print('Dado trucado ($tiradas tiradas)');
    }

    for (int i = 0; i < tiradas; i++) {
      int cara;
      if (ronda == 1) {
        cara = azar.nextInt(6) + 1;
      } else {
        // El 6 tiene tres resultados a su favor y cada otra cara solo uno.
        cara = azar.nextInt(8) + 1;
        if (cara > 6) {
          cara = 6;
        }
      }
      veces[cara] = veces[cara] + 1;
    }

    for (int cara = 1; cara <= 6; cara++) {
      double porcentaje = veces[cara] * 100 / tiradas;
      print(
        'Cara $cara: ${veces[cara]} veces (${porcentaje.toStringAsFixed(1)} %)',
      );
    }
    print('');
  }
}

// Prueba con 120 y con 10000 tiradas. Con más tiradas, los porcentajes
// del dado normal suelen acercarse más entre sí.

// [71] Relación 1
// Ejercicio 16 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

void s71() {
  List<String> dias = ['lunes', 'martes', 'miércoles', 'jueves', 'viernes'];
  print('Laborables: $dias');

  dias.add('sábado');
  dias.add('domingo');

  // forEach llama al código de dentro una vez por cada día.
  print('Semana completa:');
  dias.forEach((dia) {
    print(dia);
  });

  Map<String, int> edades = {'Ana': 19, 'Luis': 21};
  print('Edades:');
  edades.forEach((nombre, edad) {
    print('$nombre tiene $edad años.');
  });
}

// [72] Relación 1
// Ejercicio 17 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

enum Arcoiris72 { rojo, naranja, amarillo, verde, azul, anil, violeta }

void s72() {
  print('Todos los colores: ${Arcoiris72.values}');
  print('Primer color: ${Arcoiris72.values[0].name}');
  print('Búsqueda de verde: ${Arcoiris72.values.byName('verde').name}');

  // Rosa no existe en el enum. Esta búsqueda provoca un ArgumentError.
  print('Ahora buscamos rosa.');
  print(Arcoiris72.values.byName('rosa'));
}

// [73] Relación 1
// Ejercicio 18 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

enum Arcoiris73 { rojo, naranja, amarillo, verde, azul, anil, violeta }

void s73() {
  print('Todos los colores: ${Arcoiris73.values}');
  print('Primer color: ${Arcoiris73.values[0].name}');
  print('Búsqueda de verde: ${Arcoiris73.values.byName('verde').name}');

  // Si la búsqueda falla, catch muestra un mensaje y el programa sigue.
  try {
    print(Arcoiris73.values.byName('rosa'));
  } catch (error) {
    print('Rosa no está entre los colores del arcoíris.');
  } finally {
    print('La búsqueda ha terminado.');
  }
}

// [74] Relación 1
// Ejercicio 19 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

void s74() {
  // int? permite dejar la edad de Luis sin rellenar.
  Map<String, int?> edades = {'Ana': 19, 'Luis': null, 'Eva': 20};

  print('Nombres con edades:');
  edades.forEach((nombre, edad) {
    print('$nombre: ${edad ?? 'edad desconocida'}');
  });

  print('\nSolo nombres:');
  for (String nombre in edades.keys) {
    print(nombre);
  }

  print('\nSolo edades:');
  for (var edad in edades.values) {
    print(edad ?? 'Edad desconocida');
  }
}

// [75] Relación 1
// Ejercicio 20 de la Relación 1
// Fecha de creación: 07/11/2026
// Autor: Alexis Balboteo González

void s75() {
  Map<String, double> temperaturas = {
    'lunes': 20,
    'martes': 24,
    'miércoles': 24,
    'jueves': 18,
    'viernes': 22,
    'sábado': 21,
    'domingo': 23,
  };

  // Usamos el primer valor como punto de partida para ambos extremos.
  double mayor = temperaturas.values.first;
  double menor = temperaturas.values.first;
  double suma = 0;

  for (double temperatura in temperaturas.values) {
    if (temperatura > mayor) {
      mayor = temperatura;
    }
    if (temperatura < menor) {
      menor = temperatura;
    }
    suma = suma + temperatura;
  }

  // Mostramos todos los días que alcanzaron cada extremo.
  temperaturas.forEach((dia, temperatura) {
    if (temperatura == mayor) {
      print('Máxima: $dia, $mayor °C');
    }
    if (temperatura == menor) {
      print('Mínima: $dia, $menor °C');
    }
  });

  double media = suma / temperaturas.length;
  print('Media: ${media.toStringAsFixed(2)} °C');
}
