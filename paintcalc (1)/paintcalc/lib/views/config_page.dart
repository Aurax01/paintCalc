import 'package:flutter/material.dart';
import '../controllers/calculo_controller.dart';
import '../utils/app_colors.dart';
import '../widgets/app_header.dart';
import '../widgets/settings_tile.dart';
import 'about_page.dart';
import 'regulation_page.dart';
import 'color_page.dart';


class ConfigPage extends StatefulWidget {
  final bool modoEscuro;
  final ValueChanged<bool> onModoEscuroChanged;

  const ConfigPage({
    super.key,
    required this.modoEscuro,
    required this.onModoEscuroChanged,
  });

  @override
  State<ConfigPage> createState() => _ConfigPageState();
}

class _ConfigPageState extends State<ConfigPage> {
  final _controller = CalculoController();
  bool _notificacoes = true;
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregarPreferencias();
  }

  Future<void> _carregarPreferencias() async {
    final notificacoes = await _controller.obterNotificacoes();
    setState(() {
      _notificacoes = notificacoes;
      _carregando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.teal,
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              titulo: 'PaintCalc',
              grande: true,
              trailing: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            if (_carregando)
              const Padding(
                padding: EdgeInsets.all(24),
                child: CircularProgressIndicator(color: Colors.white),
              )
            else
              Expanded(
                child: ListView(
                  children: [
                    SettingsTile(
                      icone: Icons.notifications,
                      titulo: 'Notificações',
                      valorSwitch: _notificacoes,
                      onSwitchChanged: (valor) async {
                        setState(() => _notificacoes = valor);
                        await _controller.salvarNotificacoes(valor);
                      },
                    ),
                    SettingsTile(
                      icone: Icons.nightlight_round,
                      titulo: 'Modo Escuro',
                      valorSwitch: widget.modoEscuro,
                      onSwitchChanged: widget.onModoEscuroChanged,
                    ),
                    SettingsTile(
                      icone: Icons.palette,
                      titulo: 'Sugestão de Cores',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ColorPage()),
                      ),
                    ),
                    SettingsTile(
                      icone: Icons.check_box,
                      titulo: 'Regulamento',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RegulationPage(),
                        ),
                      ),
                    ),
                    SettingsTile(
                      icone: Icons.description,
                      titulo: 'Sobre',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const AboutPage()),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
