import 'package:flutter/material.dart';


class SettingsTile extends StatelessWidget {
  final IconData icone;
  final String titulo;
  final VoidCallback? onTap;
  final bool? valorSwitch;
  final ValueChanged<bool>? onSwitchChanged;

  const SettingsTile({
    super.key,
    required this.icone,
    required this.titulo,
    this.onTap,
    this.valorSwitch,
    this.onSwitchChanged,
  });

  @override
  Widget build(BuildContext context) {
    final ehSwitch = valorSwitch != null;
    return InkWell(
      onTap: ehSwitch ? () => onSwitchChanged?.call(!valorSwitch!) : onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.white24, width: 1)),
        ),
        child: Row(
          children: [
            Icon(icone, color: Colors.white),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                titulo,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (ehSwitch)
              Switch(
                value: valorSwitch!,
                onChanged: onSwitchChanged,
                activeColor: Colors.white,
              )
            else
              const Icon(Icons.chevron_right, color: Colors.white70),
          ],
        ),
      ),
    );
  }
}
