import 'package:flutter/material.dart';
import '../widgets/app_header.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              titulo: 'Sobre',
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
                    'PaintCalc é um aplicativo desenvolvido para ajudar pintores, '
                    'marceneiros e pessoas que estão reformando a própria casa a '
                    'calcular exatamente a quantidade de tinta necessária para cada '
                    'ambiente, evitando desperdício de material e dinheiro.\n\n'
                    'Basta informar a altura e a largura da parede, o rendimento por '
                    'litro declarado na embalagem da tinta e o número de demãos '
                    'desejado para obter o resultado em segundos.\n\n'
                    'O app também conta com uma ferramenta de sugestão de paleta de '
                    'cores, que consulta uma API pública de cores para ajudar na '
                    'escolha da tinta ideal.\n\n'
                    'Desenvolvido como projeto acadêmico em Flutter.',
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
