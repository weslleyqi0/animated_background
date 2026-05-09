# 🚀 Animated Background (Estudo Flutter)

Um projeto prático desenvolvido em Flutter com o objetivo principal de estudar e aplicar os conceitos de **Gerenciamento de Estado com Riverpod** e **Animações Nativas (CustomPaint e AnimationController)**.

O aplicativo exibe diferentes tipos de fundos animados (bolhas, partículas, ondas e chuva de emojis) que reagem a uma interface de controle limpa e dinâmica.

## 🛠 Tecnologias e Conceitos Utilizados

- **Flutter / Dart:** Core do desenvolvimento da UI.
- **Riverpod (`flutter_riverpod`):** Escolhido para realizar o gerenciamento de estado global e reativo. 
  - Criação de um `Notifier` e `NotifierProvider` para guardar o estado (`BackgroundState`), contendo a flag de animação rodando e o tipo de fundo atual.
  - Otimização da árvore de widgets convertendo o widget base para `ConsumerWidget` e `ConsumerStatefulWidget` para escutar e reagir ao estado do Riverpod em tempo real.
- **CustomPaint e Canvas:** Para desenhar e renderizar os elementos gráficos com alta performance a cada quadro (frame).
  - Uso intensivo da biblioteca `dart:math` (`sin`, `cos`, `pi`) para gerar loops fluídos, órbitas elípticas e ondas que se conectam perfeitamente sem "pulos" visuais.
  - Manipulação profunda da API do Canvas (`save`, `scale`, `translate`, `restore`) para rotacionar e escalar objetos (Ex: emojis variando de tamanho em 3D independentemente) com apenas um pincel predefinido, gastando pouca memória.
- **AnimationController & AnimatedBuilder:** Pilares da vida da tela. Um `AnimationController` global roda eternamente alterando valores de `0.0` a `1.0`, repassando para os CustomPainters e animando a tela inteira com um único `AnimatedBuilder`.
- **Animações Implícitas / Explicit Animations:**
  - Uso de `AnimatedOpacity` para esconder ou mostrar o painel de fundo suavemente quando pausado.
  - Uso do componente `AnimatedIcon` ligado a um `AnimationController` menor (gerenciado pelo estado do Riverpod via `SingleTickerProviderStateMixin`), para fazer a transição estilosa do botão Play ↔ Pause.

## 📁 Estrutura do Projeto

O projeto segue um padrão organizado por responsabilidade das features:

- `lib/enums/`: Estruturas de dados imutáveis de opção (ex: `BackgroundType`).
- `lib/providers/`: Onde mora a regra de negócios e o controle do Riverpod (`BackgroundNotifier`).
- `lib/painters/`: Classes responsáveis exclusivas pelo cálculo matemático do pincel na tela (`BubbblePainter`, `ParticlesPainter`, `WavePainter`, `EmojiRainPainter`).
- `lib/widgets/`: Componentes visuais reusáveis (`AnimatedBackground`).
- `lib/pages/`: As telas inteiras de fluxo (`HomePage`).

## 🎮 O Que o App Faz?

1. **Multitemas:** Escolha via menu dropdown qual será a engine de física rodando no momento (bolhas subindo, chuva de emojis variados, ondas do mar ou partículas caóticas).
2. **Controle de Estado:** Use o botão gigante de Play/Pause. O Riverpod vai avisar toda a árvore que o estado mudou.
3. O `AnimationController` pausa seu ticker na mesma hora congelando o desenho. O fundo faz um belo "fade-out" para preto via `AnimatedOpacity` e o ícone de Pause gira transformando-se num Play.

## ⚙️ Como Rodar

1. Certifique-se de ter o [Flutter](https://flutter.dev/docs/get-started/install) instalado.
2. No terminal, rode `flutter pub get` para baixar a biblioteca do Riverpod.
3. Rode `flutter run` no seu emulador ou aparelho físico.
