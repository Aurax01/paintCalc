import 'package:flutter/material.dart';
import '../controllers/calculo_controller.dart';
import '../models/calculo_model.dart';
import '../utils/app_colors.dart';
import '../widgets/app_header.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/bottom_action_bar.dart';
import '../widgets/result_card.dart';
import 'config_page.dart';
import 'history_page.dart';


class HomePage extends StatefulWidget {
  final bool modoEscuro;
  final ValueChanged<bool> onModoEscuroChanged;

  const HomePage({
    super.key,
    required this.modoEscuro,
    required this.onModoEscuroChanged,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = CalculoController();

  final _alturaCtrl = TextEditingController();
  final _larguraCtrl = TextEditingController();
  final _rendimentoCtrl = TextEditingController(text: '6');
  final _demaosCtrl = TextEditingController(text: '2');

  CalculoModel? _resultado;
  String? _erro;

  void _calcular() {
    final erro = _controller.validar(
      altura: _alturaCtrl.text,
      largura: _larguraCtrl.text,
      rendimento: _rendimentoCtrl.text,
      demaos: _demaosCtrl.text,
    );

    
    setState(() {
      _erro = erro;
      _resultado = erro == null
          ? _controller.calcular(
              altura: _alturaCtrl.text,
              largura: _larguraCtrl.text,
              rendimento: _rendimentoCtrl.text,
              demaos: _demaosCtrl.text,
            )
          : null;
    });
  }

  Future<void> _salvarCalculo() async {
    if (_resultado == null) {
      _calcular();
    }
    if (_resultado != null) {
      await _controller.salvar(_resultado!);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cálculo salvo no histórico!')),
      );
    }
  }

  void _reiniciar() {
    setState(() {
      _alturaCtrl.clear();
      _larguraCtrl.clear();
      _rendimentoCtrl.text = '6';
      _demaosCtrl.text = '2';
      _resultado = null;
      _erro = null;
    });
  }

  void _abrirConfig() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ConfigPage(
          modoEscuro: widget.modoEscuro,
          onModoEscuroChanged: widget.onModoEscuroChanged,
        ),
      ),
    );
  }

  void _abrirHistorico() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const HistoryPage()),
    );
  }

  @override
  void dispose() {
    _alturaCtrl.dispose();
    _larguraCtrl.dispose();
    _rendimentoCtrl.dispose();
    _demaosCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              titulo: 'PaintCalc',
              subtitulo: 'Deixe de desperdiçar tinta\nCalcule em segundos!',
              trailing: IconButton(
                icon: const Icon(Icons.settings, color: Colors.white),
                onPressed: _abrirConfig,
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.teal,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          CustomTextField(
                            label: 'Altura (m)',
                            controller: _alturaCtrl,
                            hint: 'Ex: 2.80',
                          ),
                          CustomTextField(
                            label: 'Largura (m)',
                            controller: _larguraCtrl,
                            hint: 'Ex: 4.00',
                          ),
                          CustomTextField(
                            label: 'Rendimento por L (m²)',
                            controller: _rendimentoCtrl,
                            hint: 'Ex: 6',
                          ),
                          CustomTextField(
                            label: 'Demãos',
                            controller: _demaosCtrl,
                            hint: 'Ex: 2',
                            tipoTeclado: TextInputType.number,
                          ),
                          if (_erro != null)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Text(
                                _erro!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          PrimaryButton(
                            texto: 'Calcular',
                            onPressed: _calcular,
                            corTexto: AppColors.tealEscuro,
                          ),
                        ],
                      ),
                    ),
                    if (_resultado != null) ResultCard(calculo: _resultado!),
                  ],
                ),
              ),
            ),
            BottomActionBar(
              onHistorico: _abrirHistorico,
              onAdicionar: _salvarCalculo,
              onReiniciar: _reiniciar,
            ),
          ],
        ),
      ),
    );
  }
}
