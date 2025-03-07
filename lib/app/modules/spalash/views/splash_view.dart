import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/modules/A%20driver/profile/controllers/driver_user_controller.dart';
import 'package:raynaa_app/app/controllers/user_controller.dart';
import '../../../core/components/others/splash_component.dart';



class SplashView extends StatelessWidget {
  final UserController userController =
      Get.find<UserController>();
   SplashView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    userController.fetchUser();
    return Scaffold(
      body: SplashComponent(
        // Your logo SVG path
      ),
    );
  }
}
