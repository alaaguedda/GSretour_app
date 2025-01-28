import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class RaynaaWaitAnimation extends StatefulWidget {
  final double size;

  const RaynaaWaitAnimation({
    Key? key,
    this.size = 100.0,
  }) : super(key: key);

  @override
  _WaitAnimationState createState() => _WaitAnimationState();
}

class _WaitAnimationState extends State<RaynaaWaitAnimation>
    with TickerProviderStateMixin {
  late AnimationController _circlePulseController;
  late AnimationController _rotationController;
  late Animation<double> _circlePulseAnimation;

  @override
  void initState() {
    super.initState();

    // Animation for pulsing circles
    _circlePulseController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _circlePulseAnimation = Tween<double>(begin: 1.0, end: 1.5).animate(
      CurvedAnimation(
        parent: _circlePulseController,
        curve: Curves.easeInOut,
      ),
    );

    // Animation for rotating gradient ring
    _rotationController = AnimationController(
      duration: Duration(seconds: 4),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _circlePulseController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Pulsing background circles
          AnimatedBuilder(
            animation: _circlePulseController,
            builder: (context, child) {
              return Transform.scale(
                scale: _circlePulseAnimation.value,
                child: Container(
                  width: widget.size * 0.6,
                  height: widget.size * 0.6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: MainColors.blackColor.withOpacity(0.8),
                  ),
                ),
              );
            },
          ),
          AnimatedBuilder(
            animation: _circlePulseController,
            builder: (context, child) {
              return Transform.scale(
                scale: _circlePulseAnimation.value * 0.8,
                child: Container(
                  width: widget.size * 0.8,
                  height: widget.size * 0.8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: MainColors.blackColor,
                  ),
                ),
              );
            },
          ),

          // Rotating gradient ring
          AnimatedBuilder(
            animation: _rotationController,
            builder: (context, child) {
              return Transform.rotate(
                angle: _rotationController.value * 2 * 3.14159,
                child: CustomPaint(
                  size: Size(widget.size * 0.9, widget.size * 0.9),
                  painter: GradientRingPainter(
                    colors: [
                      MainColors.primaryColor.withOpacity(0.1),
                      MainColors.primaryColor.withOpacity(0.9),
                    ],
                  ),
                ),
              );
            },
          ),

          // Center Star Icon (Replacing the dot with a star)
          Icon(
            Icons.star, // Use star icon here
            color: MainColors.primaryColor,
            size: widget.size * 0.4, // Adjust size of the star
          ),
        ],
      ),
    );
  }
}

class GradientRingPainter extends CustomPainter {
  final List<Color> colors;

  GradientRingPainter({required this.colors});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = SweepGradient(
        colors: colors,
        startAngle: 0.0,
        endAngle: 2 * 3.14159,
      ).createShader(Rect.fromCircle(
        center: Offset(size.width / 2, size.height / 2),
        radius: size.width / 2,
      ))
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.1;

    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width / 2,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
