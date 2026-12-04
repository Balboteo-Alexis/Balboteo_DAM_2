// Alexis Balboteo González


void main(List<String> args) {
  // ejemplo generar etiquetas
  print(generarEtiqueta("vaso", null, "dardos")); // Producto: vaso,  Descuento: Sin descuento ,Categoria: dardos 
  print(generarEtiqueta("vaso", "20%", "dardos")); //Producto: vaso,  Descuento: 20% ,Categoria: dardos 
  print(generarEtiqueta("vaso", null)); // Producto: vaso,  Descuento: Sin descuento ,Categoria: General 

  //ejemplo de potenciaRecursiva
  print(potenciaRecursiva(2, 3)); // 8
  print(potenciaRecursiva(4, 1)); // 4
  print(potenciaRecursiva(5, 3)); // 125

  // funcion flecha y anónima

   List<double> precios = [6, 8, 5,44,22];

    for (int i = 0; i < precios.length; i++) {
      double precio = iva(precios[i]);
      print('Precio con IVA: ${precio}');
  }
  

  
}

// Función de generar las etiquetas
String generarEtiqueta(
  String nombre, [
  String? codigoDescuento,
  String? categoria = 'General',
]) {
  String resultado;
  if (codigoDescuento == null) {
    codigoDescuento = "Sin descuento";
  }

  resultado =
      "Producto: $nombre,  Descuento: $codigoDescuento ,Categoria: $categoria ";

  return resultado;
}
// Función potencias
int potenciaRecursiva(int base, int exponente) {

  int resultado = 0;
  if (exponente <= 0 || base <= 0) {
    print("los numeros deben ser positivos");
  } else {
    resultado = base;

    for (var i = 1; i < exponente; i++) {
      resultado *= base;
    }
  }
  return resultado;
}
// Función de flecha
double iva(double precio) => precio*1.21;