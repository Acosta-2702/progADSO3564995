// 6. El gobierno colombiano desea reforestar un bosque que mide determinado número de hectáreas. Si la
// superficie del terreno excede a 1 millón de metros cuadrados, entonces decidirá sembrar de la sig. manera:
// Si la superficie del terreno es menor o igual a un millón de metros cuadrados, entonces decidirá sembrar de la
// sig. manera:
// El gobierno desea saber el numero de pinos, robles y cedros que tendrá que sembrar en el bosque, si se sabe
// que en 10 metros cuadrados caben 8 pinos, en 15 metros cuadrados caben 15 robles y en 18 metros cuadrados
// caben 10 cedros. También se sabe que una hectárea equivale a 10 mil metros cuadrados.

import 'dart:io';

void main(List<String> args) {
  // 1. Definicion Vbles
  double hectareas, area, porcPino, porcRoble, porcCedro;
  double pinos, robles, cedros;
  String teclado;

  // 2. Entrada
  print("Ingrese las hectareas del bosque: ");
  teclado = stdin.readLineSync() ?? "";
  hectareas = double.parse(teclado);

  // 3. Proceso
  area = hectareas * 10000;

  if (area > 1000000) {
    porcPino = 0.70;
    porcRoble = 0.20;
    porcCedro = 0.10;
  } else {
    porcPino = 0.50;
    porcRoble = 0.30;
    porcCedro = 0.20;
  }

  pinos = area * porcPino / 10 * 8;
  robles = area * porcRoble / 15 * 15;
  cedros = area * porcCedro / 18 * 10;

  // 4. Salida
  print("Debe sembrar $pinos pinos, $robles robles y $cedros cedros");
}