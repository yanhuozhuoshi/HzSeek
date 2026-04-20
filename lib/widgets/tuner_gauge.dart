import 'dart:math';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class TunerGauge extends StatelessWidget {
  final double cents;
  final String noteName;
  final double frequency;
  final String stringLabel;

  const TunerGauge({
    super.key,
    required this.cents,
    required this.noteName,
    required this.frequency,
    required this.stringLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final s = S.of(context)!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          stringLabel,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          noteName,
          style: theme.textTheme.displayLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: _getNoteColor(theme, cents),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          frequency > 0
              ? s.hzDisplay(frequency.toStringAsFixed(1))
              : s.noSignal,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: 280,
          height: 160,
          child: CustomPaint(
            painter: _GaugePainter(
              cents: cents,
              isDark: isDark,
              accentColor: theme.colorScheme.primary,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          s.centsDisplay('${cents > 0 ? '+' : ''}${cents.toStringAsFixed(1)}'),
          style: theme.textTheme.titleMedium?.copyWith(
            color: _getNoteColor(theme, cents),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Color _getNoteColor(ThemeData theme, double cents) {
    final absCents = cents.abs();
    if (absCents <= 5) return Colors.green;
    if (absCents <= 15) return Colors.orange;
    return theme.colorScheme.error;
  }
}

class _GaugePainter extends CustomPainter {
  final double cents;
  final bool isDark;
  final Color accentColor;

  _GaugePainter({
    required this.cents,
    required this.isDark,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.85);
    final radius = size.width * 0.42;

    final bgColor = isDark ? const Color(0xFF1E1E1E) : const Color(0xFFF5F5F5);
    final tickColor = isDark ? Colors.white54 : Colors.black38;
    final majorTickColor = isDark ? Colors.white : Colors.black87;

    final bgPaint = Paint()..color = bgColor;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      pi,
      pi,
      false,
      bgPaint..style = PaintingStyle.stroke..strokeWidth = 30..color = bgColor.withValues(alpha: 0.3),
    );

    final greenPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 30
      ..color = Colors.green.withValues(alpha: 0.3);
    final greenStartAngle = pi + (pi * 45 / 50);
    final greenSweepAngle = pi * 10 / 50;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      greenStartAngle,
      greenSweepAngle,
      false,
      greenPaint,
    );

    for (int c = -50; c <= 50; c += 5) {
      final angle = pi + (pi * (c + 50) / 100);
      final isMajor = c % 10 == 0;
      final isGreen = c.abs() <= 5;

      final innerR = radius - (isMajor ? 18 : 12);
      final outerR = radius + 15;

      final x1 = center.dx + innerR * cos(angle);
      final y1 = center.dy + innerR * sin(angle);
      final x2 = center.dx + outerR * cos(angle);
      final y2 = center.dy + outerR * sin(angle);

      final tickPaint = Paint()
        ..color = isGreen
            ? Colors.green
            : (isMajor ? majorTickColor : tickColor)
        ..strokeWidth = isMajor ? 2.5 : 1.0
        ..style = PaintingStyle.stroke;

      canvas.drawLine(Offset(x1, y1), Offset(x2, y2), tickPaint);

      if (isMajor && c.abs() <= 50) {
        final labelR = radius + 28;
        final lx = center.dx + labelR * cos(angle);
        final ly = center.dy + labelR * sin(angle);

        final textPainter = TextPainter(
          text: TextSpan(
            text: '${c.abs()}',
            style: TextStyle(
              color: tickColor,
              fontSize: 10,
            ),
          ),
          textDirection: TextDirection.ltr,
        );
        textPainter.layout();
        textPainter.paint(canvas, Offset(lx - textPainter.width / 2, ly - textPainter.height / 2));
      }
    }

    final clampedCents = cents.clamp(-50.0, 50.0);
    final needleAngle = pi + (pi * (clampedCents + 50) / 100);

    final needleLength = radius - 5;
    final needlePaint = Paint()
      ..color = accentColor
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final nx = center.dx + needleLength * cos(needleAngle);
    final ny = center.dy + needleLength * sin(needleAngle);
    canvas.drawLine(center, Offset(nx, ny), needlePaint);

    final dotPaint = Paint()..color = accentColor;
    canvas.drawCircle(center, 6, dotPaint);

    final dotBorder = Paint()
      ..color = isDark ? Colors.white : Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawCircle(center, 6, dotBorder);
  }

  @override
  bool shouldRepaint(_GaugePainter oldDelegate) {
    return oldDelegate.cents != cents;
  }
}
