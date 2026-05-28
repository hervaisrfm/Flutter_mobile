import 'dart:math';
import 'package:flutter/material.dart';

class CircularProgressIndicatorCustom extends StatelessWidget {
  final double progression; // 0.0 à 1.0
  final double size;
  final double strokeWidth;
  final Color color;
  final Color backgroundColor;
  final Widget? child;

  const CircularProgressIndicatorCustom({
    super.key,
    required this.progression,
    this.size = 200,
    this.strokeWidth = 12,
    required this.color,
    this.backgroundColor = Colors.grey,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _CircularProgressPainter(
              progression: progression,
              strokeWidth: strokeWidth,
              backgroundColor: backgroundColor,
              color: color,
            ),
          ),
          if (child != null) child!,
        ],
      ),
    );
  }
}

class _CircularProgressPainter extends CustomPainter {
  final double progression;
  final double strokeWidth;
  final Color backgroundColor;
  final Color color;

  _CircularProgressPainter({
    required this.progression,
    required this.strokeWidth,
    required this.backgroundColor,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width / 2, size.height / 2) - strokeWidth / 2;
    
    // Cercle de fond
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;
    
    canvas.drawCircle(center, radius, backgroundPaint);
    
    // Cercle de progression
    final progressPaint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    
    const startAngle = -pi / 2;
    final sweepAngle = 2 * pi * progression;
    
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _CircularProgressPainter oldDelegate) {
    return oldDelegate.progression != progression ||
        oldDelegate.color != color;
  }
}