import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class WaitAnimation extends StatefulWidget {
  final Color? color;
   WaitAnimation({Key? key,this.color = MainColors.primaryColor}) : super(key: key);

  @override
  _WaitAnimationState createState() => _WaitAnimationState();
}

class _WaitAnimationState extends State<WaitAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Animation<double>> _animations = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
    )..repeat();

    // Initialize animations for each of the 4 lines
    for (int i = 0; i < 4; i++) {
      _animations.add(Tween<double>(begin: 8.h, end: 20.h).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            i * 0.2,
            1.0,
            curve: Curves.easeInOut,
          ),
        ),
      ));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          4,
          (index) => AnimatedBuilder(
            animation: _animations[index],
            builder: (context, child) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: Container(
                  width: 6.w,
                  height: _animations[index].value,
                  decoration: BoxDecoration(
                    color: widget.color,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
