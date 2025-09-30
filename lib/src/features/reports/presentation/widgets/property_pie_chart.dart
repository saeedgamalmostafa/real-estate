part of '../imports/presentation_imports.dart';

class PropertyPieChart extends StatelessWidget {
  const PropertyPieChart({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: PieChartPainter(),
      child: Container(),
    );
  }
}

class PieChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.35;

    // Define pie chart segments
    final segments = [
      {'percentage': 0.35, 'color': Colors.blue},
      {'percentage': 0.25, 'color': Colors.orange},
      {'percentage': 0.20, 'color': Colors.green},
      {'percentage': 0.20, 'color': Colors.purple},
    ];

    double startAngle = -pi / 2;

    for (final segment in segments) {
      final sweepAngle = 2 * pi * (segment['percentage'] as double);
      final paint = Paint()
        ..color = segment['color'] as Color
        ..style = PaintingStyle.fill;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        true,
        paint,
      );

      startAngle += sweepAngle;
    }

    // Draw white circle in center to create donut effect
    final centerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius * 0.5, centerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
