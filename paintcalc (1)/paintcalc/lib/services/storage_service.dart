import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/calculo_model.dart';

/// Camada de persistência local (Shared Preferences).
/// Guarda o histórico de cálculos e as preferências do usuário.
class StorageService {
  static const _chaveHistorico = 'paintcalc_historico';
  static const _chaveNotificacoes = 'paintcalc_notificacoes';
  static const _chaveModoEscuro = 'paintcalc_modo_escuro';

  Future<List<CalculoModel>> carregarHistorico() async {
    final prefs = await SharedPreferences.getInstance();
    final lista = prefs.getStringList(_chaveHistorico) ?? [];
    return lista
        .map((item) => CalculoModel.fromJson(jsonDecode(item)))
        .toList()
        .reversed
        .toList();
  }

  Future<void> salvarCalculo(CalculoModel calculo) async {
    final prefs = await SharedPreferences.getInstance();
    final lista = prefs.getStringList(_chaveHistorico) ?? [];
    lista.add(jsonEncode(calculo.toJson()));
    await prefs.setStringList(_chaveHistorico, lista);
  }

  Future<void> removerCalculo(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final lista = prefs.getStringList(_chaveHistorico) ?? [];
    lista.removeWhere((item) => jsonDecode(item)['id'] == id);
    await prefs.setStringList(_chaveHistorico, lista);
  }

  Future<void> limparHistorico() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_chaveHistorico);
  }

  Future<bool> carregarNotificacoes() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_chaveNotificacoes) ?? true;
  }

  Future<void> salvarNotificacoes(bool valor) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_chaveNotificacoes, valor);
  }

  Future<bool> carregarModoEscuro() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_chaveModoEscuro) ?? false;
  }

  Future<void> salvarModoEscuro(bool valor) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_chaveModoEscuro, valor);
  }
}
