import 'package:flutter/material.dart';

void main() => runApp(const HistoriaVivaApp());

const ink = Color(0xFF11131D);
const panel = Color(0xFF1B1E2B);
const purple = Color(0xFF9B83FF);
const coral = Color(0xFFFF806B);
const gold = Color(0xFFFFCC70);
const muted = Color(0xFFB9B8C7);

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

class HomeFeed extends StatefulWidget {
  const HomeFeed({super.key});
  @override
  State<HomeFeed> createState() => _HomeFeedState();
}

class _HomeFeedState extends State<HomeFeed> {
  final liked = <int>{};
  final saved = <int>{};
  @override
  Widget build(BuildContext context) => CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true, backgroundColor: ink, titleSpacing: 20,
            title: const Row(children: [Icon(Icons.auto_stories_rounded, color: gold, size: 22), SizedBox(width: 9), Text('HISTÓRIA VIVA', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.4, fontSize: 15))]),
            actions: [IconButton(onPressed: () => _notice('A busca será adicionada em uma próxima versão.'), icon: const Icon(Icons.search_rounded)), IconButton(onPressed: () => _notice('Sua coleção de itens salvos será desenvolvida em breve.'), icon: const Icon(Icons.bookmark_border_rounded)), const SizedBox(width: 6)],
          ),
          SliverToBoxAdapter(child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 22),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('OLHE DE NOVO\nPARA O PASSADO.', style: TextStyle(fontSize: 30, height: 1.02, fontWeight: FontWeight.w900, letterSpacing: -.7, color: Colors.white)),
              const SizedBox(height: 10),
              const Text('Histórias, vestígios e perguntas para entender o mundo.', style: TextStyle(color: muted, height: 1.4, fontSize: 14)),
              const SizedBox(height: 16),
              Row(children: [Container(width: 26, height: 3, decoration: BoxDecoration(color: gold, borderRadius: BorderRadius.circular(4))), const SizedBox(width: 6), Container(width: 12, height: 3, decoration: BoxDecoration(color: const Color(0xFF555365), borderRadius: BorderRadius.circular(4))), const SizedBox(width: 6), Container(width: 12, height: 3, decoration: BoxDecoration(color: const Color(0xFF555365), borderRadius: BorderRadius.circular(4))), const Spacer(), const Text('DESCUBRA NO SEU RITMO', style: TextStyle(fontSize: 9, color: muted, letterSpacing: 1.1, fontWeight: FontWeight.bold))]),
            ]),
          )),
          SliverList.builder(itemCount: feedItems.length, itemBuilder: (context, index) => FeedCard(
            key: ValueKey(index), item: feedItems[index], index: index,
            isLiked: liked.contains(index), isSaved: saved.contains(index),
            onLike: () => setState(() => liked.contains(index) ? liked.remove(index) : liked.add(index)),
            onSave: () => setState(() => saved.contains(index) ? saved.remove(index) : saved.add(index)),
          )),
          SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 4, 20, 30), child: Container(
            padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(22), border: Border.all(color: Colors.white.withOpacity(.07))),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('A JORNADA CONTINUA', style: TextStyle(color: gold, fontSize: 10, letterSpacing: 1.5, fontWeight: FontWeight.w900)), SizedBox(height: 8), Text('O passado é maior do que uma linha do tempo.', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)), SizedBox(height: 6), Text('Volte, compare, questione. Cada descoberta abre novos caminhos.', style: TextStyle(color: muted, height: 1.4))]),
          ))),
        ],
      );
  void _notice(String message) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

class FeedCard extends StatefulWidget {
  final FeedItem item; final int index; final bool isLiked, isSaved; final VoidCallback onLike, onSave;
  const FeedCard({super.key, required this.item, required this.index, required this.isLiked, required this.isSaved, required this.onLike, required this.onSave});
  @override
  State<FeedCard> createState() => _FeedCardState();
}

class _FeedCardState extends State<FeedCard> {
  bool expanded = false, showQuiz = false, checked = false; int? choice;
  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 24), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ClipRRect(borderRadius: BorderRadius.circular(25), child: Container(
        height: 265, width: double.infinity,
        decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: item.colors)),
        child: Stack(children: [
          Positioned(right: -45, top: -55, child: Container(width: 220, height: 220, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white.withOpacity(.12), width: 1)))),
          Positioned(right: 18, top: 26, child: Icon(item.symbol, size: 132, color: Colors.white.withOpacity(.18))),
          Positioned(left: 20, top: 18, child: Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7), decoration: BoxDecoration(color: Colors.black.withOpacity(.22), borderRadius: BorderRadius.circular(30), border: Border.all(color: Colors.white.withOpacity(.15))), child: Text(item.tag, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1.2)))),
          Positioned(left: 20, right: 20, bottom: 20, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('0${widget.index + 1}', style: TextStyle(color: Colors.white.withOpacity(.65), fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 2)), const SizedBox(height: 7), Text(item.title, style: const TextStyle(color: Colors.white, fontSize: 25, height: 1.05, fontWeight: FontWeight.w900, letterSpacing: -.4)), const SizedBox(height: 8), Container(width: 38, height: 3, decoration: BoxDecoration(color: gold, borderRadius: BorderRadius.circular(3))) ])),
        ]),
      )),
      Padding(padding: const EdgeInsets.fromLTRB(2, 10, 0, 0), child: Row(children: [Expanded(child: Text(item.period, style: const TextStyle(color: purple, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1.1))), IconButton(visualDensity: VisualDensity.compact, onPressed: widget.onLike, icon: Icon(widget.isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded, color: widget.isLiked ? coral : muted)), IconButton(visualDensity: VisualDensity.compact, onPressed: widget.onSave, icon: Icon(widget.isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded, color: widget.isSaved ? gold : muted))])),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 2), child: Text(item.subtitle, style: const TextStyle(color: Color(0xFFD5D3DF), fontSize: 14, height: 1.45))),
      const SizedBox(height: 10),
      Row(children: [Expanded(child: OutlinedButton.icon(onPressed: () => setState(() => expanded = !expanded), icon: Icon(expanded ? Icons.remove_rounded : Icons.menu_book_rounded, size: 17), label: Text(expanded ? 'Fechar contexto' : 'Explorar contexto'), style: OutlinedButton.styleFrom(foregroundColor: purple, side: const BorderSide(color: Color(0xFF51466F)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13))))), const SizedBox(width: 8), IconButton.filledTonal(onPressed: () => setState(() { showQuiz = !showQuiz; checked = false; choice = null; }), icon: Icon(showQuiz ? Icons.close_rounded : Icons.bolt_rounded), style: IconButton.styleFrom(backgroundColor: const Color(0xFF302B42), foregroundColor: gold))]),
      if (expanded) _detail(item), if (showQuiz) _quiz(item),
      const SizedBox(height: 8), Divider(color: Colors.white.withOpacity(.10), height: 18),
    ]));
  }
  Widget _detail(FeedItem item) => Container(width: double.infinity, margin: const EdgeInsets.only(top: 10), padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(17), border: Border.all(color: Colors.white.withOpacity(.07))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('CONTEXTO HISTÓRICO', style: TextStyle(color: gold, fontSize: 10, letterSpacing: 1.2, fontWeight: FontWeight.w900)), const SizedBox(height: 9), Text(item.fact, style: const TextStyle(color: Color(0xFFE4E2EB), height: 1.55, fontSize: 13)), const SizedBox(height: 10), const Text('Investigar o passado exige comparar fontes e considerar seus contextos.', style: TextStyle(color: muted, fontSize: 11, fontStyle: FontStyle.italic, height: 1.4))]));
  Widget _quiz(FeedItem item) => Container(margin: const EdgeInsets.only(top: 10), padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: const Color(0xFF28243A), borderRadius: BorderRadius.circular(17)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('DESAFIO RÁPIDO', style: TextStyle(color: gold, fontSize: 10, letterSpacing: 1.2, fontWeight: FontWeight.w900)), const SizedBox(height: 8), Text(item.question, style: const TextStyle(fontWeight: FontWeight.w800, height: 1.35)), const SizedBox(height: 8), ...List.generate(item.options.length, (i) => RadioListTile<int>(contentPadding: EdgeInsets.zero, dense: true, value: i, groupValue: choice, onChanged: checked ? null : (v) => setState(() => choice = v), title: Text(item.options[i], style: const TextStyle(fontSize: 12)))), SizedBox(width: double.infinity, child: FilledButton(onPressed: choice == null || checked ? null : () => setState(() => checked = true), child: const Text('Conferir resposta'))), if (checked) Padding(padding: const EdgeInsets.only(top: 8), child: Text(choice == item.correct ? 'Correto! Boa investigação.' : 'A resposta mais adequada é: ${item.options[item.correct]}.', style: TextStyle(color: choice == item.correct ? const Color(0xFF83D8B0) : coral, fontWeight: FontWeight.bold, fontSize: 12)))]));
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
