
import 'package:flutter/material.dart';

void main() => runApp(const HistoriaVivaApp());

const ink = Color(0xFF17182A);
const purple = Color(0xFF6C4BE8);
const coral = Color(0xFFFF795E);
const gold = Color(0xFFFFC857);
const mint = Color(0xFF62D6B2);

class HistoriaVivaApp extends StatelessWidget {
  const HistoriaVivaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'História Viva',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: purple, brightness: Brightness.light),
        scaffoldBackgroundColor: const Color(0xFFF7F5FC),
        fontFamily: 'Roboto',
      ),
      home: const MainShell(),
    );
  }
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
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: tab, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE9E2FF),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Início'),
          NavigationDestination(icon: Icon(Icons.hourglass_bottom_rounded), label: 'Períodos'),
          NavigationDestination(icon: Icon(Icons.explore_rounded), label: 'Explorar'),
          NavigationDestination(icon: Icon(Icons.person_rounded), label: 'Perfil'),
        ],
      ),
    );
  }
}

class HomeFeed extends StatefulWidget {
  const HomeFeed({super.key});
  @override
  State<HomeFeed> createState() => _HomeFeedState();
}

class _HomeFeedState extends State<HomeFeed> {
  final liked = <int>{};
  final saved = <int>{};
  final items = const [
    FeedItem(
      tag: 'EGITO ANTIGO', title: 'As pirâmides foram construídas por escravos?',
      subtitle: 'A arqueologia conta uma história mais complexa — e surpreendente.',
      emoji: '𓂀', period: 'ANTIGUIDADE', colors: [Color(0xFFEE9B42), Color(0xFF9C4C32)],
      fact: 'Vestígios de uma comunidade de trabalhadores em Gizé, incluindo alojamentos e áreas de alimentação, ajudam a compreender a organização das grandes construções.',
      question: 'Qual evidência ajuda os historiadores a estudar quem construiu as pirâmides?',
      options: ['Lendas medievais', 'Vestígios de vilas de trabalhadores', 'Somente pinturas modernas'],
      correct: 1,
    ),
    FeedItem(
      tag: 'GRÉCIA ANTIGA', title: 'A democracia ateniense era para todos?',
      subtitle: 'A palavra democracia escondia limites importantes.',
      emoji: '🏛️', period: 'ANTIGUIDADE', colors: [Color(0xFF477FC4), Color(0xFF283A70)],
      fact: 'Em Atenas, a participação política era restrita aos homens adultos reconhecidos como cidadãos. Mulheres, pessoas escravizadas e estrangeiros não tinham os mesmos direitos políticos.',
      question: 'Quem participava diretamente das decisões políticas em Atenas?',
      options: ['Todos os habitantes', 'Homens adultos cidadãos', 'Apenas comerciantes'],
      correct: 1,
    ),
    FeedItem(
      tag: 'ROMA ANTIGA', title: 'Por que Roma precisava de estradas?',
      subtitle: 'Elas conectavam exércitos, cidades, comércio e poder.',
      emoji: '🛡️', period: 'ANTIGUIDADE', colors: [Color(0xFFB94F52), Color(0xFF542D55)],
      fact: 'A rede viária romana facilitava deslocamentos militares e administrativos e também favorecia a circulação de pessoas, mercadorias e informações.',
      question: 'Qual era uma função importante das estradas romanas?',
      options: ['Apenas decorar as cidades', 'Facilitar deslocamentos militares e comerciais', 'Impedir contatos entre províncias'],
      correct: 1,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true, floating: true, backgroundColor: const Color(0xFFF7F5FC),
          title: const Text('HISTÓRIA VIVA', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.1, color: ink)),
          actions: [
            IconButton(onPressed: () => _showInfo(context), icon: const Icon(Icons.search_rounded, color: ink)),
            IconButton(onPressed: () => _showInfo(context), icon: const Icon(Icons.bookmark_border_rounded, color: ink)),
          ],
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                const Expanded(child: Text('O passado está cheio de\nhistórias inesperadas.', style: TextStyle(fontSize: 25, height: 1.12, fontWeight: FontWeight.w900, color: ink))),
                Container(width: 48, height: 48, decoration: BoxDecoration(color: const Color(0xFFFFE7B0), borderRadius: BorderRadius.circular(16)), child: const Icon(Icons.auto_awesome_rounded, color: Color(0xFF9B6410), size: 28)),
              ]),
              const SizedBox(height: 8),
              const Text('Descubra uma ideia de cada vez. Deslize para continuar.', style: TextStyle(color: Color(0xFF777386), fontSize: 14)),
            ]),
          ),
        ),
        SliverList.builder(
          itemCount: items.length,
          itemBuilder: (context, index) => FeedCard(
            item: items[index],
            isLiked: liked.contains(index),
            isSaved: saved.contains(index),
            onLike: () => setState(() => liked.contains(index) ? liked.remove(index) : liked.add(index)),
            onSave: () => setState(() => saved.contains(index) ? saved.remove(index) : saved.add(index)),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: ink, borderRadius: BorderRadius.circular(24)),
              child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('SUA PRÓXIMA DESCOBERTA', style: TextStyle(color: gold, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
                SizedBox(height: 8),
                Text('A História não termina aqui.', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w900)),
                SizedBox(height: 5),
                Text('Mais conteúdos serão adicionados à sua jornada.', style: TextStyle(color: Color(0xFFD8D5E5))),
              ]),
            ),
          ),
        ),
      ],
    );
  }

  void _showInfo(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Este recurso será desenvolvido na próxima etapa.')));
  }
}

class FeedItem {
  final String tag, title, subtitle, emoji, period, fact, question;
  final List<Color> colors;
  final List<String> options;
  final int correct;
  const FeedItem({required this.tag, required this.title, required this.subtitle, required this.emoji, required this.period, required this.colors, required this.fact, required this.question, required this.options, required this.correct});
}

class FeedCard extends StatefulWidget {
  final FeedItem item;
  final bool isLiked, isSaved;
  final VoidCallback onLike, onSave;
  const FeedCard({super.key, required this.item, required this.isLiked, required this.isSaved, required this.onLike, required this.onSave});
  @override
  State<FeedCard> createState() => _FeedCardState();
}

class _FeedCardState extends State<FeedCard> {
  bool expanded = false;
  bool showQuiz = false;
  int? choice;
  bool checked = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          height: 218, width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: item.colors),
          ),
          child: Stack(children: [
            Positioned(right: -18, top: -35, child: Icon(Icons.circle, size: 190, color: Colors.white.withOpacity(.08))),
            Positioned(left: 20, top: 18, child: Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7), decoration: BoxDecoration(color: Colors.black.withOpacity(.18), borderRadius: BorderRadius.circular(30)), child: Text(item.tag, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1)))),
            Center(child: Text(item.emoji, style: const TextStyle(fontSize: 100))),
            Positioned(left: 20, right: 20, bottom: 18, child: Text(item.title, style: const TextStyle(color: Colors.white, fontSize: 23, height: 1.05, fontWeight: FontWeight.w900, shadows: [Shadow(color: Colors.black38, blurRadius: 10)]))),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 12, 4, 4),
          child: Row(children: [
            Text(item.period, style: const TextStyle(color: purple, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1)),
            const Spacer(),
            IconButton(visualDensity: VisualDensity.compact, onPressed: widget.onLike, icon: Icon(widget.isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded, color: widget.isLiked ? coral : ink)),
            IconButton(visualDensity: VisualDensity.compact, onPressed: widget.onSave, icon: Icon(widget.isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded, color: ink)),
          ]),
        ),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: Text(item.subtitle, style: const TextStyle(fontSize: 15, height: 1.35, color: Color(0xFF4F4B5D)))),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () => setState(() => expanded = !expanded),
          icon: Icon(expanded ? Icons.expand_less : Icons.auto_stories_rounded),
          label: Text(expanded ? 'Recolher descoberta' : 'Descobrir mais'),
          style: OutlinedButton.styleFrom(foregroundColor: purple, side: const BorderSide(color: Color(0xFFD8CFFC)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
        ),
        if (expanded) _detailPanel(item),
        const SizedBox(height: 4),
        TextButton.icon(
          onPressed: () => setState(() { showQuiz = !showQuiz; checked = false; choice = null; }),
          icon: const Icon(Icons.bolt_rounded, color: Color(0xFFE69B20)),
          label: Text(showQuiz ? 'Fechar desafio' : 'Testar o que aprendeu', style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
        if (showQuiz) _quizPanel(item),
        const Divider(height: 28, color: Color(0xFFE8E4F0)),
      ]),
    );
  }

  Widget _detailPanel(FeedItem item) => Container(
    width: double.infinity, margin: const EdgeInsets.only(top: 8),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFEAE6F2))),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('O CONTEXTO HISTÓRICO', style: TextStyle(color: purple, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1)),
      const SizedBox(height: 8),
      Text(item.fact, style: const TextStyle(fontSize: 14, height: 1.5, color: ink)),
      const SizedBox(height: 8),
      const Text('Atenção: interpretações históricas dependem da análise crítica de diferentes evidências.', style: TextStyle(fontSize: 12, color: Color(0xFF777386), fontStyle: FontStyle.italic)),
    ]),
  );

  Widget _quizPanel(FeedItem item) => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(color: const Color(0xFFEFEAFF), borderRadius: BorderRadius.circular(18)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(item.question, style: const TextStyle(fontWeight: FontWeight.w800, color: ink)),
      const SizedBox(height: 8),
      ...List.generate(item.options.length, (i) => RadioListTile<int>(
        contentPadding: EdgeInsets.zero, dense: true, value: i, groupValue: choice,
        onChanged: checked ? null : (v) => setState(() => choice = v),
        title: Text(item.options[i], style: const TextStyle(fontSize: 13)),
      )),
      FilledButton(
        onPressed: choice == null || checked ? null : () => setState(() => checked = true),
        child: const Text('Conferir resposta'),
      ),
      if (checked) Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(choice == item.correct ? 'Muito bem! Você identificou a evidência correta.' : 'A resposta correta é: ${item.options[item.correct]}. Leia a explicação e tente novamente em outro momento.', style: TextStyle(color: choice == item.correct ? Colors.green.shade800 : Colors.deepOrange.shade800, fontWeight: FontWeight.w700)),
      ),
    ]),
  );
}

class PeriodsPage extends StatelessWidget {
  const PeriodsPage({super.key});
  static const periods = [
    ('Pré-História', 'Antes da escrita', '🪨', [Color(0xFF8B6C55), Color(0xFF4D423B)]),
    ('Antiguidade', 'Civilizações e impérios', '🏺', [Color(0xFFE69A45), Color(0xFF9A4D38)]),
    ('Idade Média', 'Reinos, cidades e culturas', '🏰', [Color(0xFF5477B9), Color(0xFF343D73)]),
    ('Idade Moderna', 'Expansões e revoluções', '⛵', [Color(0xFF3E9B91), Color(0xFF285D73)]),
    ('Idade Contemporânea', 'Transformações do mundo atual', '🌎', [Color(0xFFB65A79), Color(0xFF623B79)]),
    ('História do Brasil', 'Da América indígena ao presente', '🇧🇷', [Color(0xFF4C9B69), Color(0xFF27634D)]),
    ('História da África', 'Sociedades, reinos e diásporas', '🌍', [Color(0xFFCE8743), Color(0xFF8C4B34)]),
  ];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Viaje pelo tempo', style: TextStyle(fontWeight: FontWeight.w900))),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      const Text('Escolha um caminho para começar sua exploração.', style: TextStyle(color: Color(0xFF777386))),
      const SizedBox(height: 16),
      ...periods.map((p) => Container(
        height: 112, margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(gradient: LinearGradient(colors: p.$4), borderRadius: BorderRadius.circular(22)),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          leading: Text(p.$3, style: const TextStyle(fontSize: 39)),
          title: Text(p.$1, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18)),
          subtitle: Text(p.$2, style: const TextStyle(color: Colors.white70)),
          trailing: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 18),
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${p.$1}: trilha de conteúdos em desenvolvimento.'))),
        ),
      )),
    ]),
  );
}

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Explore', style: TextStyle(fontWeight: FontWeight.w900))),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      const Text('A História também pode ser explorada por temas.', style: TextStyle(color: Color(0xFF777386))),
      const SizedBox(height: 16),
      _ExploreTile(icon: Icons.map_rounded, title: 'Mapas históricos', desc: 'Territórios, rotas e fronteiras.'),
      _ExploreTile(icon: Icons.people_alt_rounded, title: 'Personagens', desc: 'Pessoas que marcaram seu tempo.'),
      _ExploreTile(icon: Icons.account_balance_rounded, title: 'Civilizações', desc: 'Sociedades, culturas e formas de poder.'),
      _ExploreTile(icon: Icons.inventory_2_rounded, title: 'Fontes e objetos', desc: 'Vestígios para investigar o passado.'),
      _ExploreTile(icon: Icons.compare_arrows_rounded, title: 'Conexões históricas', desc: 'Mudanças, permanências e encontros.'),
    ]),
  );
}

class _ExploreTile extends StatelessWidget {
  final IconData icon;
  final String title, desc;
  const _ExploreTile({required this.icon, required this.title, required this.desc});
  @override
  Widget build(BuildContext context) => Card(
    elevation: 0, color: Colors.white, margin: const EdgeInsets.only(bottom: 10),
    child: ListTile(
      leading: CircleAvatar(backgroundColor: const Color(0xFFECE6FF), child: Icon(icon, color: purple)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
      subtitle: Text(desc),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Esta área será ampliada nas próximas versões.'))),
    ),
  );
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Sua jornada', style: TextStyle(fontWeight: FontWeight.w900))),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(gradient: const LinearGradient(colors: [purple, Color(0xFF9C68E8)]), borderRadius: BorderRadius.circular(24)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.explore_rounded, color: Colors.white, size: 38),
        SizedBox(height: 12),
        Text('Toda descoberta conta.', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w900)),
        Text('Seu progresso aparecerá aqui conforme você explorar.', style: TextStyle(color: Colors.white70)),
      ])),
      const SizedBox(height: 20),
      const _StatTile(icon: Icons.auto_stories_rounded, title: 'Conteúdos concluídos', value: '0'),
      const _StatTile(icon: Icons.bolt_rounded, title: 'Desafios respondidos', value: '0'),
      const _StatTile(icon: Icons.bookmark_rounded, title: 'Itens salvos', value: '0'),
      const SizedBox(height: 10),
      const Text('Nesta versão inicial, o progresso ainda não é salvo permanentemente.', style: TextStyle(color: Color(0xFF777386), fontSize: 12)),
    ]),
  );
}

class _StatTile extends StatelessWidget {
  final IconData icon;
  final String title, value;
  const _StatTile({required this.icon, required this.title, required this.value});
  @override
  Widget build(BuildContext context) => Card(
    elevation: 0, color: Colors.white, child: ListTile(
      leading: Icon(icon, color: purple), title: Text(title), trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 19)),
    ),
  );
}
