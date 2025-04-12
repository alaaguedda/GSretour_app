import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TypingText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final Duration duration;

  TypingText({
    Key? key,
    required this.text,
    required this.style,
    this.duration = const Duration(milliseconds: 100),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Initialize the controller with the text and duration
    final TypingTextController controller = Get.put(
      TypingTextController(text: text, duration: duration),
      tag: text, // Ensure uniqueness in case of multiple TypingText instances
    );

    return Obx(() {
      return Text(
        textAlign: TextAlign.center, // Center text horizontally

        maxLines: 2,
        controller.visibleText.value,
        style: style,
      );
    });
  }
}

class TypingTextController extends GetxController
    with SingleGetTickerProviderMixin {
  late AnimationController animationController;
  late Animation<int> typingAnimation;
  var visibleText = ''.obs;

  final String text;
  final Duration duration;

  TypingTextController({required this.text, required this.duration});

  @override
  void onInit() {
    super.onInit();

    animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: text.length * duration.inMilliseconds),
    );

    typingAnimation = StepTween(
      begin: 0,
      end: text.length,
    ).animate(
        CurvedAnimation(parent: animationController, curve: Curves.linear))
      ..addListener(() {
        visibleText.value = text.substring(0, typingAnimation.value);
      });

    animationController.forward();
  }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }
}
