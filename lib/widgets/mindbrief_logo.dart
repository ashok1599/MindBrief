import 'package:flutter/material.dart';

/// Bespoke vector emblem for MindBrief: folded editorial card + amber spark.
class MindBriefLogo extends StatelessWidget {
  const MindBriefLogo({
    super.key,
    this.size = 84,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1E1B4B), Color(0xFF09090B)],
        ),
        borderRadius: BorderRadius.circular(size * 0.28),
        border: Border.all(
          color: const Color(0xFFFBBF24).withOpacity(0.55),
          width: 1.6,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFBBF24).withOpacity(0.24),
            blurRadius: size * 0.36,
            spreadRadius: 1,
          ),
        ],
      ),
      child: CustomPaint(
        painter: _MindBriefLogoPainter(),
      ),
    );
  }
}

class _MindBriefLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Editorial card body
    final cardRect = RRect.fromRectAndCorners(
      Rect.fromLTWH(w * 0.22, h * 0.18, w * 0.56, h * 0.64),
      topLeft: Radius.circular(w * 0.08),
      bottomLeft: Radius.circular(w * 0.08),
      bottomRight: Radius.circular(w * 0.08),
      topRight: Radius.circular(w * 0.02),
    );
    canvas.drawRRect(
      cardRect,
      Paint()
        ..color = Colors.white.withOpacity(0.1)
        ..style = PaintingStyle.fill,
    );
    canvas.drawRRect(
      cardRect,
      Paint()
        ..color = Colors.white.withOpacity(0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );

    // Folded top-right corner accent
    final fold = Path()
      ..moveTo(w * 0.63, h * 0.18)
      ..lineTo(w * 0.78, h * 0.33)
      ..lineTo(w * 0.63, h * 0.33)
      ..close();
    canvas.drawPath(
      fold,
      Paint()..color = const Color(0xFFA5B4FC).withOpacity(0.75),
    );

    // Glowing amber-gold lightning spark
    final spark = Path()
      ..moveTo(w * 0.53, h * 0.30)
      ..lineTo(w * 0.38, h * 0.53)
      ..lineTo(w * 0.49, h * 0.53)
      ..lineTo(w * 0.45, h * 0.72)
      ..lineTo(w * 0.63, h * 0.47)
      ..lineTo(w * 0.51, h * 0.47)
      ..close();

    canvas.drawPath(
      spark,
      Paint()
        ..color = const Color(0xFFFBBF24)
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
