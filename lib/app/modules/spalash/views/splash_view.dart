import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import '../../../core/components/others/splash_component.dart';



class SplashView extends StatelessWidget {
  const SplashView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SplashComponent(
        background: ImagesConstants.background, // Your background SVG path
        logo: IconsConstatns.splash, // Your logo SVG path
      ),
    );
  }
}
