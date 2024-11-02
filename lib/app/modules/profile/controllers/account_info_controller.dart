import 'package:get/get.dart';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';

class AccountInfoController extends GetxController {
  var pickedFile = Rx<File?>(null);
  var googleProfileImageUrl = ''.obs;
  var username = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadGoogleProfileInfo();
  }

  void updateImage(File file) {
    pickedFile.value = file;
  }

 void _loadGoogleProfileInfo() async {
  User? user = FirebaseAuth.instance.currentUser;
  if (user != null) {
    // Load Google profile image
    if (user.photoURL != null) {
      googleProfileImageUrl.value = user.photoURL!;
    }

    // Load username (default to display name or email)
    username.value = user.displayName ?? StringAssetsConstants.enterYourName;
  }
}


  void updateUsername(String newUsername) {
    username.value = newUsername; // Update the username
  }
}
