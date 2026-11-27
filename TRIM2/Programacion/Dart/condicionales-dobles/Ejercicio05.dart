// 5. Un cliente ordena cierta cantidad de brochas de cerda y rodillos; las brochas de cerda tienen un 20% de
// descuento y los rodillos un 15% de descuento. Los datos que se tienen por cada tipo de artículo son: la cantidad
// pedida y el precio unitario. Además, si se paga de contado todo tiene un descuento del 7%. Elaborar un
// programa que calcule y muestre en pantalla el costo total de la orden, tanto para el pago de contado como
// para el caso de pago de crédito. Para el caso de pago de contado el usuario ingresa 1, para pago a crédito el
// usuario ingresa 2.

import 'dart:io';

void main(List<String> args) {
  // 1. Definicion Vbles
  int cantBrochas, cantRodillos, opcion;
  double precioBrocha, precioRodillo, totalBrochas, totalRodillos, total;
  String teclado;

  // 2. Entrada
  print("Ingrese la cantidad de brochas: ");
  teclado = stdin.readLineSync() ?? "";
  cantBrochas = int.parse(teclado);
  print("Ingrese el precio unitario de la brocha: ");
  teclado = stdin.readLineSync() ?? "";
  precioBrocha = double.parse(teclado);
  print("Ingrese la cantidad de rodillos: ");
  teclado = stdin.readLineSync() ?? "";
  cantRodillos = int.parse(teclado);
  print("Ingrese el precio unitario del rodillo: ");
  teclado = stdin.readLineSync() ?? "";
  precioRodillo = double.parse(teclado);
  print("Ingrese 1 para pago de contado o 2 para pago a credito: ");
  teclado = stdin.readLineSync() ?? "";
  opcion = int.parse(teclado);

  // 3. Proceso / Salida
  totalBrochas = cantBrochas * precioBrocha * 0.80;
  totalRodillos = cantRodillos * precioRodillo * 0.85;
  total = totalBrochas + totalRodillos;

  if (opcion == 1) {
    total = total * 0.93;
    print("El total a pagar de contado es: $total");
  } else {
    print("El total a pagar a credito es: $total");
  }
}