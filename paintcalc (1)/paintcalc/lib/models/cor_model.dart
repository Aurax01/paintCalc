
class CorModel {
  final String hex;
  final String nome;
  final List<String> paleta;

  CorModel({required this.hex, required this.nome, required this.paleta});

  factory CorModel.fromApi(
    Map<String, dynamic> infoJson,
    List<dynamic> schemeColors,
  ) {
    final paleta = schemeColors
        .map<String>((c) => '#${c['hex']['clean']}')
        .toList();
    return CorModel(
      hex: '#${infoJson['hex']['clean']}',
      nome: infoJson['name']['value'],
      paleta: paleta,
    );
  }
}
