import 'package:flutter/material.dart';
import '../controllers/calculo_controller.dart';
import '../models/calculo_model.dart';
import '../utils/app_colors.dart';
import '../widgets/app_header.dart';


class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final _controller = CalculoController();
  List<CalculoModel> _historico = [];
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    final lista = await _controller.obterHistorico();
    setState(() {
      _historico = lista;
      _carregando = false;
    });
  }

  Future<void> _remover(String id) async {
    await _controller.remover(id);
    _carregar();
  }

  String _formatarData(DateTime data) {
    final dia = data.day.toString().padLeft(2, '0');
    final mes = data.month.toString().padLeft(2, '0');
    return '$dia/$mes/${data.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              titulo: 'Histórico',
              trailing: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            Expanded(
              child: _carregando
                  ? const Center(child: CircularProgressIndicator())
                  : _historico.isEmpty
                      ? const Center(
                          child: Text('Nenhum cálculo salvo ainda.'),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: _historico.length,
                          itemBuilder: (context, index) {
                            final item = _historico[index];
                            return Card(
                              color: AppColors.teal,
                              margin: const EdgeInsets.only(bottom: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ListTile(
                                title: Text(
                                  '${item.litrosNecessarios.toStringAsFixed(2)} L de tinta',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  'Área: ${item.areaTotal.toStringAsFixed(2)} m² • '
                                  '${item.demaos} demão(s)\n${_formatarData(item.data)}',
                                  style: const TextStyle(color: Colors.white70),
                                ),
                                trailing: IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.white),
                                  onPressed: () => _remover(item.id),
                                ),
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
