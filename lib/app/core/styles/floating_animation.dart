library floating_animation;

import 'package:flutter/material.dart';

class FloatingAnimation extends StatefulWidget {
  final Widget child;
  final double floatRange; // Range of up-and-down movement
  final Duration duration; // Duration of the animation

  const FloatingAnimation({
    Key? key,
    required this.child,
    this.floatRange = 10.0,
    this.duration = const Duration(milliseconds: 1000),
  }) : super(key: key);

  @override
  _FloatingAnimationState createState() => _FloatingAnimationState();
}

class _FloatingAnimationState extends State<FloatingAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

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

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, -_animation.value + widget.floatRange / 2),
          child: widget.child,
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
