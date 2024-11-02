import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/models/company_detailed_model.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/company_controller.dart';

class HomeController extends GetxController {
  final CompanyController companyController = Get.put(CompanyController());
  final CompanyDetailedController companyDetailedController = Get.put(CompanyDetailedController());

  @override
  void onInit() {
    super.onInit();
    companyDetailedController.reviews.clear(); // Clear reviews on home page init
  }
}
