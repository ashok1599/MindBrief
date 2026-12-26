import 'package:flutter/material.dart';

/// Displays the crisp MindBrief brand emblem from bundled assets.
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
        borderRadius: BorderRadius.circular(size * 0.24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFBBF24).withOpacity(0.22),
            blurRadius: size * 0.34,
            spreadRadius: 1,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.24),
        child: Image.asset(
          'assets/images/mindbrief_logo.png',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
