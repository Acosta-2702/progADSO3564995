// 4. Una empresa de bienes raíces ofrece casas de interés social, bajo las siguientes condiciones: Si los ingresos del
// comprador son mayores o iguales a $800000 la cuota inicial será del 15% del costo de la casa y el resto se
// distribuirá en pagos mensuales, a pagar en diez años. Si los ingresos del comprador son inferiores a de $800000
// la cuota inicial será del 30% del costo de la casa y el resto se distribuirá en pagos mensuales a pagar en 7 años.
// La empresa quiere saber cuanto debe pagar un comprador por concepto de cuota inicial y cuanto por cada
// pago mensual ingresando el valor de la casa.

import 'dart:io';

void main(List<String> args) {
  // 1. Definicion Vbles
  double valorCasa, ingresos, cuotaInicial, pagoMensual;
  String teclado;

  // 2. Entrada
  print("Ingrese el valor de la casa: ");
  teclado = stdin.readLineSync() ?? "";
  valorCasa = double.parse(teclado);
  print("Ingrese los ingresos del comprador: ");
  teclado = stdin.readLineSync() ?? "";
  ingresos = double.parse(teclado);

  // 3. Proceso
  if (ingresos >= 800000) {
    cuotaInicial = valorCasa * 0.15;
    pagoMensual = (valorCasa - cuotaInicial) / (10 * 12);
  } else {
    cuotaInicial = valorCasa * 0.30;
    pagoMensual = (valorCasa - cuotaInicial) / (7 * 12);
  }

  // 4. Salida
  print("La cuota inicial es: $cuotaInicial y el pago mensual es: $pagoMensual");
}