# PaintCalc 🎨

Aplicativo Flutter simples e funcional para calcular a quantidade de tinta
necessária para pintar uma parede, evitando desperdício de material.

## Problema que resolve
Quem vai pintar um ambiente costuma comprar tinta "no chute", sobrando ou
faltando latas. O PaintCalc calcula exatamente quantos litros são
necessários a partir da área da parede, do rendimento declarado na lata e
do número de demãos, e ainda ajuda a escolher a cor certa.

## Como rodar
1. Tenha o Flutter SDK instalado (`flutter doctor` sem erros).
2. Descompacte o projeto e entre na pasta:
   ```bash
   cd paintcalc
   flutter pub get
   flutter run
   ```
3. Escolha um emulador/dispositivo conectado quando solicitado.

## Funcionalidades
- **Calculadora de tinta**: informa altura, largura, rendimento por litro
  (m²) e número de demãos; calcula área total e litros necessários.
- **Histórico**: salva cálculos localmente e permite consultá-los/excluí-los
  depois (botão de marcador na tela inicial).
- **Configurações**: notificações (on/off), modo escuro (on/off),
  regulamento e sobre.
- **Sugestão de cores**: consulta a API pública [TheColorAPI](https://www.thecolorapi.com)
  para identificar o nome de uma cor a partir do código hexadecimal e
  sugerir uma paleta de cores combinando com ela.

## Arquitetura (MVC)
```
lib/
├── main.dart                 # composição do app, tema e estado global (modo escuro)
├── models/                   # Model: estruturas de dados puras
│   ├── calculo_model.dart
│   └── cor_model.dart
├── services/                 # acesso a dados externos (API e armazenamento local)
│   ├── storage_service.dart      # persistência com SharedPreferences
│   └── color_api_service.dart    # consumo da API TheColorAPI
├── controllers/               # Controller: regras de negócio e orquestração
│   ├── calculo_controller.dart
│   └── cor_controller.dart
├── views/                     # View: telas do app
│   ├── home_page.dart
│   ├── config_page.dart
│   ├── history_page.dart
│   ├── about_page.dart
│   ├── regulation_page.dart
│   └── color_page.dart
├── widgets/                   # componentes de UI reutilizáveis
│   ├── app_header.dart
│   ├── custom_text_field.dart
│   ├── primary_button.dart
│   ├── bottom_action_bar.dart
│   ├── settings_tile.dart
│   └── result_card.dart
└── utils/
    └── app_colors.dart
```

As Views nunca acessam `services/` diretamente — sempre passam pelos
Controllers, que validam dados, aplicam as regras de cálculo e delegam a
persistência/API aos Services. Cada classe principal (Model, Widget e
página) está isolada em seu próprio arquivo, como pedido no projeto.

## Checklist dos requisitos da UC
- [x] Desenvolvido em Flutter
- [x] Resolve um problema real (desperdício de tinta em reformas/pinturas)
- [x] Navegação entre páginas (`Navigator.push` / `pop` entre Home, Config,
      Histórico, Sobre, Regulamento e Sugestão de Cores)
- [x] Gerenciamento de estado com `setState` (em todas as telas com estado:
      Home, Config, Histórico, Sugestão de Cores, e no app raiz para o
      modo escuro)
- [x] Arquitetura MVC (models / views / controllers, com services de apoio)
- [x] Widgets e páginas principais em arquivos separados
- [x] Persistência de dados local com `shared_preferences` (histórico de
      cálculos e preferências do usuário)
- [x] Consumo de API relacionada ao problema (TheColorAPI, para sugestão
      de cores de tinta)
- [ ] Desenvolvido em grupo de 2–3 pessoas — depende da divisão do grupo

## Possíveis evoluções
- Migrar o histórico para Cloud Firestore para sincronizar entre dispositivos.
- Adicionar cálculo de custo estimado por litro/lata.
- Compartilhar o resultado do cálculo (PDF ou texto) com o cliente/pintor.
