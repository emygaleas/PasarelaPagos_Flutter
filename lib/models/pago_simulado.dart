class PagoSimulado {
  final int id;
  final String productoNombre;
  final double precio;
  final double total;
  final String titular;
  final String ultimos4;
  final String estado;
  final DateTime fecha;

  PagoSimulado ({
    required this.id,
    required this.productoNombre,
    required this.precio,
    required this.total,
    required this.titular,
    required this.ultimos4,
    required this.estado,
    required this.fecha,
  });
}