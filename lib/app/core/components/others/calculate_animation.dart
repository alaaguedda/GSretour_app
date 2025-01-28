import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class CalculateAnimation extends StatefulWidget {
  final String type;

  const CalculateAnimation({
    Key? key,
    required this.type, // Make it required
  }) : super(key: key);

  @override
  _CalculateAnimationState createState() => _CalculateAnimationState();
}

class _CalculateAnimationState extends State<CalculateAnimation> {
  late Timer _timer;
  final Random _random = Random();
  String _value = "000.0";

  @override
  void initState() {
    super.initState();
    // Start the animation timer
    _timer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      setState(() {
        _value = _generateRandomValue();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel(); // Stop the timer when the widget is disposed
    super.dispose();
  }

  String _generateRandomValue() {
    final int firstPart = _random.nextInt(1000); // Random number 0-999
    final int secondPart = _random.nextInt(10); // Random decimal 0-9
    return "${firstPart.toString().padLeft(3, '0')}.$secondPart";
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          _value,
          style: TextStyle(
            fontSize: 22.sp,
            fontFamily: FontsFamilyAssetsConstants.bold,
            color: MainColors.primaryColor,
          ),
        ),
        placeHolderText(
          text: widget.type,
          fontSize: 26.sp,
          fontFamily: FontsFamilyAssetsConstants.bold,
          color: MainColors.primaryColor,
        ),
      ],
    );
  }
}
