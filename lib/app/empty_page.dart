import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/modules/A%20renter/renter_main_page.dart';
import 'package:raynaa_app/app/modules/sign_in/views/choose_account_type_view.dart';
import 'package:raynaa_app/app/user_controller.dart';
import 'package:raynaa_app/main_page.dart';

class EmptyPage extends StatelessWidget {
  final UserController userController = Get.put(UserController());

  EmptyPage({super.key});

  @override
  Widget build(BuildContext context) {
    userController.fetchUser();

    return Scaffold(
      body: Center(
        child: Obx(() {
          if (userController.isLoadingUser.value) {
            return const CircularProgressIndicator();
          } else {
            Future.microtask(() {
              if (userController.role.value == "driver") {
                Get.off(() => MainPage());
              } else if (userController.role.value == "renter") {
                Get.off(() => RenterMainPage());
              } else if (userController.role.value == null) {
                Get.off(() => ChooseAccountTypeView());
              }
            });

            return Container(); // Always return a widget
          }
        }),
      ),
    );
  }
}
