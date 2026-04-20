import 'dart:math';
import 'package:flutter/material.dart';

class StrobeDisplay extends StatefulWidget {
  final double cents;

  const StrobeDisplay({super.key, required this.cents});

  @override
  State<StrobeDisplay> createState() => _StrobeDisplayState();
}

class _StrobeDisplayState extends State<StrobeDisplay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  double _rotationAngle = 0.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..addListener(_onTick);
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTick() {
    final speed = widget.cents.abs().clamp(0, 50) / 50.0;
    final direction = widget.cents >= 0 ? 1.0 : -1.0;

    if (widget.cents.abs() <= 1.0) {
      return;
    }

    setState(() {
      _rotationAngle += direction * speed * 4.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 220,
          height: 220,
          child: CustomPaint(
            painter: _StrobePainter(
              rotationAngle: _rotationAngle,
              isDark: isDark,
              cents: widget.cents,
            ),
          ),
        ),
        const SizedBox(height: 8),
        if (widget.cents.abs() <= 1.0)
          Text(
            '● IN TUNE',
            style: TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          )
        else if (widget.cents > 0)
          Text(
            '▲ SHARP',
            style: TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          )
        else
          Text(
            '▼ FLAT',
            style: TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
      ],
    );
  }
}

class _StrobePainter extends CustomPainter {
  final double rotationAngle;
  final bool isDark;
  final double cents;

  _StrobePainter({
    required this.rotationAngle,
    required this.isDark,
    required this.cents,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 10;

    final bgColor = isDark ? const Color(0xFF1E1E1E) : const Color(0xFFF0F0F0);
    final stripeColor1 = isDark ? Colors.white : Colors.black;
    final stripeColor2 = bgColor;

    canvas.drawCircle(center, radius, Paint()..color = bgColor);

    final numStripes = 24;
    final angleStep = 2 * pi / numStripes;

    for (int i = 0; i < numStripes; i++) {
      final startAngle = rotationAngle * pi / 180 + i * angleStep;
      final sweepAngle = angleStep / 2;

      final paint = Paint()
        ..color = i.isEven ? stripeColor1 : stripeColor2
        ..style = PaintingStyle.stroke
        ..strokeWidth = radius * 0.3;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius * 0.65),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
    }

    final innerRadius = radius * 0.35;
    final inTune = cents.abs() <= 5.0;
    final innerPaint = Paint()
      ..color = inTune
          ? Colors.green.withValues(alpha: 0.3)
          : Colors.orange.withValues(alpha: 0.2)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, innerRadius, innerPaint);

    final borderPaint = Paint()
      ..color = isDark ? Colors.white24 : Colors.black12
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(center, radius, borderPaint);
    canvas.drawCircle(center, innerRadius, borderPaint);
  }

  @override
  bool shouldRepaint(_StrobePainter oldDelegate) {
    return oldDelegate.rotationAngle != rotationAngle ||
        oldDelegate.cents != cents;
  }
}
