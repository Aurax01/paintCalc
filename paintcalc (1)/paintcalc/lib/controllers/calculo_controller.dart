import '../models/calculo_model.dart';
import '../services/storage_service.dart';


class CalculoController {
  final StorageService _storageService = StorageService();

  String? validar({
    required String altura,
    required String largura,
    required String rendimento,
    required String demaos,
  }) {
    final a = double.tryParse(altura.replaceAll(',', '.'));
    final l = double.tryParse(largura.replaceAll(',', '.'));
    final r = double.tryParse(rendimento.replaceAll(',', '.'));
    final d = int.tryParse(demaos);

    if (a == null || a <= 0) return 'Informe uma altura válida.';
    if (l == null || l <= 0) return 'Informe uma largura válida.';
    if (r == null || r <= 0) return 'Informe o rendimento por litro (m²).';
    if (d == null || d <= 0) return 'Informe a quantidade de demãos.';
    return null;
  }

  CalculoModel calcular({
    required String altura,
    required String largura,
    required String rendimento,
    required String demaos,
  }) {
    return CalculoModel.calcular(
      altura: double.parse(altura.replaceAll(',', '.')),
      largura: double.parse(largura.replaceAll(',', '.')),
      rendimentoPorLitro: double.parse(rendimento.replaceAll(',', '.')),
      demaos: int.parse(demaos),
    );
  }

  Future<void> salvar(CalculoModel calculo) =>
      _storageService.salvarCalculo(calculo);

  Future<List<CalculoModel>> obterHistorico() =>
      _storageService.carregarHistorico();

  Future<void> remover(String id) => _storageService.removerCalculo(id);

  Future<void> limparHistorico() => _storageService.limparHistorico();

  Future<bool> obterNotificacoes() => _storageService.carregarNotificacoes();

  Future<void> salvarNotificacoes(bool valor) =>
      _storageService.salvarNotificacoes(valor);
}
