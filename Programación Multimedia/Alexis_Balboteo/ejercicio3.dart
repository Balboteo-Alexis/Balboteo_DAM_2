// Alexis Balboteo González
import 'utilidades_texto.dart';


void main(List<String> args) {
  

  //  esMatriculaValida(String matricula) ejemplos validos y no validos
  print(esMatriculaValida('1234 EIO'));       // true
  print(esMatriculaValida('123 AA'));         // False
  print(esMatriculaValida('1234 KER'));       // true
  print(esMatriculaValida('134 BR'));         // False


  // analizarFrase(String frase)
  print(analizarFrase("COOOC"));                //TRUE
  print(analizarFrase("aaaaaaaaa"));            //TRUE
  print(analizarFrase("Esta frase da false"));  //FALSE
  print(analizarFrase("Esto es otro False"));   //FALSE

}