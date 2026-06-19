import 'dart:math';

String simularPago(){
  final aprobado = Random().nextBool();
  return aprobado ? 'APROBADO' : 'RECHAZADO';
}