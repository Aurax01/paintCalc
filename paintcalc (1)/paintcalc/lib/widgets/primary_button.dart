import 'package:flutter/material.dart';
import '../utils/app_colors.dart';


class PrimaryButton extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;
  final Color corTexto;

  const PrimaryButton({
    super.key,
    required this.texto,
    required this.onPressed,
    this.corTexto = AppColors.laranja,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: corTexto,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          elevation: 2,
        ),
        child: Text(
          texto,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }
}
