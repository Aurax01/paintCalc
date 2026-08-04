import 'package:flutter/material.dart';
import '../widgets/app_header.dart';

class RegulationPage extends StatelessWidget {
  const RegulationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              titulo: 'Regulamento',
              trailing: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            const Expanded(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Text(
                    '1. Os cálculos apresentados pelo PaintCalc são estimativas '
                    'baseadas nos valores informados pelo usuário e no rendimento '
                    'declarado pelo fabricante da tinta.\n\n'
                    '2. Recomenda-se sempre adquirir uma quantidade levemente '
                    'superior à calculada para cobrir eventuais retoques e perdas '
                    'durante a aplicação.\n\n'
                    '3. Os dados inseridos ficam salvos apenas localmente no '
                    'dispositivo do usuário.\n\n'
                    '4. A sugestão de cores utiliza uma API pública de terceiros e '
                    'pode sofrer instabilidades fora do controle do aplicativo.\n\n'
                    '5. Ao utilizar o aplicativo, o usuário concorda com estes '
                    'termos.',
                    style: TextStyle(fontSize: 15, height: 1.5),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
