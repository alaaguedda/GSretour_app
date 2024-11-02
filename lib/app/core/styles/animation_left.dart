import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LeftAnimation extends StatefulWidget {
  final Widget child;
  final int delay;

  LeftAnimation({required this.child, this.delay = 300});

  @override
  _LeftAnimationState createState() => _LeftAnimationState();
}

class _LeftAnimationState extends State<LeftAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(milliseconds: widget.delay),
      vsync: this,
    );

    _animation = Tween<Offset>(
      begin: Offset(-350, 0), // Start far to the left
      end: Offset(0, 0), // End at the original position
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: _animation.value,
          child: widget.child,
        );
      },
    );
  }
}
