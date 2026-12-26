import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Visual diagram archetype for a mental model.
enum DiagramKind {
  loop,
  curve,
  barbell,
  concentric,
  split,
}

/// Maps a mental model ID to a fitting visual diagram and accent color.
({DiagramKind kind, Color accent, String caption}) diagramSpecFor(String id) {
  switch (id) {
    case 'mm-feynman-technique':
      return (
        kind: DiagramKind.loop,
        accent: const Color(0xFF818CF8),
        caption: 'Explain → Spot Gap → Simplify → Repeat',
      );
    case 'mm-ooda-loop':
      return (
        kind: DiagramKind.loop,
        accent: const Color(0xFF38BDF8),
        caption: 'Observe → Orient → Decide → Act',
      );
    case 'mm-echo-clarify':
      return (
        kind: DiagramKind.loop,
        accent: const Color(0xFF34D399),
        caption: 'Listen → Echo → Calibrate → Solve',
      );
    case 'mm-compounding-flywheel':
      return (
        kind: DiagramKind.curve,
        accent: const Color(0xFFFBBF24),
        caption: 'Flat early → Exponential inflection',
      );
    case 'mm-rule-of-72':
      return (
        kind: DiagramKind.curve,
        accent: const Color(0xFF34D399),
        caption: '72 ÷ Rate % = Doubling Time',
      );
    case 'mm-antifragility':
      return (
        kind: DiagramKind.curve,
        accent: const Color(0xFFF472B6),
        caption: 'Stressors feed upward adaptation',
      );
    case 'mm-pareto-80-20':
      return (
        kind: DiagramKind.split,
        accent: const Color(0xFFFBBF24),
        caption: '20% Vital Inputs → 80% Outcomes',
      );
    case 'mm-asymmetric-barbell':
      return (
        kind: DiagramKind.barbell,
        accent: const Color(0xFFA78BFA),
        caption: '90% Safe Core ↔ 10% Asymmetric Upside',
      );
    case 'mm-margin-of-safety':
      return (
        kind: DiagramKind.barbell,
        accent: const Color(0xFF34D399),
        caption: 'Load Capacity >> Expected Stress',
      );
    case 'mm-switching-costs':
      return (
        kind: DiagramKind.concentric,
        accent: const Color(0xFF60A5FA),
        caption: 'Core Value → Data → Habits → Moat',
      );
    case 'mm-circle-competence':
      return (
        kind: DiagramKind.concentric,
        accent: const Color(0xFF34D399),
        caption: 'Know the exact boundary of your edge',
      );
    case 'mm-first-principles':
      return (
        kind: DiagramKind.concentric,
        accent: const Color(0xFFFBBF24),
        caption: 'Strip assumptions down to core truth',
      );
    case 'mm-network-effects':
      return (
        kind: DiagramKind.curve,
        accent: const Color(0xFF38BDF8),
        caption: 'Nodes² → Exponential platform moat',
      );
    case 'mm-bayes-theorem':
      return (
        kind: DiagramKind.loop,
        accent: const Color(0xFF818CF8),
        caption: 'Prior Odds → New Evidence → Updated Belief',
      );
    case 'mm-mr-market':
      return (
        kind: DiagramKind.barbell,
        accent: const Color(0xFF34D399),
        caption: 'Emotional Price ↔ Intrinsic Business Value',
      );
    case 'mm-lollapalooza':
      return (
        kind: DiagramKind.concentric,
        accent: const Color(0xFFF472B6),
        caption: '3+ Forces Align → Non-linear Surge',
      );
    case 'mm-opportunity-cost':
      return (
        kind: DiagramKind.split,
        accent: const Color(0xFFFBBF24),
        caption: 'Chosen Bet vs. Next-Best Foregone',
      );
    case 'mm-regret-minimization':
      return (
        kind: DiagramKind.curve,
        accent: const Color(0xFFA78BFA),
        caption: 'Short-term Fear vs. Age-80 Clarity',
      );
    case 'mm-eisenhower-matrix':
      return (
        kind: DiagramKind.split,
        accent: const Color(0xFF38BDF8),
        caption: 'Important × Urgent → Q2 Wins',
      );
    case 'mm-conways-law':
      return (
        kind: DiagramKind.loop,
        accent: const Color(0xFF60A5FA),
        caption: 'Team Topology → Product Architecture',
      );
    case 'mm-survivorship-bias':
      return (
        kind: DiagramKind.split,
        accent: const Color(0xFFF87171),
        caption: 'Visible Winners vs. Silent Graveyard',
      );
    case 'mm-skin-in-the-game':
      return (
        kind: DiagramKind.barbell,
        accent: const Color(0xFFFBBF24),
        caption: 'Shared Upside ↔ Shared Downside',
      );
    case 'mm-loss-aversion':
    case 'mm-black-swan':
    case 'mm-mean-reversion':
      return (
        kind: DiagramKind.curve,
        accent: const Color(0xFFF87171),
        caption: 'Asymmetric Pain & Tail Reality',
      );
    case 'mm-anchoring-bias':
    case 'mm-availability-heuristic':
    case 'mm-social-proof':
    case 'mm-fundamental-attribution':
    case 'mm-steelmanning':
      return (
        kind: DiagramKind.split,
        accent: const Color(0xFFA78BFA),
        caption: 'Perception Bias vs. Objective Base Rate',
      );
    case 'mm-dunning-kruger':
    case 'mm-galls-law':
    case 'mm-brooks-law':
    case 'mm-bottleneck-toc':
      return (
        kind: DiagramKind.loop,
        accent: const Color(0xFF38BDF8),
        caption: 'System Evolution & Throughput Limits',
      );
    case 'mm-moats-porter':
    case 'mm-prisoners-dilemma':
    case 'mm-tragedy-commons':
    case 'mm-bikeshedding':
    case 'mm-two-way-doors':
      return (
        kind: DiagramKind.concentric,
        accent: const Color(0xFF34D399),
        caption: 'Incentives, Moats & Decision Speed',
      );
    case 'mm-second-order':
    case 'mm-inversion':
    case 'mm-base-rates':
    case 'mm-occams-razor':
      return (
        kind: DiagramKind.concentric,
        accent: const Color(0xFF818CF8),
        caption: 'Look beyond the obvious first layer',
      );
    case 'mm-goodharts-law':
    case 'mm-chestertons-fence':
    case 'mm-parkinsons-law':
    case 'mm-context-prompts':
      return (
        kind: DiagramKind.loop,
        accent: const Color(0xFF38BDF8),
        caption: 'Incentives & Constraints shape behavior',
      );
    case 'mm-hanlons-razor':
    case 'mm-map-territory':
    case 'mm-confirmation-bias':
    case 'mm-sunk-cost':
    case 'mm-attention-residue':
      return (
        kind: DiagramKind.split,
        accent: const Color(0xFF34D399),
        caption: 'Bias Filter • Objective Reality Check',
      );
    default:
      return (
        kind: DiagramKind.split,
        accent: const Color(0xFF818CF8),
        caption: 'Signal vs. Noise • Mental Lens',
      );
  }
}

/// Groups each mental model into a practical learning domain.
String modelDomainFor(String id) {
  switch (id) {
    case 'mm-rule-of-72':
    case 'mm-compounding-flywheel':
    case 'mm-margin-of-safety':
    case 'mm-asymmetric-barbell':
    case 'mm-mr-market':
    case 'mm-opportunity-cost':
    case 'mm-skin-in-the-game':
    case 'mm-sunk-cost':
    case 'mm-switching-costs':
    case 'mm-lollapalooza':
    case 'mm-loss-aversion':
    case 'mm-anchoring-bias':
    case 'mm-moats-porter':
    case 'mm-black-swan':
    case 'mm-mean-reversion':
      return 'Markets & Risk';
    case 'mm-network-effects':
    case 'mm-conways-law':
    case 'mm-context-prompts':
    case 'mm-goodharts-law':
    case 'mm-chestertons-fence':
    case 'mm-antifragility':
    case 'mm-first-principles':
    case 'mm-galls-law':
    case 'mm-bottleneck-toc':
    case 'mm-tragedy-commons':
      return 'Systems & AI';
    case 'mm-echo-clarify':
    case 'mm-hanlons-razor':
    case 'mm-eisenhower-matrix':
    case 'mm-parkinsons-law':
    case 'mm-attention-residue':
    case 'mm-feynman-technique':
    case 'mm-ooda-loop':
    case 'mm-fundamental-attribution':
    case 'mm-brooks-law':
    case 'mm-bikeshedding':
    case 'mm-two-way-doors':
    case 'mm-steelmanning':
      return 'Leadership';
    default:
      return 'Decision';
  }
}

/// Renders a live, interactive vector diagram for a mental model.
class ModelDiagram extends StatelessWidget {
  const ModelDiagram({
    super.key,
    required this.modelId,
    this.height = 170,
    this.sliderValue = 0.5,
    this.customCaption,
  });

  final String modelId;
  final double height;
  final double sliderValue;
  final String? customCaption;

  @override
  Widget build(BuildContext context) {
    final spec = diagramSpecFor(modelId);
    return Container(
      height: height,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: spec.accent.withOpacity(0.35)),
      ),
      child: Column(
        children: [
          Expanded(
            child: CustomPaint(
              painter: _ModelDiagramPainter(
                kind: spec.kind,
                accent: spec.accent,
                sliderValue: sliderValue.clamp(0.0, 1.0),
              ),
              child: const SizedBox.expand(),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            customCaption ?? spec.caption,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: spec.accent,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _ModelDiagramPainter extends CustomPainter {
  const _ModelDiagramPainter({
    required this.kind,
    required this.accent,
    required this.sliderValue,
  });

  final DiagramKind kind;
  final Color accent;
  final double sliderValue;

  @override
  void paint(Canvas canvas, Size size) {
    switch (kind) {
      case DiagramKind.loop:
        _paintLoop(canvas, size);
      case DiagramKind.curve:
        _paintCurve(canvas, size);
      case DiagramKind.barbell:
        _paintBarbell(canvas, size);
      case DiagramKind.concentric:
        _paintConcentric(canvas, size);
      case DiagramKind.split:
        _paintSplit(canvas, size);
    }
  }

  void _paintLoop(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) * 0.36;
    final activeNode = (sliderValue * 3.99).floor().clamp(0, 3);

    final ringPaint = Paint()
      ..color = accent.withOpacity(0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawCircle(center, radius, ringPaint);

    for (var i = 0; i < 4; i++) {
      final angle = -math.pi / 2 + (i * math.pi / 2);
      final pt = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      final isActive = i == activeNode;
      canvas.drawCircle(
        pt,
        isActive ? 16 : 10,
        Paint()..color = accent.withOpacity(isActive ? 0.35 : 0.16),
      );
      canvas.drawCircle(
        pt,
        isActive ? 8 : 5,
        Paint()..color = isActive ? Colors.white : accent,
      );
    }
  }

  void _paintCurve(Canvas canvas, Size size) {
    final axisPaint = Paint()
      ..color = Colors.white24
      ..strokeWidth = 1.5;
    final left = size.width * 0.12;
    final right = size.width * 0.88;
    final bottom = size.height * 0.85;
    final top = size.height * 0.12;

    canvas.drawLine(Offset(left, bottom), Offset(right, bottom), axisPaint);
    canvas.drawLine(Offset(left, bottom), Offset(left, top), axisPaint);

    final controlX = left + (right - left) * (0.75 - sliderValue * 0.42);
    final peakY = top + (bottom - top) * (0.45 - sliderValue * 0.4);

    final path = Path()
      ..moveTo(left, bottom - 6)
      ..quadraticBezierTo(controlX, bottom - 10, right, peakY);

    final curvePaint = Paint()
      ..color = accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, curvePaint);

    canvas.drawCircle(
      Offset(right, peakY),
      7,
      Paint()..color = Colors.white,
    );
  }

  void _paintBarbell(Canvas canvas, Size size) {
    final y = size.height / 2;
    final leftX = size.width * 0.24;
    final rightX = size.width * 0.76;

    canvas.drawLine(
      Offset(leftX, y),
      Offset(rightX, y),
      Paint()
        ..color = Colors.white38
        ..strokeWidth = 4,
    );

    final leftR = 18.0 + sliderValue * 18.0;
    final rightR = 26.0 - sliderValue * 14.0;

    canvas.drawCircle(
      Offset(leftX, y),
      leftR,
      Paint()..color = accent.withOpacity(0.28),
    );
    canvas.drawCircle(
      Offset(leftX, y),
      leftR,
      Paint()
        ..color = accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );

    canvas.drawCircle(
      Offset(rightX, y),
      rightR,
      Paint()..color = const Color(0xFFFCD34D).withOpacity(0.32),
    );
    canvas.drawCircle(
      Offset(rightX, y),
      rightR,
      Paint()
        ..color = const Color(0xFFFCD34D)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );
  }

  void _paintConcentric(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxR = math.min(size.width, size.height) * 0.44;
    final activeRing = (sliderValue * 2.99).floor().clamp(0, 2);
    for (var i = 3; i >= 1; i--) {
      final r = maxR * (i / 3);
      final isHighlighted = (3 - i) == activeRing;
      canvas.drawCircle(
        center,
        r,
        Paint()
          ..color = accent.withOpacity(isHighlighted ? 0.34 : 0.10),
      );
      canvas.drawCircle(
        center,
        r,
        Paint()
          ..color = isHighlighted ? Colors.white : accent.withOpacity(0.55)
          ..style = PaintingStyle.stroke
          ..strokeWidth = isHighlighted ? 2.6 : 1.6,
      );
    }
  }

  void _paintSplit(Canvas canvas, Size size) {
    final barW = size.width * 0.22;
    final leftX = size.width * 0.24;
    final rightX = size.width * 0.54;
    final bottom = size.height * 0.86;
    final maxH = size.height * 0.72;

    final leftH = maxH * (0.2 + (1 - sliderValue) * 0.45);
    final rightH = maxH * (0.45 + sliderValue * 0.52);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(leftX, bottom - leftH, barW, leftH),
        const Radius.circular(8),
      ),
      Paint()..color = Colors.white24,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(rightX, bottom - rightH, barW, rightH),
        const Radius.circular(8),
      ),
      Paint()..color = accent,
    );
  }

  @override
  bool shouldRepaint(covariant _ModelDiagramPainter oldDelegate) =>
      oldDelegate.kind != kind ||
      oldDelegate.accent != accent ||
      oldDelegate.sliderValue != sliderValue;
}
