import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';

class HomeController extends GetxController {
  
  final RxBool isReminderVisible = true.obs;
  @override
  void onInit() {
    super.onInit();
   
  }
}
