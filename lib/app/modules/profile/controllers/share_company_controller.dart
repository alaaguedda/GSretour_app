import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'package:raynaa_app/app/core/styles/http_client_service.dart';
import 'package:raynaa_app/app/models/category_model.dart';
import 'package:raynaa_app/app/models/company_model.dart';
import 'package:raynaa_app/app/modules/home_page/views/google_map_view.dart';
import 'package:raynaa_app/app/providers/categories_provider.dart';
import 'package:raynaa_app/app/providers/company_provider.dart';

class ShareCompanyController extends GetxController {
  // Observable variables to store form data
  final ImagePicker _picker = ImagePicker();
  var logoImage = Rxn<File>();
  var selectedImages = <File>[].obs;
  var companyName = ''.obs;
  var categoryId = RxnInt();
  var description = RxnString();
  var domainText = RxnString();
  var facebookText = RxnString();
  var instagramText = RxnString();
  var mobileText = RxnString();
  var location = ''.obs;
  var latitude = ''.obs;
  var longitude = ''.obs;
  var selectedCategoryId = RxnInt();
  var formattedAddress = ''.obs;

  // List to store categories

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  Future<void> pickLogoImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      logoImage.value = File(pickedFile.path);
    }
  }

  Future<void> chooseLocation() async {
    // Navigate to the map view and await for selected location
    final Map<String, dynamic>? locationResult =
        await Get.to(() => GoogleMapView());
    if (locationResult != null) {
      LatLng? chosenLocation = locationResult['location'];
      String? addressLocation = locationResult['address'];

      // If a location is chosen, update the location variables
      if (chosenLocation != null) {
        latitude.value = chosenLocation.latitude.toString();
        longitude.value = chosenLocation.longitude.toString();
        location.value = 'Lat: ${latitude.value}, Lon: ${longitude.value}';
        if (addressLocation != null) {
          formattedAddress.value = addressLocation;
        }
      }
    }
  }

  RxBool isLoadingCategories = false.obs;
  RxList<CategoryModel> availableCategories = <CategoryModel>[].obs;

  void fetchCategories() async {
    isLoadingCategories(true);
    try {
      CategoryList? fetchedCategoryList =
          await CategoryProvider().fetchCategoryList(
        onLoading: () => isLoadingCategories(true),
        onFinal: () => isLoadingCategories(false),
      );
      if (fetchedCategoryList != null &&
          fetchedCategoryList.categoryItems != null) {
        availableCategories.assignAll(fetchedCategoryList.categoryItems!);
      } else {
        print('No categories fetched');
      }
    } catch (error) {
      print('Error fetching categories: $error');
    } finally {
      isLoadingCategories(false);
    }
  }

  void updateCategory(int newCategoryId) {
    selectedCategoryId.value = newCategoryId;
  }

  RxBool onLoadingSubmitCompany = false.obs;
  void submitCompany() {
    // Check if domainText is empty, and if so, set it to an empty string
    String domainToSubmit;
    if (domainText.value == null || domainText.value!.isEmpty) {
      domainToSubmit = '';
    } else {
      domainToSubmit = domainText.value!;
    }

    CompanyProvider()
        .submitCompany(
            onLoading: () => onLoadingSubmitCompany(true),
            onFinal: () => onLoadingSubmitCompany(false),
            categoryId: selectedCategoryId.value,
            companyName: companyName.value,
            address: formattedAddress.value,
            email: 'email@gmail.com',
            domain: domainToSubmit,
            facebook: facebookText.value,
            instagram: instagramText.value,
            mobile: mobileText.value,
            description: description.value,
            image: logoImage.value,
            pictures: selectedImages)
        .then((value) {
      if (value) {
        print('request sent success');
        showSuccessDialog();
      } else {
        print('request not sent');
        print('$domainToSubmit');
      }
    });
  }

  void showSuccessDialog() {
    Get.dialog(
      SubmitSuccessDialog(
        successText: 'Company Submitted Successfully Wait For Our Approval',
      ),
      barrierDismissible: false,
    );
  }
}
