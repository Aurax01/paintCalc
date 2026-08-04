
class CalculoModel {
  final String id;
  final double altura;
  final double largura;
  final double rendimentoPorLitro; 
  final int demaos; 
  final double areaTotal;
  final double litrosNecessarios;
  final DateTime data;

  CalculoModel({
    required this.id,
    required this.altura,
    required this.largura,
    required this.rendimentoPorLitro,
    required this.demaos,
    required this.areaTotal,
    required this.litrosNecessarios,
    required this.data,
  });

  /// Cria um novo cálculo a partir dos dados informados pelo usuário.
  factory CalculoModel.calcular({
    required double altura,
    required double largura,
    required double rendimentoPorLitro,
    required int demaos,
  }) {
    final area = altura * largura;
    final litros = (area * demaos) / rendimentoPorLitro;
    return CalculoModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      altura: altura,
      largura: largura,
      rendimentoPorLitro: rendimentoPorLitro,
      demaos: demaos,
      areaTotal: area,
      litrosNecessarios: litros,
      data: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'altura': altura,
        'largura': largura,
        'rendimentoPorLitro': rendimentoPorLitro,
        'demaos': demaos,
        'areaTotal': areaTotal,
        'litrosNecessarios': litrosNecessarios,
        'data': data.toIso8601String(),
      };

  factory CalculoModel.fromJson(Map<String, dynamic> json) => CalculoModel(
        id: json['id'],
        altura: (json['altura'] as num).toDouble(),
        largura: (json['largura'] as num).toDouble(),
        rendimentoPorLitro: (json['rendimentoPorLitro'] as num).toDouble(),
        demaos: json['demaos'],
        areaTotal: (json['areaTotal'] as num).toDouble(),
        litrosNecessarios: (json['litrosNecessarios'] as num).toDouble(),
        data: DateTime.parse(json['data']),
      );
}
