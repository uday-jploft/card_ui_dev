import 'package:flutter/material.dart';

class CardPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Draw geometric patterns
    final path = Path();

    // Diagonal lines pattern
    for (double i = -size.height; i < size.width + size.height; i += 20) {
      path.moveTo(i, 0);
      path.lineTo(i + size.height, size.height);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}