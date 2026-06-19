import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/pago_simulado.dart';

class PagoService {
  final supabase = Supabase.instance.client;

  Future<void> guardarPago({
    required String productoNombre,
    required double precio,
    required double total,
    required String titular,
    required String tarjeta,
    required String estado,
  }) async {
    await supabase.from('pagos_simulados').insert({
      'producto_nombre': productoNombre,
      'precio': precio,
      'total': total,
      'titular': titular,
      'ultimos4': tarjeta.substring(tarjeta.length - 4),
      'estado': estado,
    });
  }

  Future<List<PagoSimulado>> obtenerPagos() async {
    final response = await supabase
        .from('pagos_simulados')
        .select()
        .order('fecha', ascending: false);

    return response.map<PagoSimulado>((pago) {
      return PagoSimulado(
        id: pago['id'],
        productoNombre: pago['producto_nombre'],
        precio: double.parse(pago['precio'].toString()),
        total: double.parse(pago['total'].toString()),
        titular: pago['titular'],
        ultimos4: pago['ultimos4'],
        estado: pago['estado'],
        fecha: DateTime.parse(pago['fecha']),
      );
    }).toList();
  }
}