library floating_animation;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FloatingAnimation extends StatefulWidget {
  final Widget child;
  final double floatRange;
  final Duration duration;
  final Color shadowColor;
  final double floorPosition;
  final bool showShadow;

  const FloatingAnimation({
    Key? key,
    required this.child,
    this.floatRange = 10.0,
    this.duration = const Duration(milliseconds: 1000),
    this.shadowColor = Colors.black26,
    this.floorPosition = 20.0,
    this.showShadow = true,
  }) : super(key: key);

  @override
  _FloatingAnimationState createState() => _FloatingAnimationState();
}

class _FloatingAnimationState extends State<FloatingAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  // Constants for floor shadow
  final double _minShadowWidth = 20.0.w;
  final double _maxShadowWidth = 40.0.w;
  final double _shadowHeight = 1.h;
  final double _shadowBottomPadding = 6.h;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat(reverse: true);

    _animation = Tween<double>(
      begin: 0,
      end: widget.floatRange,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  double _getCurrentShadowWidth() {
    double progress = _animation.value / widget.floatRange;
    return _maxShadowWidth - (_maxShadowWidth - _minShadowWidth) * progress;
  }

  double _getCurrentOpacity() {
    double progress = _animation.value / widget.floatRange;
    return 0.7 - (0.4 * progress);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final currentWidth = _getCurrentShadowWidth();
        final currentOpacity = _getCurrentOpacity();

        return Container(
          // Container height adjusts based on showShadow
          height: widget.showShadow 
              ? null  // Let content determine height when shadow is shown
              : null, // Let content determine height when no shadow
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none, // Allow child to overflow
            children: [
              if (widget.showShadow)
                Positioned(
                  bottom: _shadowBottomPadding,
                  child: Container(
                    width: currentWidth * 1.2,
                    height: _shadowHeight * 2,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(_shadowHeight),
                      boxShadow: [
                        BoxShadow(
                          color: widget.shadowColor.withOpacity(currentOpacity * 0.3),
                          blurRadius: 6,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  ),
                ),

              Transform.translate(
                offset: Offset(
                  0, 
                  -_animation.value - (widget.showShadow ? widget.floorPosition : 0)
                ),
                child: widget.child,
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}