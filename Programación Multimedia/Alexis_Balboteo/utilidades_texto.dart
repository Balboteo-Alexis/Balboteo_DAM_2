// Alexis Balboteo González

bool esMatriculaValida(String matricula) {
  bool resultado = false;
  matricula = matricula.toUpperCase();
  final codigoMatricula = RegExp(r'(\d{4} [A-Z]{3})');
  resultado = codigoMatricula.hasMatch(matricula);
  return resultado;
}

Map<String, dynamic> analizarFrase(String frase) {
  List<String> palabras = frase.split(" ");
  String palabrasInvertidas = palabras.reversed.join(" ");

  bool palindromo = false;
  
  String fraseLimpia = frase.toLowerCase().replaceAll(" ", "");
  String fraseLimpiaInvertida = fraseLimpia.split("").reversed.join("");

  if (fraseLimpia == fraseLimpiaInvertida) {
    palindromo = true;
  } else {
    palindromo = false;
  }

  final resultado = <String, dynamic>{'$palabrasInvertidas': palindromo};

  return resultado;
}
