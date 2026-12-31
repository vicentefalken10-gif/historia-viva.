import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';

void main() => runApp(const HistoriaVivaApp());

const ink = Color(0xFF11131D);
const panel = Color(0xFF1B1E2B);
const purple = Color(0xFF9B83FF);
const coral = Color(0xFFFF806B);
const gold = Color(0xFFFFCC70);
const muted = Color(0xFFB9B8C7);
const mint = Color(0xFF83D8B0);

class HistoriaVivaApp extends StatelessWidget {
  const HistoriaVivaApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'História Viva',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: ink,
          colorScheme: ColorScheme.fromSeed(seedColor: purple, brightness: Brightness.dark),
          fontFamily: 'Roboto',
        ),
        home: const MainShell(),
      );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int tab = 0;
  final pages = const [HomeFeed(), PeriodsPage(), ExplorePage(), ProfilePage()];
  @override
  Widget build(BuildContext context) => Scaffold(
        body: IndexedStack(index: tab, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (v) => setState(() => tab = v),
          backgroundColor: const Color(0xFF191B27),
          indicatorColor: const Color(0xFF39304F),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Início'),
            NavigationDestination(icon: Icon(Icons.hourglass_bottom_rounded), label: 'Períodos'),
            NavigationDestination(icon: Icon(Icons.explore_rounded), label: 'Explorar'),
            NavigationDestination(icon: Icon(Icons.person_rounded), label: 'Perfil'),
          ],
        ),
      );
}

class HomeFeed extends StatefulWidget {
  const HomeFeed({super.key});

  @override
  State<HomeFeed> createState() => _HomeFeedState();
}

class _HomeFeedState extends State<HomeFeed> {
  final Set<int> liked = {};
  final Set<int> saved = {};

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(0, 24, 0, 100),
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'HISTÓRIA VIVA',
                style: TextStyle(
                  color: purple,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'O passado está mais vivo do que você imagina.',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 24),
            ],
          ),
        ),
        ...feedItems.asMap().entries.map((entry) {
          final index = entry.key;

          return FeedCard(
            item: entry.value,
            index: index,
            isLiked: liked.contains(index),
            isSaved: saved.contains(index),
            onLike: () {
              setState(() {
                if (!liked.add(index)) liked.remove(index);
              });
            },
            onSave: () {
              setState(() {
                if (!saved.add(index)) saved.remove(index);
              });
            },
          );
        }),
      ],
    );
  }
}

class Egypt3DScene extends StatefulWidget {
  const Egypt3DScene({super.key});

  @override
  State<Egypt3DScene> createState() => _Egypt3DSceneState();
}

class _Egypt3DSceneState extends State<Egypt3DScene> {
  final Flutter3DController controller = Flutter3DController();
  bool loaded = false;
  bool playing = true;

  static const modelUrl =
      'https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/CesiumMan/glTF-Binary/CesiumMan.glb';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF17131B),
      appBar: AppBar(
        backgroundColor: const Color(0xFF17131B),
        foregroundColor: Colors.white,
        title: const Text('EGITO ANTIGO'),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 5,
            child: Stack(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFF392B35),
                        Color(0xFFCE8750),
                        Color(0xFFEDB66D),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  height: 180,
                  child: CustomPaint(
                    painter: _EgyptPyramidPainter(),
                  ),
                ),
                Flutter3DViewer(
                  controller: controller,
                  src: modelUrl,
                  activeGestureInterceptor: true,
                  enableTouch: true,
                  progressBarColor: const Color(0xFFFFCC70),
                  onLoad: (address) {
                    setState(() => loaded = true);
                    controller.playAnimation();
                  },
                  onError: (error) {
                    debugPrint('Erro 3D: $error');
                  },
                ),
                if (!loaded)
                  const Positioned(
                    bottom: 16,
                    left: 0,
                    right: 0,
                    child: Text(
                      'CARREGANDO PERSONAGEM 3D...',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: const Color(0xFF211C27),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'UMA OBRA GIGANTESCA',
                  style: TextStyle(
                    color: Color(0xFFFFCC70),
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Como os antigos egípcios construíram as pirâmides?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    IconButton(
                      onPressed: () {
                        controller.playAnimation();
                        setState(() => playing = true);
                      },
                      icon: const Icon(
                        Icons.play_arrow,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        controller.pauseAnimation();
                        setState(() => playing = false);
                      },
                      icon: const Icon(
                        Icons.pause,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        controller.resetCameraOrbit();
                      },
                      icon: const Icon(
                        Icons.refresh,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        controller.startRotation(rotationSpeed: 20);
                      },
                      icon: const Icon(
                        Icons.threed_rotation,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Arraste o personagem para observar de diferentes ângulos.',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EgyptPyramidPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final sand = Paint()..color = const Color(0xFFD9A35D);
    final shadow = Paint()..color = const Color(0xFF9D603F);

    final first = Path()
      ..moveTo(size.width * 0.05, size.height)
      ..lineTo(size.width * 0.35, size.height * 0.12)
      ..lineTo(size.width * 0.65, size.height)
      ..close();

    final second = Path()
      ..moveTo(size.width * 0.48, size.height)
      ..lineTo(size.width * 0.75, size.height * 0.30)
      ..lineTo(size.width, size.height)
      ..close();

    canvas.drawPath(first, sand);
    canvas.drawPath(second, shadow);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class FeedItem {
  final String tag, title, subtitle, period, fact, question;
  final List<Color> colors;
  final IconData symbol;
  final List<String> options;
  final int correct;
  const FeedItem({required this.tag, required this.title, required this.subtitle, required this.period, required this.fact, required this.question, required this.colors, required this.symbol, required this.options, required this.correct});
}

const feedItems = <FeedItem>[
  FeedItem(
    tag: 'EGITO ANTIGO', title: 'Quem realmente construiu as pirâmides?',
    subtitle: 'A arqueologia encontrou vestígios que ajudam a desmontar uma explicação simplista.',
    period: 'ANTIGUIDADE · ÁFRICA', colors: [Color(0xFFB86D38), Color(0xFF482E38)], symbol: Icons.account_balance_rounded,
    fact: 'Em Gizé, arqueólogos identificaram áreas de habitação, alimentação e sepultamento associadas a trabalhadores envolvidos nas construções. Esses vestígios apontam para uma organização complexa do trabalho. Isso não significa que a sociedade egípcia fosse livre de escravidão ou coerção: é preciso evitar explicações únicas para diferentes formas de trabalho ao longo de sua história.',
    question: 'Que tipo de evidência ajuda a investigar a vida dos trabalhadores de Gizé?',
    options: ['Vilas, alojamentos e restos alimentares', 'Relatos escritos muitos séculos depois', 'Apenas lendas populares'], correct: 0,
  ),
  FeedItem(
    tag: 'GRÉCIA ANTIGA', title: 'A democracia nasceu para todos?',
    subtitle: 'A experiência de Atenas ampliou a participação política, mas tinha fronteiras bem definidas.',
    period: 'ANTIGUIDADE · MEDITERRÂNEO', colors: [Color(0xFF477F9E), Color(0xFF252C54)], symbol: Icons.account_balance,
    fact: 'A democracia ateniense permitia a participação direta dos homens adultos reconhecidos como cidadãos. Mulheres, pessoas escravizadas e estrangeiros residentes estavam excluídos da cidadania política. A experiência é importante para a história política, mas não corresponde à noção contemporânea de sufrágio universal.',
    question: 'Quem participava diretamente das decisões políticas em Atenas?',
    options: ['Todos os habitantes', 'Homens adultos cidadãos', 'Somente os grandes comerciantes'], correct: 1,
  ),
  FeedItem(
    tag: 'ROMA ANTIGA', title: 'As estradas também eram instrumentos de poder',
    subtitle: 'Conectar territórios era uma forma de governar e controlar um império.',
    period: 'ANTIGUIDADE · EUROPA', colors: [Color(0xFF9C4D50), Color(0xFF30243F)], symbol: Icons.route_rounded,
    fact: 'As vias romanas facilitaram o deslocamento de tropas, agentes administrativos, mercadorias e viajantes. A infraestrutura ajudava a integrar territórios, mas também servia à expansão militar e à presença do poder romano nas províncias.',
    question: 'Qual relação histórica pode ser estabelecida entre estradas e poder imperial?',
    options: ['As estradas impediam a circulação', 'A infraestrutura apoiava integração e controle', 'As vias tinham apenas função religiosa'], correct: 1,
  ),
  FeedItem(
    tag: 'IDADE MÉDIA', title: 'A Idade Média foi realmente uma época sem cidades?',
    subtitle: 'Cidades, comércio e diferentes formas de vida urbana continuaram a se transformar.',
    period: 'IDADE MÉDIA · EUROPA', colors: [Color(0xFF6876A8), Color(0xFF292D48)], symbol: Icons.castle_rounded,
    fact: 'A vida urbana não desapareceu por completo após o fim do Império Romano do Ocidente. Em diferentes regiões, cidades mantiveram funções religiosas, políticas e comerciais. A partir de aproximadamente os séculos XI e XII, muitas áreas da Europa ocidental passaram por expansão urbana e comercial.',
    question: 'Qual afirmação descreve melhor a vida urbana medieval?',
    options: ['As cidades desapareceram totalmente', 'As cidades permaneceram e se transformaram', 'Só existiam cidades na Ásia'], correct: 1,
  ),
  FeedItem(
    tag: 'HISTÓRIA DO BRASIL', title: 'O passado do Brasil começa antes de 1500',
    subtitle: 'Milhares de anos de histórias indígenas antecedem a chegada dos portugueses.',
    period: 'AMÉRICAS · BRASIL', colors: [Color(0xFF3E8C70), Color(0xFF203B43)], symbol: Icons.forest_rounded,
    fact: 'Antes da invasão e colonização portuguesa, o território que hoje chamamos Brasil era habitado por numerosos povos, com línguas, formas de organização, conhecimentos e modos de vida diversos. A história do território não começa com a chegada dos europeus.',
    question: 'O que a diversidade indígena evidencia?',
    options: ['A existência de uma única cultura', 'A presença de diferentes sociedades e histórias', 'A ausência de organização social'], correct: 1,
  ),
  FeedItem(
    tag: 'ÁFRICA MEDIEVAL',
    title: 'Mansa Musa: o homem que impressionou o mundo?',
    subtitle: 'O governante do Mali transformou a riqueza de seu império em poder político e cultural.',
    period: 'IDADE MÉDIA · ÁFRICA',
    colors: [Color(0xFFB58A42), Color(0xFF49302E)],
    symbol: Icons.workspace_premium_rounded,
    fact: 'Mansa Musa governou o Império do Mali no século XIV. Seu poder estava ligado, entre outros fatores, ao controle de importantes áreas produtoras de ouro e às rotas comerciais transaarianas. Sua peregrinação a Meca, em 1324, tornou-se conhecida em relatos históricos e ajudou a projetar a imagem do Mali em outras regiões. O império também foi importante para o desenvolvimento de centros de estudo e comércio, como Tombuctu.',
    question: 'Qual fator contribuiu para a riqueza e a influência do Império do Mali?',
    options: [
      'O controle de rotas comerciais e áreas produtoras de ouro',
      'A exploração de minas de prata na América',
      'O domínio das rotas marítimas do Atlântico'
    ],
    correct: 0,
  ),
  FeedItem(
    tag: 'CONEXÕES GLOBAIS',
    title: 'A Rota da Seda era apenas uma estrada?',
    subtitle: 'Uma rede de caminhos conectava sociedades muito diferentes.',
    period: 'ANTIGUIDADE E IDADE MÉDIA · ÁSIA',
    colors: [Color(0xFF527C9B), Color(0xFF292B50)],
    symbol: Icons.route_rounded,
    fact: 'A expressão Rota da Seda designa uma rede de caminhos terrestres e marítimos que conectava regiões da Ásia, África e Europa. Por essas rotas circulavam seda, especiarias, metais, técnicas, religiões e conhecimentos. Não existia uma única estrada contínua nem um sistema controlado por um só Estado. Diferentes povos e comerciantes participaram dessas conexões ao longo dos séculos.',
    question: 'O que circulava pelas redes comerciais da Rota da Seda?',
    options: [
      'Somente tecidos e objetos de luxo',
      'Mercadorias, ideias, técnicas e religiões',
      'Apenas exércitos e autoridades imperiais'
    ],
    correct: 1,
  ),
  FeedItem(
    tag: 'REVOLUÇÕES ATLÂNTICAS',
    title: 'A revolução que derrotou a escravidão colonial',
    subtitle: 'No Haiti, pessoas escravizadas protagonizaram uma revolução que mudou a história.',
    period: 'IDADE CONTEMPORÂNEA · CARIBE',
    colors: [Color(0xFF9B535B), Color(0xFF38253F)],
    symbol: Icons.public_rounded,
    fact: 'A Revolução Haitiana começou em 1791, na colônia francesa de Saint-Domingue. Foi conduzida principalmente por pessoas escravizadas e contou com diferentes grupos sociais e políticos. Após uma longa guerra, o Haiti declarou sua independência em 1804. Foi a primeira república negra independente e a primeira nação formada a partir de uma revolução vitoriosa de pessoas escravizadas contra a ordem colonial escravista.',
    question: 'Qual foi um dos resultados centrais da Revolução Haitiana?',
    options: [
      'A manutenção do domínio colonial francês',
      'A independência e o fim da escravidão na nova nação',
      'A restauração da monarquia espanhola'
    ],
    correct: 1,
  ),
  FeedItem(
    tag: 'AMÉRICA PRÉ-COLOMBIANA',
    title: 'Como os incas administravam um império tão extenso?',
    subtitle: 'Estradas, depósitos e trabalho coletivo ajudavam a conectar os Andes.',
    period: 'AMÉRICA · ANDES',
    colors: [Color(0xFF64866D), Color(0xFF283E3C)],
    symbol: Icons.landscape_rounded,
    fact: 'O Império Inca, conhecido como Tawantinsuyu, organizou uma extensa rede de estradas pelos Andes. Centros administrativos, depósitos de alimentos e sistemas de comunicação ajudavam a integrar diferentes regiões. Os incas utilizavam os quipus, conjuntos de cordões com nós, para registrar informações numéricas e administrativas. A organização do trabalho coletivo também era fundamental para o funcionamento do Estado.',
    question: 'Qual recurso era utilizado pelos incas para registrar informações?',
    options: [
      'Os quipus, feitos de cordões e nós',
      'O alfabeto latino',
      'As moedas de papel'
    ],
    correct: 0,
  ),
  FeedItem(
    tag: 'REVOLUÇÃO INDUSTRIAL',
    title: 'Quando as máquinas mudaram o ritmo da vida',
    subtitle: 'A industrialização transformou o trabalho, as cidades e as relações sociais.',
    period: 'IDADE CONTEMPORÂNEA · EUROPA',
    colors: [Color(0xFF777B87), Color(0xFF30313F)],
    symbol: Icons.factory_rounded,
    fact: 'A Revolução Industrial teve início na Grã-Bretanha, na segunda metade do século XVIII. A mecanização da produção, o uso crescente de energia a vapor e a expansão das fábricas modificaram profundamente a economia e as relações de trabalho. A industrialização também estimulou a urbanização e contribuiu para a formação de uma classe operária submetida, em muitos casos, a jornadas extensas e condições precárias.',
    question: 'Uma transformação importante provocada pela industrialização foi:',
    options: [
      'O desaparecimento imediato do trabalho agrícola',
      'A expansão das fábricas e do trabalho assalariado industrial',
      'O fim das desigualdades sociais'
    ],
    correct: 1,
  ),
];

class FeedCard extends StatefulWidget {
  final FeedItem item;
  final int index;
  final bool isLiked, isSaved;
  final VoidCallback onLike, onSave;

  const FeedCard({
    super.key,
    required this.item,
    required this.index,
    required this.isLiked,
    required this.isSaved,
    required this.onLike,
    required this.onSave,
  });

  @override
  State<FeedCard> createState() => _FeedCardState();
}

class _FeedCardState extends State<FeedCard> {
  void _openStory() {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 450),
        pageBuilder: (_, animation, __) => FadeTransition(
          opacity: animation,
          child: StoryExperience(
            item: widget.item,
            index: widget.index,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: _openStory,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: SizedBox(
                height: 245,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CustomPaint(
                      painter: EpisodePainter(
                        colors: item.colors,
                        index: widget.index,
                      ),
                    ),
                    Positioned(
                      right: 18,
                      top: 18,
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0.0, end: 1.0),
                        duration: const Duration(milliseconds: 1200),
                        builder: (context, value, child) {
                          return Transform.translate(
                            offset: Offset(0, 12 * (1 - value)),
                            child: Opacity(
                              opacity: value,
                              child: child,
                            ),
                          );
                        },
                        child: Icon(
                          item.symbol,
                          size: 95,
                          color: Colors.white.withOpacity(.65),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 18,
                      top: 18,
                      child: Text(
                        item.tag,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 10,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 20,
                      right: 20,
                      bottom: 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'EPISÓDIO 0${widget.index + 1}',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                              letterSpacing: 2,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            item.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              height: 1.08,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: const [
                              Icon(Icons.play_circle_fill_rounded,
                                  color: gold, size: 20),
                              SizedBox(width: 7),
                              Text(
                                'TOQUE PARA EXPLORAR',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 9),
          Row(
            children: [
              Expanded(
                child: Text(
                  item.period,
                  style: const TextStyle(
                    color: purple,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                  ),
                ),
              ),
              IconButton(
                onPressed: widget.onLike,
                icon: Icon(
                  widget.isLiked
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: widget.isLiked ? coral : muted,
                ),
              ),
              IconButton(
                onPressed: widget.onSave,
                icon: Icon(
                  widget.isSaved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: widget.isSaved ? gold : muted,
                ),
              ),
            ],
          ),
          Text(
            item.subtitle,
            style: const TextStyle(
              color: Color(0xFFD5D3DF),
              fontSize: 13,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          Divider(color: Colors.white.withOpacity(.10)),
        ],
      ),
    );
  }
}

class StoryExperience extends StatefulWidget {
  final FeedItem item;
  final int index;

  const StoryExperience({
    super.key,
    required this.item,
    required this.index,
  });

  @override
  State<StoryExperience> createState() => _StoryExperienceState();
}

class _StoryExperienceState extends State<StoryExperience> {
  final PageController controller = PageController();
  int page = 0;
  int? selected;
  bool answered = false;

  void nextPage() {
    if (page < 2) {
      controller.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOutCubic,
      );
    } else if (answered) {
      Navigator.pop(context);
    } else if (selected != null) {
      setState(() => answered = true);
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Scaffold(
      backgroundColor: ink,
      appBar: AppBar(
        backgroundColor: ink,
        title: Text(
          item.tag,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w900,
            letterSpacing: 1,
          ),
        ),
        actions: [
          Text(
            '${page + 1}/3',
            style: const TextStyle(color: muted),
          ),
          const SizedBox(width: 20),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: LinearProgressIndicator(
            value: (page + 1) / 3,
            backgroundColor: panel,
            color: gold,
            minHeight: 3,
          ),
        ),
      ),
      body: PageView(
        controller: controller,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: (value) {
          setState(() => page = value);
        },
        children: [
          _introduction(item),
          _discovery(item),
          _challenge(item),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: SizedBox(
            height: 54,
            child: FilledButton(
              onPressed: page == 2 && selected == null
                  ? null
                  : nextPage,
              style: FilledButton.styleFrom(
                backgroundColor: purple,
                disabledBackgroundColor: panel,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                page < 2
                    ? 'CONTINUAR'
                    : answered
                        ? 'CONCLUIR EPISÓDIO'
                        : 'CONFERIR RESPOSTA',
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _introduction(FeedItem item) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: SizedBox(
              height: 300,
              width: double.infinity,
              child: CustomPaint(
                painter: EpisodePainter(
                  colors: item.colors,
                  index: widget.index,
                ),
                child: Center(
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: .5, end: 1),
                    duration: const Duration(milliseconds: 1000),
                    curve: Curves.elasticOut,
                    builder: (context, value, child) {
                      return Transform.scale(
                        scale: value,
                        child: child,
                      );
                    },
                    child: Icon(
                      item.symbol,
                      size: 125,
                      color: Colors.white.withOpacity(.85),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 26),
          const Text(
            'UMA VIAGEM PELO PASSADO',
            style: TextStyle(
              color: gold,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.7,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            item.title,
            style: const TextStyle(
              fontSize: 28,
              height: 1.1,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            item.subtitle,
            style: const TextStyle(
              color: muted,
              fontSize: 15,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _discovery(FeedItem item) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 190,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: LinearGradient(
                colors: item.colors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Icon(
                item.symbol,
                size: 105,
                color: Colors.white.withOpacity(.8),
              ),
            ),
          ),
          const SizedBox(height: 26),
          const Text(
            'UMA EVIDÊNCIA. MUITAS DESCOBERTAS.',
            style: TextStyle(
              color: gold,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            item.fact,
            style: const TextStyle(
              fontSize: 17,
              height: 1.65,
              color: Color(0xFFE8E6EF),
            ),
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: panel,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              children: [
                Icon(Icons.lightbulb_outline_rounded, color: gold),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Historiadores investigam vestígios, comparam fontes e constroem interpretações.',
                    style: TextStyle(color: muted, height: 1.4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _challenge(FeedItem item) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.psychology_alt_rounded,
              size: 45, color: gold),
          const SizedBox(height: 18),
          const Text(
            'TESTE SUA INTERPRETAÇÃO',
            style: TextStyle(
              color: gold,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            item.question,
            style: const TextStyle(
              fontSize: 22,
              height: 1.2,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 22),
          ...List.generate(item.options.length, (i) {
            final isSelected = selected == i;
            final isCorrect = i == item.correct;

            Color border = Colors.white12;
            Color background = panel;

            if (answered && isCorrect) {
              border = mint;
              background = mint.withOpacity(.12);
            } else if (answered && isSelected && !isCorrect) {
              border = coral;
              background = coral.withOpacity(.12);
            } else if (isSelected) {
              border = purple;
              background = purple.withOpacity(.15);
            }

            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.only(bottom: 11),
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: border, width: 1.5),
              ),
              child: ListTile(
                onTap: answered
                    ? null
                    : () => setState(() => selected = i),
                leading: CircleAvatar(
                  radius: 15,
                  backgroundColor: border,
                  child: Text(
                    String.fromCharCode(65 + i),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                title: Text(
                  item.options[i],
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.35,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: answered && isCorrect
                    ? const Icon(Icons.check_circle, color: mint)
                    : null,
              ),
            );
          }),
          if (answered) ...[
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: panel,
                borderRadius: BorderRadius.circular(17),
                border: Border.all(
                  color: selected == item.correct ? mint : coral,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    selected == item.correct
                        ? Icons.check_circle_rounded
                        : Icons.info_outline_rounded,
                    color: selected == item.correct ? mint : coral,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      selected == item.correct
                          ? 'Muito bem! Você interpretou corretamente a questão.'
                          : 'Vamos aprender com o erro. A resposta mais adequada é: ${item.options[item.correct]}.',
                      style: const TextStyle(height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class EpisodePainter extends CustomPainter {
  final List<Color> colors;
  final int index;

  EpisodePainter({required this.colors, required this.index});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    final background = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: colors,
      ).createShader(rect);

    canvas.drawRect(rect, background);

    final sun = Paint()..color = const Color(0xFFFFD58A);
    canvas.drawCircle(
      Offset(size.width * .76, size.height * .28),
      size.width * .105,
      sun,
    );

    final dark = Paint()..color = Colors.black.withOpacity(.20);
    final light = Paint()..color = Colors.white.withOpacity(.16);

    if (index == 0) {
      _pyramid(canvas, size, dark, .18, .58);
      _pyramid(canvas, size, light, .55, .70);
      _pyramid(canvas, size, dark, .78, .76);
    } else if (index == 1) {
      _columns(canvas, size, light);
    } else if (index == 2) {
      _road(canvas, size, light);
    } else if (index == 3) {
      _castle(canvas, size, light);
    } else if (index == 4) {
      _forest(canvas, size, light);
    } else {
      _pyramid(canvas, size, dark, .40, .68);
    }

    final ground = Paint()..color = Colors.black.withOpacity(.13);
    canvas.drawRect(
      Rect.fromLTWH(0, size.height * .88, size.width, size.height * .12),
      ground,
    );
  }

  void _pyramid(Canvas canvas, Size s, Paint p, double x, double y) {
    final path = Path()
      ..moveTo(s.width * x, s.height * y)
      ..lineTo(s.width * (x - .18), s.height * (y + .27))
      ..lineTo(s.width * (x + .18), s.height * (y + .27))
      ..close();
    canvas.drawPath(path, p);
  }

  void _columns(Canvas canvas, Size s, Paint p) {
    for (int i = 0; i < 5; i++) {
      final x = s.width * (.20 + i * .14);
      canvas.drawRect(
        Rect.fromLTWH(x, s.height * .35, s.width * .055, s.height * .52),
        p,
      );
      canvas.drawRect(
        Rect.fromLTWH(x - 5, s.height * .32, s.width * .07, 7),
        p,
      );
    }
    canvas.drawRect(
      Rect.fromLTWH(s.width * .12, s.height * .28, s.width * .75, 9),
      p,
    );
  }

  void _road(Canvas canvas, Size s, Paint p) {
    final path = Path()
      ..moveTo(s.width * .40, s.height)
      ..lineTo(s.width * .48, s.height * .55)
      ..lineTo(s.width * .56, s.height * .55)
      ..lineTo(s.width * .85, s.height)
      ..close();
    canvas.drawPath(path, p);
  }

  void _castle(Canvas canvas, Size s, Paint p) {
    canvas.drawRect(
      Rect.fromLTWH(s.width * .25, s.height * .43, s.width * .5, s.height * .45),
      p,
    );
    for (int i = 0; i < 3; i++) {
      canvas.drawRect(
        Rect.fromLTWH(s.width * (.22 + i * .20), s.height * .34, s.width * .12, s.height * .16),
        p,
      );
    }
  }

  void _forest(Canvas canvas, Size s, Paint p) {
    for (int i = 0; i < 6; i++) {
      final x = s.width * (.12 + i * .15);
      final path = Path()
        ..moveTo(x, s.height * .72)
        ..lineTo(x + s.width * .08, s.height * .30)
        ..lineTo(x + s.width * .16, s.height * .72)
        ..close();
      canvas.drawPath(path, p);
    }
  }
 
  @override
  bool shouldRepaint(covariant EpisodePainter oldDelegate) {
    return oldDelegate.index != index || oldDelegate.colors != colors;
  }
}

class PeriodsPage extends StatelessWidget {
  const PeriodsPage({super.key});
  static const periods = [
    ('Pré-História', 'Antes da escrita', '🪨', [Color(0xFF80634F), Color(0xFF3A3435)]),
    ('Antiguidade', 'Civilizações e impérios', '🏺', [Color(0xFFB86D38), Color(0xFF482E38)]),
    ('Idade Média', 'Reinos, cidades e culturas', '🏰', [Color(0xFF6876A8), Color(0xFF292D48)]),
    ('Idade Moderna', 'Expansões e revoluções', '⛵', [Color(0xFF3E8C86), Color(0xFF203B43)]),
    ('Idade Contemporânea', 'Transformações do mundo atual', '🌎', [Color(0xFF9B607F), Color(0xFF49334F)]),
    ('História do Brasil', 'Da América indígena ao presente', '🇧🇷', [Color(0xFF3E8C70), Color(0xFF203B43)]),
    ('História da África', 'Sociedades, reinos e diásporas', '🌍', [Color(0xFFB86D38), Color(0xFF482E38)]),
  ];
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Viaje pelo tempo', style: TextStyle(fontWeight: FontWeight.w900))), body: ListView(padding: const EdgeInsets.all(16), children: [const Text('Escolha um caminho para começar sua exploração.', style: TextStyle(color: muted)), const SizedBox(height: 16), ...periods.map((p) => Container(height: 108, margin: const EdgeInsets.only(bottom: 12), decoration: BoxDecoration(gradient: LinearGradient(colors: p.$4), borderRadius: BorderRadius.circular(20)), child: ListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10), leading: Text(p.$3, style: const TextStyle(fontSize: 37)), title: Text(p.$1, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 17)), subtitle: Text(p.$2, style: const TextStyle(color: Colors.white70)), trailing: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 17), onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${p.$1}: trilha de conteúdos em desenvolvimento.'))))))]));
}

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Explorar', style: TextStyle(fontWeight: FontWeight.w900))), body: ListView(padding: const EdgeInsets.all(16), children: [const Text('A História também pode ser explorada por temas.', style: TextStyle(color: muted)), const SizedBox(height: 16), const _ExploreTile(icon: Icons.map_rounded, title: 'Mapas históricos', desc: 'Territórios, rotas e fronteiras.'), const _ExploreTile(icon: Icons.people_alt_rounded, title: 'Personagens', desc: 'Pessoas que marcaram seu tempo.'), const _ExploreTile(icon: Icons.account_balance_rounded, title: 'Civilizações', desc: 'Sociedades, culturas e formas de poder.'), const _ExploreTile(icon: Icons.inventory_2_rounded, title: 'Fontes e objetos', desc: 'Vestígios para investigar o passado.'), const _ExploreTile(icon: Icons.compare_arrows_rounded, title: 'Conexões históricas', desc: 'Mudanças, permanências e encontros.') ]));
}

class _ExploreTile extends StatelessWidget {
  final IconData icon; final String title, desc;
  const _ExploreTile({super.key, required this.icon, required this.title, required this.desc});
  @override
  Widget build(BuildContext context) => Card(color: panel, elevation: 0, margin: const EdgeInsets.only(bottom: 10), child: ListTile(leading: CircleAvatar(backgroundColor: const Color(0xFF39304F), child: Icon(icon, color: purple)), title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)), subtitle: Text(desc, style: const TextStyle(color: muted)), trailing: const Icon(Icons.chevron_right_rounded), onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Esta área será ampliada nas próximas versões.')))));
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Sua jornada', style: TextStyle(fontWeight: FontWeight.w900))), body: ListView(padding: const EdgeInsets.all(20), children: [Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF6652A8), Color(0xFF302B55)]), borderRadius: BorderRadius.circular(23)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(Icons.explore_rounded, color: Colors.white, size: 38), SizedBox(height: 12), Text('Toda descoberta conta.', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w900)), Text('Seu progresso aparecerá aqui conforme você explorar.', style: TextStyle(color: Colors.white70))])), const SizedBox(height: 20), const _StatTile(icon: Icons.auto_stories_rounded, title: 'Conteúdos concluídos', value: '0'), const _StatTile(icon: Icons.bolt_rounded, title: 'Desafios respondidos', value: '0'), const _StatTile(icon: Icons.bookmark_rounded, title: 'Itens salvos', value: '0'), const SizedBox(height: 10), const Text('Nesta versão, o progresso ainda não é salvo permanentemente.', style: TextStyle(color: muted, fontSize: 12))]));
}

class _StatTile extends StatelessWidget {
  final IconData icon; final String title, value;
  const _StatTile({required this.icon, required this.title, required this.value});
  @override
  Widget build(BuildContext context) => Card(color: panel, elevation: 0, child: ListTile(leading: Icon(icon, color: purple), title: Text(title), trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 19))));
}
