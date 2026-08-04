import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cor_model.dart';

class ColorApiException implements Exception {
  final String mensagem;
  ColorApiException(this.mensagem);
  @override
  String toString() => mensagem;
}


class ColorApiService {
  static const _baseUrl = 'https://www.thecolorapi.com';

  Future<CorModel> buscarCor(String hex) async {
    final hexLimpo = hex.replaceAll('#', '').trim();
    if (hexLimpo.length != 6) {
      throw ColorApiException(
        'Informe um código hexadecimal válido, ex: F5A44A',
      );
    }

    final infoUri = Uri.parse('$_baseUrl/id?hex=$hexLimpo');
    final schemeUri = Uri.parse(
      '$_baseUrl/scheme?hex=$hexLimpo&mode=analogic&count=5',
    );

    final respostas = await Future.wait([
      http.get(infoUri),
      http.get(schemeUri),
    ]);

    if (respostas[0].statusCode != 200 || respostas[1].statusCode != 200) {
      throw ColorApiException('Não foi possível consultar a cor no momento.');
    }

    final infoJson = jsonDecode(respostas[0].body);
    final schemeJson = jsonDecode(respostas[1].body);

    return CorModel.fromApi(infoJson, schemeJson['colors']);
  }
}
