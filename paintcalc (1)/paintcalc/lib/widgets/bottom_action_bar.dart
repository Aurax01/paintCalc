import 'package:flutter/material.dart';
import '../utils/app_colors.dart';


class BottomActionBar extends StatelessWidget {
  final VoidCallback onHistorico;
  final VoidCallback onAdicionar;
  final VoidCallback onReiniciar;

  const BottomActionBar({
    super.key,
    required this.onHistorico,
    required this.onAdicionar,
    required this.onReiniciar,
  });

  Widget _botao({
    required IconData icone,
    required VoidCallback onTap,
    double tamanho = 48,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: tamanho,
        height: tamanho,
        decoration: const BoxDecoration(
          color: AppColors.laranja,
          shape: BoxShape.circle,
        ),
        child: Icon(icone, color: Colors.white, size: tamanho * 0.45),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _botao(icone: Icons.bookmark, onTap: onHistorico),
          _botao(icone: Icons.add, onTap: onAdicionar, tamanho: 60),
          _botao(icone: Icons.refresh, onTap: onReiniciar),
        ],
      ),
    );
  }
}
