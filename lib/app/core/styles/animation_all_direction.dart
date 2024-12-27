import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AnimationAllDirection extends StatefulWidget {
  final Widget child;
  final int delay;
  final double howFar;
  final Direction direction;
  final int after; // Specified in milliseconds

  AnimationAllDirection({
    required this.child,
    this.delay = 300,
    this.howFar = 350.0,
    this.direction = Direction.left,
    this.after = 0, // Default to no delay
  });

  @override
  _AnimationAllDirectionState createState() => _AnimationAllDirectionState();
}

enum Direction { right, left, up, down }

class _AnimationAllDirectionState extends State<AnimationAllDirection>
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

    Offset beginOffset;
    Offset endOffset = Offset.zero;

    switch (widget.direction) {
      case Direction.right:
        beginOffset = Offset(widget.howFar, 0);
        break;
      case Direction.left:
        beginOffset = Offset(-widget.howFar, 0);
        break;
      case Direction.up:
        beginOffset = Offset(0, -widget.howFar);
        break;
      case Direction.down:
        beginOffset = Offset(0, widget.howFar);
        break;
    }

    _animation = Tween<Offset>(
      begin: beginOffset,
      end: endOffset,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    // Start animation after the specified delay
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(milliseconds: widget.after), () {
        _controller.forward();
      });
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
