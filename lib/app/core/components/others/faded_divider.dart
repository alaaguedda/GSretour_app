import 'package:flutter/material.dart';

class FadedDivider extends StatelessWidget {
  final Color color;
  final double thickness;
  final double width;

  const FadedDivider({
    Key? key,
    this.color = Colors.black,
    this.thickness = 2.0,
    this.width = double.infinity,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, thickness),
      painter: _FadedDividerPainter(color: color, thickness: thickness),
    );
  }
}

class _FadedDividerPainter extends CustomPainter {
  final Color color;
  final double thickness;

  _FadedDividerPainter({required this.color, required this.thickness});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..shader = LinearGradient(
        colors: [
          color.withOpacity(0.0), // Fully transparent at the edges
          color.withOpacity(0.5), // Mid-opacity
          color,                 // Full color in the center
          color.withOpacity(0.5), // Mid-opacity again
          color.withOpacity(0.0), // Fully transparent at the edges
        ],
        stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(
      Rect.fromLTWH(0, (size.height - thickness) / 2, size.width, thickness),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
