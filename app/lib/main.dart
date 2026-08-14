import 'package:flutter/material.dart';

void main() => runApp(const RitmoraXApp());

class RitmoraXApp extends StatelessWidget {
  const RitmoraXApp({super.key});

  @override
  Widget build(BuildContext context) {
    const mint = Color(0xFF67F2B3);
    const mintDeep = Color(0xFF17B96D);
    const night = Color(0xFF07110F);
    const panel = Color(0xFF0D1916);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RitmoraX',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: night,
        colorScheme: ColorScheme.fromSeed(
          seedColor: mint,
          primary: mint,
          secondary: mintDeep,
          surface: panel,
          brightness: Brightness.dark,
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 38,
            fontWeight: FontWeight.w800,
            letterSpacing: -1.2,
            color: Colors.white,
          ),
          headlineMedium: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.7,
            color: Colors.white,
          ),
          titleLarge: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
          bodyMedium: TextStyle(
            fontSize: 15,
            height: 1.5,
            color: Color(0xFFB6CAC0),
          ),
          labelSmall: TextStyle(
            fontSize: 11,
            letterSpacing: 2.2,
            fontWeight: FontWeight.w800,
            color: Color(0xFF7FF0B2),
          ),
        ),
      ),
      home: const RitmoraXHomePage(),
    );
  }
}

class RitmoraXHomePage extends StatelessWidget {
  const RitmoraXHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topCenter,
            radius: 1.35,
            colors: [Color(0xFF0E1D1A), Color(0xFF07110F)],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                  child: _HeroCard(theme: theme),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _SectionHeader(
                    eyebrow: 'IDENTIDADE FUTURISTA',
                    title: 'Um cockpit para hábitos, saúde e rotina.',
                    subtitle:
                        'A proposta do RitmoraX combina leitura rápida, gráficos detalhados e aparência premium para competir no nível de apps modernos.',
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.08,
                  ),
                  delegate: SliverChildListDelegate(
                    const [
                      _MetricCard(
                        label: 'Passos hoje',
                        value: '8.214',
                        accent: Color(0xFF67F2B3),
                        footer: '+12% vs ontem',
                        icon: Icons.directions_walk_rounded,
                      ),
                      _MetricCard(
                        label: 'Calorias',
                        value: '1.482',
                        accent: Color(0xFF7BE0FF),
                        footer: 'Meta: 1.900 kcal',
                        icon: Icons.local_fire_department_rounded,
                      ),
                      _MetricCard(
                        label: 'Frequência cardíaca',
                        value: '72 bpm',
                        accent: Color(0xFFFF8F8F),
                        footer: 'Zona leve',
                        icon: Icons.favorite_rounded,
                      ),
                      _MetricCard(
                        label: 'Sono',
                        value: '7h 42m',
                        accent: Color(0xFFC8A9FF),
                        footer: 'Qualidade: boa',
                        icon: Icons.nightlight_round,
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                  child: _SectionHeader(
                    eyebrow: 'RELATÓRIOS',
                    title: 'Progresso com leitura detalhada.',
                    subtitle:
                        'Os gráficos abaixo foram pensados para dar profundidade visual e mostrar evolução diária, semanal e mensal.',
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    children: const [
                      _GlassPanel(
                        child: _ProgressChart(),
                      ),
                      SizedBox(height: 12),
                      _GlassPanel(
                        child: _ReportRow(),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _SectionHeader(
                    eyebrow: 'RECURSOS DE SMARTWATCH',
                    title: 'Tudo o que um relógio inteligente pode apoiar.',
                    subtitle:
                        'Lembretes discretos, interação rápida e acompanhamento contínuo foram pensados desde o início do conceito.',
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.1,
                  ),
                  delegate: SliverChildListDelegate(
                    const [
                      _CapabilityCard(
                        icon: Icons.notifications_active_rounded,
                        title: 'Alertas rápidos',
                        subtitle: 'Notificações silenciosas no pulso.',
                      ),
                      _CapabilityCard(
                        icon: Icons.watch_rounded,
                        title: 'Ações por toque',
                        subtitle: 'Concluir hábito sem abrir o celular.',
                      ),
                      _CapabilityCard(
                        icon: Icons.monitor_heart_rounded,
                        title: 'Saúde em foco',
                        subtitle: 'Passos, calorias e pulso em tempo real.',
                      ),
                      _CapabilityCard(
                        icon: Icons.schedule_rounded,
                        title: 'Lembrete adaptativo',
                        subtitle: 'Horários inteligentes e modo foco.',
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _SectionHeader(
                    eyebrow: 'ROADMAP',
                    title: 'Construído para crescer com segurança.',
                    subtitle:
                        'A base já nasce preparada para integrar wearables, relatórios e automações sem perder o visual premium.',
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
                sliver: SliverList(
                  delegate: SliverChildListDelegate(
                    const [
                      _RoadmapTile(
                        step: '01',
                        title: 'MVP com hábitos, notificações e dashboard',
                      ),
                      _RoadmapTile(
                        step: '02',
                        title: 'Relatórios ricos, streaks e metas inteligentes',
                      ),
                      _RoadmapTile(
                        step: '03',
                        title: 'Integração com smartwatch e telemetria avançada',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF123128), Color(0xFF081513)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black45,
            blurRadius: 24,
            offset: Offset(0, 18),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            right: -18,
            top: -18,
            child: _GlowSphere(color: Colors.white.withValues(alpha: 0.08), size: 120),
          ),
          Positioned(
            left: -10,
            bottom: -24,
            child: _GlowSphere(color: const Color(0xFF67F2B3).withValues(alpha: 0.08), size: 100),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF67F2B3), Color(0xFF17B96D)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF67F2B3).withValues(alpha: 0.25),
                          blurRadius: 18,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.favorite_rounded, color: Color(0xFF07110F), size: 28),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('RitmoraX', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                      Text(
                        'Hábitos, saúde e consistência',
                        style: theme.textTheme.bodyMedium?.copyWith(color: const Color(0xFFD5E7DF)),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Text(
                'Uma interface futurista para acompanhar hábitos, passos, calorias e a rotina no pulso.',
                style: theme.textTheme.headlineMedium?.copyWith(height: 1.08),
              ),
              const SizedBox(height: 14),
              Text(
                'O produto nasce com visual 3D, painéis de relatório e recursos inspirados em relógios inteligentes para uma experiência mais completa.',
                style: theme.textTheme.bodyMedium?.copyWith(color: const Color(0xFFC0D3C9)),
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: const [
                  _Pill(label: 'Steps'),
                  _Pill(label: 'Calories'),
                  _Pill(label: 'Sleep'),
                  _Pill(label: 'Watch sync'),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GlowSphere extends StatelessWidget {
  const _GlowSphere({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
  });

  final String eyebrow;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(eyebrow, style: textTheme.labelSmall),
        const SizedBox(height: 8),
        Text(title, style: textTheme.headlineMedium),
        const SizedBox(height: 8),
        Text(subtitle, style: textTheme.bodyMedium),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.accent,
    required this.footer,
    required this.icon,
  });

  final String label;
  final String value;
  final Color accent;
  final String footer;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return _GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: accent.withValues(alpha: 0.18)),
                ),
                child: Icon(icon, color: accent),
              ),
              const Spacer(),
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(99),
                  boxShadow: [BoxShadow(color: accent.withValues(alpha: 0.45), blurRadius: 10)],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(value, style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: accent)),
          const SizedBox(height: 4),
          Text(label, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(footer, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 13)),
        ],
      ),
    );
  }
}

class _CapabilityCard extends StatelessWidget {
  const _CapabilityCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return _GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF67F2B3), Color(0xFF17B96D)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: const Color(0xFF07110F)),
          ),
          const SizedBox(height: 16),
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 6),
          Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _RoadmapTile extends StatelessWidget {
  const _RoadmapTile({
    required this.step,
    required this.title,
  });

  final String step;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1916),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF67F2B3), Color(0xFF17B96D)],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              step,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: const Color(0xFF07110F),
                  ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(title, style: Theme.of(context).textTheme.titleLarge),
          ),
        ],
      ),
    );
  }
}

class _GlassPanel extends StatelessWidget {
  const _GlassPanel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1916).withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black38,
            blurRadius: 20,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _ProgressChart extends StatelessWidget {
  const _ProgressChart();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Progresso semanal', style: Theme.of(context).textTheme.titleLarge),
            Text('84% de consistência', style: Theme.of(context).textTheme.labelMedium),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 180,
          child: CustomPaint(
            painter: _ChartPainter(),
            child: const SizedBox.expand(),
          ),
        ),
      ],
    );
  }
}

class _ReportRow extends StatelessWidget {
  const _ReportRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(
          child: _MiniReport(
            title: 'Melhor dia',
            value: 'Segunda',
            subtitle: '93% da meta concluída',
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _MiniReport(
            title: 'Sequência atual',
            value: '18 dias',
            subtitle: 'Hábitos mantidos sem quebra',
          ),
        ),
      ],
    );
  }
}

class _MiniReport extends StatelessWidget {
  const _MiniReport({
    required this.title,
    required this.value,
    required this.subtitle,
  });

  final String title;
  final String value;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111F1B),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.labelSmall),
          const SizedBox(height: 10),
          Text(value, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 22)),
          const SizedBox(height: 6),
          Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _ChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF0F1B18), Color(0xFF13221E)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Offset.zero & size);

    final outline = Paint()
      ..color = const Color(0xFF2B3D38)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final line = Paint()
      ..color = const Color(0xFF67F2B3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final glow = Paint()
      ..color = const Color(0xFF67F2B3).withValues(alpha: 0.15)
      ..style = PaintingStyle.fill;

    final rect = RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(20));
    canvas.drawRRect(rect, bgPaint);
    canvas.drawRRect(rect.deflate(0.5), outline);

    final points = <Offset>[
      Offset(size.width * 0.05, size.height * 0.76),
      Offset(size.width * 0.18, size.height * 0.60),
      Offset(size.width * 0.30, size.height * 0.68),
      Offset(size.width * 0.44, size.height * 0.42),
      Offset(size.width * 0.58, size.height * 0.50),
      Offset(size.width * 0.72, size.height * 0.28),
      Offset(size.width * 0.88, size.height * 0.34),
      Offset(size.width * 0.95, size.height * 0.20),
    ];

    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i < points.length; i++) {
      final prev = points[i - 1];
      final curr = points[i];
      final mid = Offset((prev.dx + curr.dx) / 2, (prev.dy + curr.dy) / 2);
      path.quadraticBezierTo(prev.dx, prev.dy, mid.dx, mid.dy);
    }
    path.lineTo(points.last.dx, points.last.dy);

    final shadowPath = Path.from(path)
      ..lineTo(size.width * 0.95, size.height * 0.95)
      ..lineTo(size.width * 0.05, size.height * 0.95)
      ..close();

    canvas.drawPath(shadowPath, glow);
    canvas.drawPath(path, line);

    for (final p in points) {
      canvas.drawCircle(p, 5.5, Paint()..color = const Color(0xFF67F2B3));
      canvas.drawCircle(
        p,
        11,
        Paint()..color = const Color(0xFF67F2B3).withValues(alpha: 0.12),
      );
    }

    final barPaint = Paint()
      ..color = const Color(0xFF20322D)
      ..strokeWidth = 1;
    for (int i = 1; i <= 4; i++) {
      final y = size.height * (i / 5);
      canvas.drawLine(Offset(size.width * 0.06, y), Offset(size.width * 0.94, y), barPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}
