import 'package:flutter/material.dart';
import '../models/calculo_model.dart';


class ResultCard extends StatelessWidget {
  final CalculoModel calculo;

  const ResultCard({super.key, required this.calculo});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 4, bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Resultado',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Text('Área total: ${calculo.areaTotal.toStringAsFixed(2)} m²'),
          Text('Demãos: ${calculo.demaos}'),
          const SizedBox(height: 8),
          Text(
            '${calculo.litrosNecessarios.toStringAsFixed(2)} L de tinta necessários',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Color(0xFF2FBFA6),
            ),
          ),
        ],
      ),
    );
  }
}
