import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/modules/A%20renter/renter_main_page.dart';
import 'package:raynaa_app/app/modules/sign_in/views/choose_account_type_view.dart';
import 'package:raynaa_app/app/controllers/user_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/main_page.dart';

class EmptyPage extends StatelessWidget {
  final UserController userController =
      Get.find<UserController>(); 

  EmptyPage({super.key}) {
    userController.fetchUser(); 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Obx(() {
          if (userController.isLoadingUser.value) {
            return  WaitAnimation();
          } else {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (userController.role.value == "driver") {
                Get.off(() => MainPage());
              } else if (userController.role.value == "renter") {
                Get.off(() => RenterMainPage());
              } else {
                Get.off(() => ChooseAccountTypeView());
              }
            });

            return Container(); // ✅ Always return a widget
          }
        }),
      ),
    );
  }
}
