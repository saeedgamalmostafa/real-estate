part of '../imports/presentation_imports.dart';

class SalesBarChart extends StatelessWidget {
  const SalesBarChart({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: BarChartPainter(),
      child: Container(),
    );
  }
}

class BarChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Sample data for 4 months with 3 bars each
    final months = 4;
    final barsPerMonth = 3;
    final barWidth = size.width / (months * (barsPerMonth + 1));
    final spacing = barWidth * 0.3;

    final colors = [Colors.blue, Colors.orange, Colors.green];
    
    // Heights for each bar (normalized to 0-1)
    final data = [
      [0.6, 0.4, 0.5], // Month 1
      [0.7, 0.5, 0.6], // Month 2
      [0.8, 0.6, 0.7], // Month 3
      [0.9, 0.7, 0.8], // Month 4
    ];

    for (int month = 0; month < months; month++) {
      for (int bar = 0; bar < barsPerMonth; bar++) {
        final x = month * (barWidth * (barsPerMonth + 1)) + bar * barWidth + spacing;
        final height = size.height * data[month][bar];
        final y = size.height - height;

        final paint = Paint()
          ..color = colors[bar]
          ..style = PaintingStyle.fill;

        final rect = RRect.fromRectAndRadius(
          Rect.fromLTWH(x, y, barWidth - spacing, height),
          Radius.circular(4),
        );

        canvas.drawRRect(rect, paint);
      }
    }

    // Draw month labels
    final textPainter = TextPainter(
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.center,
    );

    final monthLabels = ['صفر', 'صفر', 'صفر', 'صفر'];
    for (int i = 0; i < monthLabels.length; i++) {
      textPainter.text = TextSpan(
        text: monthLabels[i],
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 10,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          i * (barWidth * (barsPerMonth + 1)) + (barWidth * barsPerMonth / 2) - textPainter.width / 2,
          size.height + 5,
        ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
