import 'package:get/get.dart';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';

class AccountInfoController extends GetxController {
  var pickedFile = Rx<File?>(null);
  
  var username = ''.obs;

  @override
  void onInit() {
    super.onInit();
   
  }

  void updateImage(File file) {
    pickedFile.value = file;
  }




  
}
