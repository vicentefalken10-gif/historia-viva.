import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';

const Color ink = Color(0xFF11131D);
const Color gold = Color(0xFFFFCC70);
const Color muted = Color(0xFFB9B8C7);

class Egypt3DScene extends StatefulWidget {
  const Egypt3DScene({super.key});

  @override
  State<Egypt3DScene> createState() => _Egypt3DSceneState();
}

class _Egypt3DSceneState extends State<Egypt3DScene>
    with SingleTickerProviderStateMixin {
  final Flutter3DController controller = Flutter3DController();
  late final AnimationController atmosphere;
  bool modelLoaded = false;
  bool animationPlaying = true;
  bool rotating = false;
  String animationName = 'Preparando animação...';
  String loadError = '';

  static const String modelUrl =
      'https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/CesiumMan/glTF-Binary/CesiumMan.glb';

  @override
  void initState() {
    super.initState();
    atmosphere = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 24),
    )..repeat();
  }

  @override
  void dispose() {
    atmosphere.dispose();
    super.dispose();
  }

  Future<void> _onModelLoaded(String address) async {
    try {
      final animations = await controller.getAvailableAnimations();
      if (!mounted) return;
      setState(() {
        modelLoaded = true;
        animationName = animations.isEmpty ? 'Modelo sem animação' : animations.first;
      });
      if (animations.isNotEmpty) {
        controller.playAnimation(animationName: animations.first);
      }
    } catch (error) {
      if (!mounted) return;
      setState(() {
        modelLoaded = true;
        animationName = 'Não foi possível identificar a animação';
      });
    }
  }

  void _showStages() {
    final stages = <Map<String, String>>[
      {
        'title': '1. Planejamento',
        'body': 'A obra exigia administração de recursos, medição, conhecimento técnico e coordenação de equipes. Não foi um empreendimento improvisado.'
      },
      {
        'title': '2. Transporte',
        'body': 'O Nilo e seus canais eram fundamentais para a circulação. Papiros administrativos encontrados em Wadi al-Jarf registram o transporte de calcário destinado à pirâmide de Quéops.'
      },
      {
        'title': '3. Construção',
        'body': 'Diferentes trabalhadores realizavam tarefas de extração, preparação, transporte e assentamento de pedras. As evidências revelam organização e especialização.'
      },
    ];
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF211F2B),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('COMO UMA PIRÂMIDE ERA CONSTRUÍDA?', style: TextStyle(color: gold, fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
          const SizedBox(height: 12),
          ...stages.map((stage) => Container(
            margin: const EdgeInsets.only(bottom: 9), padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(color: const Color(0xFF302B42), borderRadius: BorderRadius.circular(14)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(stage['title']!, style: const TextStyle(color: gold, fontWeight: FontWeight.w900, fontSize: 13)),
              const SizedBox(height: 5),
              Text(stage['body']!, style: const TextStyle(color: Colors.white, height: 1.45, fontSize: 12)),
            ]),
          )),
          SizedBox(width: double.infinity, child: FilledButton(onPressed: () => Navigator.pop(sheetContext), child: const Text('Continuar'))),
        ]),
      ),
    );
  }

  void _showChallenge() {
    int? selected;
    bool checked = false;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF211F2B),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, updateSheet) => Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('DESAFIO DE INVESTIGAÇÃO', style: TextStyle(color: gold, fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
            const SizedBox(height: 10),
            const Text('O que os vestígios arqueológicos de Gizé permitem afirmar?', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800, height: 1.3)),
            const SizedBox(height: 8),
            ...[
              'Que todos os trabalhadores tinham a mesma condição social.',
              'Que havia organização do trabalho e diferentes atividades.',
              'Que as pirâmides foram construídas sem planejamento.',
            ].asMap().entries.map((entry) => RadioListTile<int>(
              value: entry.key, groupValue: selected, dense: true, contentPadding: EdgeInsets.zero,
              onChanged: checked ? null : (value) => updateSheet(() => selected = value),
              title: Text(entry.value, style: const TextStyle(color: Colors.white, fontSize: 12, height: 1.3)),
            )),
            if (checked)
              const Padding(
                padding: EdgeInsets.only(bottom: 10),
                child: Text('A melhor resposta é a segunda. Os vestígios indicam organização e diversidade de tarefas, mas não permitem generalizar a condição de todos os trabalhadores.', style: TextStyle(color: Color(0xFF83D8B0), fontSize: 12, height: 1.45, fontWeight: FontWeight.w600)),
              ),
            SizedBox(width: double.infinity, child: FilledButton(
              onPressed: selected == null || checked ? null : () => updateSheet(() => checked = true),
              child: const Text('Conferir resposta'),
            )),
          ]),
        ),
      ),
    );
  }

  void _showDiscovery(String title, String body) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF211F2B),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(22, 14, 22, 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 42, height: 4, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(5)))),
            const SizedBox(height: 20),
            Text(title.toUpperCase(), style: const TextStyle(color: gold, fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 1.4)),
            const SizedBox(height: 10),
            Text(body, style: const TextStyle(color: Colors.white, fontSize: 15, height: 1.5)),
            const SizedBox(height: 18),
            SizedBox(width: double.infinity, child: FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Continuar explorando'))),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ink,
      appBar: AppBar(
        backgroundColor: ink,
        foregroundColor: Colors.white,
        title: const Text('EGITO ANTIGO', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.1, fontSize: 15)),
        actions: [
          IconButton(
            tooltip: 'Reiniciar câmera',
            onPressed: () => controller.resetCameraOrbit(),
            icon: const Icon(Icons.center_focus_strong_rounded),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    AnimatedBuilder(
                      animation: atmosphere,
                      builder: (context, child) => CustomPaint(
                        painter: _EgyptScenePainter(atmosphere.value),
                      ),
                    ),
                    Flutter3DViewer(
                      controller: controller,
                      src: modelUrl,
                      activeGestureInterceptor: true,
                      enableTouch: true,
                      progressBarColor: gold,
                      onLoad: _onModelLoaded,
                      onError: (error) {
                        if (!mounted) return;
                        setState(() => loadError = error);
                      },
                    ),
                    Positioned(
                      top: 16,
                      left: 16,
                      child: _scenePill('CENA INTERATIVA', Icons.touch_app_rounded),
                    ),
                    Positioned(
                      top: 16,
                      right: 16,
                      child: _scenePill('GIZÉ · EGITO', Icons.location_on_rounded),
                    ),
                    if (!modelLoaded && loadError.isEmpty)
                      const Positioned(
                        left: 20,
                        right: 20,
                        bottom: 24,
                        child: Text(
                          'CARREGANDO PERSONAGEM 3D...',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.4, shadows: [Shadow(color: Colors.black87, blurRadius: 8)]),
                        ),
                      ),
                    if (loadError.isNotEmpty)
                      Positioned(
                        left: 16,
                        right: 16,
                        bottom: 18,
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: Colors.black.withOpacity(.78), borderRadius: BorderRadius.circular(14)),
                          child: Text('Não foi possível carregar o modelo 3D. Verifique a conexão com a internet.\n$loadError', style: const TextStyle(color: Colors.white, fontSize: 11)),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
              decoration: const BoxDecoration(
                color: Color(0xFF191A25),
                borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('UMA OBRA QUE MUDOU A PAISAGEM', style: TextStyle(color: gold, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
                  const SizedBox(height: 7),
                  const Text('Quem realmente construiu as pirâmides?', style: TextStyle(color: Colors.white, fontSize: 21, height: 1.12, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 7),
                  const Text('Explore a cena, observe o personagem e descubra as evidências arqueológicas de Gizé.', style: TextStyle(color: muted, fontSize: 12, height: 1.45)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: _controlButton(
                        icon: animationPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                        label: animationPlaying ? 'Pausar' : 'Animar',
                        onTap: () {
                          if (animationPlaying) {
                            controller.pauseAnimation();
                          } else {
                            controller.playAnimation();
                          }
                          setState(() => animationPlaying = !animationPlaying);
                        },
                      )),
                      const SizedBox(width: 8),
                      Expanded(child: _controlButton(
                        icon: Icons.threed_rotation_rounded,
                        label: rotating ? 'Parar giro' : 'Girar',
                        onTap: () {
                          if (rotating) {
                            controller.stopRotation();
                          } else {
                            controller.startRotation(rotationSpeed: 12);
                          }
                          setState(() => rotating = !rotating);
                        },
                      )),
                      const SizedBox(width: 8),
                      Expanded(child: _controlButton(
                        icon: Icons.refresh_rounded,
                        label: 'Câmera',
                        onTap: () => controller.resetCameraOrbit(),
                      )),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(modelLoaded ? 'ANIMAÇÃO: $animationName' : 'O modelo 3D é carregado pela internet.', style: const TextStyle(color: Color(0xFFAAA6B8), fontSize: 9, letterSpacing: .7)),
                  const SizedBox(height: 12),
                  const Text('TOQUE PARA DESCOBRIR', style: TextStyle(color: gold, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1.3)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 7,
                    runSpacing: 7,
                    children: [
                      _discoveryChip('Trabalhadores', Icons.groups_rounded, () => _showDiscovery('Os trabalhadores de Gizé', 'As escavações identificaram áreas de habitação, estruturas de produção e sepultamentos associados a trabalhadores. Esses vestígios ajudam a estudar a organização do trabalho nas grandes construções.')),
                      _discoveryChip('Pirâmides', Icons.change_history_rounded, () => _showDiscovery('As pirâmides', 'As pirâmides de Gizé foram construídas durante o Reino Antigo. Sua construção mobilizou planejamento, conhecimento técnico, recursos e diferentes formas de trabalho.')),
                      _discoveryChip('Rio Nilo', Icons.water_rounded, () => _showDiscovery('O rio Nilo', 'O Nilo foi fundamental para a agricultura, o transporte e a comunicação. O rio e seus canais integravam a paisagem econômica e política do Egito antigo.')),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(children: [
                    Expanded(child: OutlinedButton.icon(
                      onPressed: _showStages,
                      icon: const Icon(Icons.account_tree_rounded, size: 16),
                      label: const Text('Etapas da obra', style: TextStyle(fontSize: 10)),
                      style: OutlinedButton.styleFrom(foregroundColor: gold, side: const BorderSide(color: Color(0xFF665638)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    )),
                    const SizedBox(width: 8),
                    Expanded(child: FilledButton.tonalIcon(
                      onPressed: _showChallenge,
                      icon: const Icon(Icons.quiz_rounded, size: 16),
                      label: const Text('Desafio', style: TextStyle(fontSize: 10)),
                      style: FilledButton.styleFrom(foregroundColor: Colors.white, backgroundColor: const Color(0xFF39304F), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    )),
                  ]),
                  const SizedBox(height: 10),
                  const Text('Protótipo técnico: personagem de demonstração Cesium Man, de Cesium, licenciado sob CC BY 4.0; não é uma reconstituição de um trabalhador egípcio.', style: TextStyle(color: Color(0xFF858193), fontSize: 9, height: 1.35)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _scenePill(String label, IconData icon) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(color: const Color(0xCC17131D), borderRadius: BorderRadius.circular(30), border: Border.all(color: Colors.white24)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(icon, color: gold, size: 13), const SizedBox(width: 5), Text(label, style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.w900, letterSpacing: .8))]),
      );

  Widget _controlButton({required IconData icon, required String label, required VoidCallback onTap}) =>
      FilledButton.tonalIcon(
        onPressed: onTap,
        icon: Icon(icon, size: 16),
        label: Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800)),
        style: FilledButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: const Color(0xFF302B42),
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 11),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );

  Widget _discoveryChip(String label, IconData icon, VoidCallback onTap) => ActionChip(
        onPressed: onTap,
        avatar: Icon(icon, size: 15, color: gold),
        label: Text(label, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
        backgroundColor: const Color(0xFF302B42),
        side: BorderSide(color: Colors.white.withOpacity(.08)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      );
}

class _EgyptScenePainter extends CustomPainter {
  final double progress;
  _EgyptScenePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final sky = Paint()..shader = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF3A344C), Color(0xFFC87955), Color(0xFFF0B66E)],
    ).createShader(rect);
    canvas.drawRect(rect, sky);

    final sunCenter = Offset(size.width * .78, size.height * .25);
    canvas.drawCircle(sunCenter, 54, Paint()..color = const Color(0x44FFD58A)..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18));
    canvas.drawCircle(sunCenter, 29, Paint()..color = const Color(0xFFFFD58A));

    final cloudX = (progress * (size.width + 120)) - 60;
    final cloudPaint = Paint()..color = const Color(0x55FFF0D8);
    canvas.drawOval(Rect.fromCenter(center: Offset(cloudX, size.height * .20), width: 70, height: 13), cloudPaint);
    canvas.drawOval(Rect.fromCenter(center: Offset(cloudX + 24, size.height * .19), width: 45, height: 11), cloudPaint);

    final farPyramid = Path()
      ..moveTo(size.width * .48, size.height * .76)
      ..lineTo(size.width * .68, size.height * .34)
      ..lineTo(size.width * .88, size.height * .76)
      ..close();
    canvas.drawPath(farPyramid, Paint()..color = const Color(0xFF9B654D));
    final nearPyramid = Path()
      ..moveTo(size.width * .02, size.height * .88)
      ..lineTo(size.width * .30, size.height * .30)
      ..lineTo(size.width * .58, size.height * .88)
      ..close();
    canvas.drawPath(nearPyramid, Paint()..color = const Color(0xFFD8A36A));
    final shadowSide = Path()
      ..moveTo(size.width * .30, size.height * .30)
      ..lineTo(size.width * .58, size.height * .88)
      ..lineTo(size.width * .30, size.height * .88)
      ..close();
    canvas.drawPath(shadowSide, Paint()..color = const Color(0xFFB77E55));

    final ground = Path()
      ..moveTo(0, size.height * .82)
      ..quadraticBezierTo(size.width * .42, size.height * .74, size.width, size.height * .84)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(ground, Paint()..color = const Color(0xFFB7794D));
    final dune = Path()
      ..moveTo(0, size.height * .91)
      ..quadraticBezierTo(size.width * .5, size.height * .80, size.width, size.height * .93)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(dune, Paint()..color = const Color(0xFFD49A5E));

    final glint = Paint()..color = const Color(0x33FFF0C5)..strokeWidth = 1.2;
    for (int i = 0; i < 18; i++) {
      final x = (i * 47.0 + progress * 30) % size.width;
      final y = size.height * (.84 + (i % 4) * .035);
      canvas.drawLine(Offset(x, y), Offset(x + 8, y - 1), glint);
    }
  }

  @override
  bool shouldRepaint(covariant _EgyptScenePainter oldDelegate) => oldDelegate.progress != progress;
}

