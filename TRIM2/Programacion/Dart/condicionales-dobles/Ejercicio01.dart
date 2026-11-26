// 1. Desarrollar un algoritmo que lea dos números y los imprima en forma ascendente.

import 'dart:io';

void main(List<String> args) {
  // 1. Definicion Vbles
  double num1, num2;
  String teclado;

  // 2. Entrada
  print("Ingrese el valor del numero 1: ");
  teclado = stdin.readLineSync() ?? "";
  num1 = double.parse(teclado);
  print("Ingrese el valor del numero 2: ");
  teclado = stdin.readLineSync() ?? "";
  num2 = double.parse(teclado);

  // 3. Proceso / Salida
  if (num1 > num2){
    print("$num2, $num1");
  }else{
    print("$num1, $num2");
  }
}