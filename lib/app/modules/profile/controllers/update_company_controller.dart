import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:path/path.dart';
import 'package:raynaa_app/app/models/category_model.dart';
import 'package:raynaa_app/app/models/company_detailed_model.dart';
import 'package:raynaa_app/app/models/company_model.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';
import 'package:raynaa_app/app/modules/home_page/views/google_map_view.dart';
import 'package:raynaa_app/app/providers/categories_provider.dart';
import 'package:raynaa_app/app/providers/company_detailed_provider.dart';
import 'package:raynaa_app/app/providers/company_provider.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';

class UpdateCompanyController extends GetxController {
  final CompanyDetailedController companyDetailedController = Get.find();

  // Controllers for text fields
  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController facebookController  = TextEditingController();
  final TextEditingController instagramController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController domainController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();

  Rx<CompanyDetailedModel?> availableUpdateDetails = CompanyDetailedModel().obs;

  RxBool onLoadingCompanyDetailed = false.obs;
  var reviews = <ReviewModel>[].obs;
  var allReviews = <ReviewModel>[].obs;

  // Form fields
  var currentStep = 0.obs;
  var logoImage = Rxn<File>();
  var companyId = RxnInt();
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

  // Loading states
  RxBool isLoadingCategories = false.obs;
  RxBool onLoadingUpdateCompany = false.obs;
  RxList<CategoryModel> availableCategories = <CategoryModel>[].obs;

  final ImagePicker _picker = ImagePicker();

  /////////////////////////////////
  Future<void> getUpdateCompanyDetails(int companyId, int rating) async {
    reviews.clear();

    onLoadingUpdateCompany(true);
    CompanyDetailedProvider()
        .fetchCompanyDetailedList(
      companyId: companyId,
      rating: rating,
      onLoading: () => onLoadingUpdateCompany(true),
      onFinal: () => onLoadingUpdateCompany(false),
    )
        .then((value) {
      if (value != null && value.companyDetailed != null) {
        availableUpdateDetails(value.companyDetailed);
        initializeFormData();
        // Initialize bookmark status
        print(
            ' this is the name :::::::::::: ${availableUpdateDetails.value!.name}');
        onLoadingUpdateCompany(false);
      }
    });
  }

////////////////////////////////
  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    // initializeFormData();
  }

  void initializeFormData() {
    var companyDetailedData = availableUpdateDetails.value;

    // Initialize text controllers with existing data if available
    companyNameController.text =
        companyDetailedData?.name ?? '';
    facebookController.text = 
        companyDetailedData?.facebookUsername ?? '';
    instagramController.text =
        companyDetailedData?.instagramUsername ?? '';
    descriptionController.text =
        companyDetailedData?.description ?? '';
    domainController.text =
        companyDetailedData?.domain ?? '';
    mobileController.text =
        companyDetailedData?.mobile ?? '';

    // Set values to observables for binding in the UI
    companyName.value = companyNameController.text;
    companyId.value = companyDetailedData?.companyId;
    categoryId.value = companyDetailedData?.categoryId;
    selectedCategoryId.value = companyDetailedData?.categoryId;
    description.value = descriptionController.text ?? '';
    domainText.value = domainController.text ?? '';
    facebookText.value = facebookController.text ?? '';
    instagramText.value = instagramController.text ?? '';
    mobileText.value = mobileController.text ?? '';
    location.value = companyDetailedData?.address ?? '';
    formattedAddress.value = companyDetailedData?.address ?? '';

    // Load any existing images if stored as file paths
    // selectedImages.assignAll(
    //   companyDetailedData?.pictures?.map((path) => File(path)) ?? [],
    // );

    // // Set logo image if a logo path is available
    // if (companyDetailedData?.logoPath != null &&
    //     companyDetailedData!.logoPath!.isNotEmpty) {
    //   logoImage.value = File(companyDetailedData.logoPath!);
    // }
  }

  // Fetch categories from the provider and handle loading state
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

  void updateCategory(int? selectedId) {
    if (selectedId != null) {
      selectedCategoryId.value = selectedId;
      categoryId.value = selectedId;
    } else {
      selectedCategoryId.value = null;
      categoryId.value = null;
    }
  }

  // Step increment and decrement functions
  void incrementStep() {
    if (currentStep.value <= 6) {
      currentStep.value++;
    }
  }

  void decrementStep() {
    if (currentStep.value > 0) {
      currentStep.value--;
    }
  }

  // Pick logo image from gallery
  Future<void> pickLogoImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      logoImage.value = File(pickedFile.path);
    }
  }

  // Select location using Google Map View
  Future<void> chooseLocation() async {
    final Map<String, dynamic>? locationResult =
        await Get.to(() => GoogleMapView());
    if (locationResult != null) {
      LatLng? chosenLocation = locationResult['location'];
      String? addressLocation = locationResult['address'];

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

  // Submit updated company details
  void updateCompany() {
    CompanyProvider()
        .UpdateCompany(
      onLoading: () => onLoadingUpdateCompany(true),
      onFinal: () => onLoadingUpdateCompany(false),
      companyId: companyId.value,
      categoryId: selectedCategoryId.value,
      companyName: companyName.value,
      address: formattedAddress.value,
      email: 'email@gmail.com',
      domain: domainText.value,
      facebook: facebookText.value,
      instagram: instagramText.value,
      mobile: mobileText.value,
      description: description.value,
      // image: logoImage.value,
      // pictures: selectedImages,
    )
        .then((value) {
      if (value) {
        print('Request sent successfully');
        showSuccessDialog();
      } else {
        print('Request failed');
      }
    });
  }

  // Show success dialog after successful update
  void showSuccessDialog() {
    Get.dialog(
      SubmitSuccessDialog(
        successText: 'Company Submitted Successfully. Wait for our approval.',
      ),
      barrierDismissible: false,
    );
  }

  @override
  void onClose() {
    // Dispose text controllers
    companyNameController.dispose();
    facebookController.dispose();
    instagramController.dispose();
    descriptionController.dispose();
    domainController.dispose();
    mobileController.dispose();
    super.onClose();
  }
}
