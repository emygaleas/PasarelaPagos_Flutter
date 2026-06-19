import 'package:flutter/material.dart';
import '../models/producto.dart';
import 'pago_page.dart';

class ResumenPage extends StatelessWidget {
  final Producto producto;

  const ResumenPage({
    super.key,
    required this.producto,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      appBar: AppBar(
        title: const Text(
          'Resumen de compra',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: const Color(0xFF111827),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(26),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 14,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  width: 130,
                  height: 130,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Image.network(
                    producto.imagen,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.shopping_bag,
                        size: 70,
                        color: Color(0xFF2563EB),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 22),

                Text(
                  producto.nombre,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF111827),
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  producto.descripcion,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Detalle del pago',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111827),
            ),
          ),

          const SizedBox(height: 14),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              children: [
                _filaDetalle(
                  icon: Icons.inventory_2_outlined,
                  titulo: 'Producto',
                  valor: producto.nombre,
                ),

                const Divider(height: 26),

                _filaDetalle(
                  icon: Icons.attach_money,
                  titulo: 'Precio',
                  valor: '\$${producto.precio.toStringAsFixed(2)}',
                ),

                const Divider(height: 26),

                _filaDetalle(
                  icon: Icons.receipt_long,
                  titulo: 'Total a pagar',
                  valor: '\$${producto.precio.toStringAsFixed(2)}',
                  destacado: true,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFBEB),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: const Color(0xFFF59E0B),
              ),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline,
                  color: Color(0xFFD97706),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Esta compra es una simulación. No se procesará ningún pago real.',
                    style: TextStyle(
                      color: Color(0xFF92400E),
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.arrow_forward),
              label: const Text(
                'Continuar al pago',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2563EB),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PagoPage(producto: producto),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _filaDetalle({
    required IconData icon,
    required String titulo,
    required String valor,
    bool destacado = false,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xFF2563EB),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            titulo,
            style: const TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 14,
            ),
          ),
        ),
        Text(
          valor,
          style: TextStyle(
            color: destacado
                ? const Color(0xFF2563EB)
                : const Color(0xFF111827),
            fontSize: destacado ? 18 : 15,
            fontWeight: destacado ? FontWeight.bold : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}