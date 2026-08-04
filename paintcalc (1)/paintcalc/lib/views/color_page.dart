import 'package:flutter/material.dart';
import '../controllers/cor_controller.dart';
import '../models/cor_model.dart';
import '../services/color_api_service.dart';
import '../utils/app_colors.dart';
import '../widgets/app_header.dart';
import '../widgets/primary_button.dart';


class ColorPage extends StatefulWidget {
  const ColorPage({super.key});

  @override
  State<ColorPage> createState() => _ColorPageState();
}

class _ColorPageState extends State<ColorPage> {
  final _controller = CorController();
  final _hexCtrl = TextEditingController(text: 'F5A44A');

  CorModel? _cor;
  bool _carregando = false;
  String? _erro;

  Future<void> _buscar() async {
    setState(() {
      _carregando = true;
      _erro = null;
    });
    try {
      final cor = await _controller.buscarCor(_hexCtrl.text);
      setState(() => _cor = cor);
    } on ColorApiException catch (e) {
      setState(() => _erro = e.toString());
    } catch (_) {
      setState(
        () => _erro = 'Erro ao consultar a API de cores. Verifique sua conexão.',
      );
    } finally {
      setState(() => _carregando = false);
    }
  }

  Color _corDeHex(String hex) {
    final limpo = hex.replaceAll('#', '');
    return Color(int.parse('FF$limpo', radix: 16));
  }

  @override
  void dispose() {
    _hexCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              titulo: 'Sugestão de Cores',
              subtitulo: 'Consulte uma cor pelo código hex e veja combinações',
              trailing: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const Text(
                          '#',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Expanded(
                          child: TextField(
                            controller: _hexCtrl,
                            textCapitalization: TextCapitalization.characters,
                            maxLength: 6,
                            decoration: const InputDecoration(
                              hintText: 'Ex: F5A44A',
                              counterText: '',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    PrimaryButton(
                      texto: _carregando ? 'Buscando...' : 'Buscar cor',
                      onPressed: _carregando ? () {} : _buscar,
                      corTexto: AppColors.laranjaEscuro,
                    ),
                    const SizedBox(height: 20),
                    if (_erro != null)
                      Text(_erro!, style: const TextStyle(color: Colors.red)),
                    if (_cor != null) ...[
                      Container(
                        height: 90,
                        decoration: BoxDecoration(
                          color: _corDeHex(_cor!.hex),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _cor!.nome,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        _cor!.hex,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Combinações sugeridas',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: _cor!.paleta
                            .map(
                              (hex) => Expanded(
                                child: Container(
                                  margin: const EdgeInsets.symmetric(horizontal: 3),
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: _corDeHex(hex),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
