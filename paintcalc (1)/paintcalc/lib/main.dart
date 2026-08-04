import 'package:flutter/material.dart';
import 'services/storage_service.dart';
import 'utils/app_colors.dart';
import 'views/home_page.dart';

void main() {
  runApp(const PaintCalcApp());
}


class PaintCalcApp extends StatefulWidget {
  const PaintCalcApp({super.key});

  @override
  State<PaintCalcApp> createState() => _PaintCalcAppState();
}

class _PaintCalcAppState extends State<PaintCalcApp> {
  final _storageService = StorageService();
  bool _modoEscuro = false;

  @override
  void initState() {
    super.initState();
    _carregarModoEscuro();
  }

  Future<void> _carregarModoEscuro() async {
    final valor = await _storageService.carregarModoEscuro();
    setState(() => _modoEscuro = valor);
  }

  void _alternarModoEscuro(bool valor) {
    setState(() => _modoEscuro = valor);
    _storageService.salvarModoEscuro(valor);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PaintCalc',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.laranja,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.laranja,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: _modoEscuro ? ThemeMode.dark : ThemeMode.light,
      home: HomePage(
        modoEscuro: _modoEscuro,
        onModoEscuroChanged: _alternarModoEscuro,
      ),
    );
  }
}
