import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/truck_model.dart';
import 'package:raynaa_app/app/providers/A%20driver/truck_provider.dart';
import 'package:raynaa_app/app/controllers/user_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/main_page.dart';

class TruckController extends GetxController {
  late UserController userController;
    Rx<TruckModel?> currentTruck = Rx<TruckModel?>(null);


  @override
  void onReady() {
    super.onReady();
    userController = Get.find<UserController>(); // Safe here
    print("TruckController: UserController is initialized");
  }

/////////////////////////// FETCH TRUCK /////////////////////

////////////////// FETCH TRIP DETAILS /////////////////
  RxBool onLoadingtruck = false.obs;
  Rx<TruckModel?> currenttruck = Rx<TruckModel?>(null);

  Future<void> fetchtruck() async {
    try {
      onLoadingtruck.value = true; // Start loading
      print('Fetching Truck data...');

      final fetchedtruck = await TruckProvider().fetchTruck(
        onLoading: () {
          onLoadingtruck(true);
        },
        onFinal: () {
          onLoadingtruck(false);
          print('Truck data fetch process completed.');
        },
      );

      if (fetchedtruck != null) {
        print('✅ Truck data fetched successfully: $fetchedtruck');

        currentTruck.value = fetchedtruck;
        print('✅ Updated currenttruck: ${currentTruck.value}');
      } else {
        print('⚠️ No trip data received from API.');
      }
    } catch (error, stackTrace) {
      print('❌ Error fetching trip: $error');
      print('📌 Stack trace: $stackTrace');
    } finally {
      onLoadingtruck.value = false; // End loading
    }
  }

///////////////////
  var currentPageCategories = 1;
  RxBool onLoadingcategories = false.obs;
  ScrollController categoriesScrollController = ScrollController();

  void CategoryScroll() {
    categoriesScrollController.addListener(() {
      double maxScroll = categoriesScrollController.position.maxScrollExtent;
      if (categoriesScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingcategories()) {
          if (currentPageCategories <
              (fetchedCategoryList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageCategories');
            print(
                'this is meta lastPage: ${fetchedCategoryList()?.meta?.lastPage}');
            currentPageCategories++;
            fetchcategories();
          }
        }
      }
    });
  }

  var chosenCategoryName = RxnString();

  Rx<PaginationModel<CategoryModel>?> fetchedCategoryList =
      PaginationModel<CategoryModel>().obs;

  Future<void> fetchcategories() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading categories :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await TruckProvider()
        .fetchCategories(
      page: currentPageCategories,
      onLoading: () => onLoadingcategories(true),
      onFinal: () => onLoadingcategories(false),
    )
        .then((Category) {
      if (Category != null) {
        subcategoryId.value = null;
        if (currentPageCategories == 1) {
          // Reset the list when refreshing (only the first time)
          fetchedCategoryList(Category);
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes  :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          // Append the new data for pagination
          fetchedCategoryList()?.data?.addAll(Category.data ?? []);
          fetchedCategoryList.refresh();
        }
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }

//////////////   SUBCATEGORY

  var currentPageSubcategories = 1;
  RxBool onLoadingSubcategories = false.obs;
  ScrollController SubcategoriesScrollController = ScrollController();

  void SubcategoryScroll() {
    SubcategoriesScrollController.addListener(() {
      double maxScroll = SubcategoriesScrollController.position.maxScrollExtent;
      if (SubcategoriesScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingSubcategories()) {
          if (currentPageSubcategories <
              (fetchedsubcategoryList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageSubcategories');
            print(
                'this is meta lastPage: ${fetchedsubcategoryList()?.meta?.lastPage}');
            currentPageSubcategories++;
            fetchSubcategories(categoryId.value!);
          }
        }
      }
    });
  }

  var chosenSubCategoryName = RxnString();
  Rx<PaginationModel<SubcategoryModel>?> fetchedsubcategoryList =
      PaginationModel<SubcategoryModel>().obs;

  Future<void> fetchSubcategories(int categoryId) async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading Subcategories :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await TruckProvider()
        .fetchSubCategories(
      categoryId: categoryId,
      page: currentPageSubcategories,
      onLoading: () => onLoadingSubcategories(true),
      onFinal: () => onLoadingSubcategories(false),
    )
        .then((subCategory) {
      if (subCategory != null) {
        if (currentPageSubcategories == 1) {
          // Reset the list when refreshing (only the first time)
          fetchedsubcategoryList(subCategory);
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes  :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          // Append the new data for pagination
          fetchedsubcategoryList()?.data?.addAll(subCategory.data ?? []);
          fetchedsubcategoryList.refresh();
        }
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }

  ////////

  var currentPageTruckType = 1;
  RxBool onLoadingTruckType = false.obs;
  ScrollController TruckTypeScrollController = ScrollController();

  void TruckTypeScroll() {
    TruckTypeScrollController.addListener(() {
      double maxScroll = TruckTypeScrollController.position.maxScrollExtent;
      if (TruckTypeScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingTruckType()) {
          if (currentPageTruckType <
              (fetchedTruckTypeList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageTruckType');
            print(
                'this is meta lastPage: ${fetchedTruckTypeList()?.meta?.lastPage}');
            currentPageTruckType++;
            fetchTruckTypes(subcategoryId.value!);
          }
        }
      }
    });
  }

  var chosenTruckTypeName = RxnString();
  Rx<PaginationModel<TruckTypeModel>?> fetchedTruckTypeList =
      PaginationModel<TruckTypeModel>().obs;

  Future<void> fetchTruckTypes(int subCategoryId) async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading TruckTypes :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await TruckProvider()
        .fetchTruckType(
      subCategory: subCategoryId,
      page: currentPageTruckType,
      onLoading: () => onLoadingTruckType(true),
      onFinal: () => onLoadingTruckType(false),
    )
        .then((truckType) {
      if (truckType != null) {
        if (currentPageTruckType == 1) {
          // Reset the list when refreshing (only the first time)
          fetchedTruckTypeList(truckType);
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes  :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          // Append the new data for pagination
          fetchedTruckTypeList()?.data?.addAll(truckType.data ?? []);
          fetchedTruckTypeList.refresh();
        }
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }

//////////   CREATE TRUCK
  var clearSubcategoryValue = false.obs;
  var cleartruckTypeValue = false.obs;

  var categoryId = RxnInt();
  var subcategoryId = RxnInt();
  var truckTypeId = RxnInt();
  var serialNumber = RxnString();
  var numberOfRiders = RxnString();
  var vehicalType = RxnInt();
  var vehicalWeight = RxnString();
  var insuranceExpiryDate = RxnString();
  var nextInspectionDate = RxnString();
  var affiliatedWithAgency = RxnInt();
  var agencyDocument = Rxn<File>();
  var drivingLicense = Rxn<File>();
  var grayCard = Rxn<File>();
  var inspectionCertificate = Rxn<File>();
  var insuranceCertificate = Rxn<File>();

  var truckImages = <File>[].obs;

  RxBool onLoadingSubmitTruck = false.obs;

  Future<void> submitTruck() async {
    TruckProvider()
        .createTruck(
      categoryId: categoryId.value,
      subcategoryId: subcategoryId.value,
      truckTypeId: truckTypeId.value,
      serialNumber: serialNumber.value,
      insuranceExpiryDate: insuranceExpiryDate.value,
      nextInspectionDate: nextInspectionDate.value,
      affiliatedWithAgency: affiliatedWithAgency.value,
      agencyDocument: agencyDocument.value,
      drivingLicense: drivingLicense.value,
      grayCard: grayCard.value,
      inspectionCertificate: inspectionCertificate.value,
      insuranceCertificate: insuranceCertificate.value,
      images: truckImages.isNotEmpty ? truckImages : null,
      onLoading: () => onLoadingSubmitTruck(true),
      onFinal: () => onLoadingSubmitTruck(false),
    )
        .then((value) {
      if (value) {
        print('Truck Created Successfully');

        // Fetch the latest user data to ensure `currentUser` is updated
        userController.fetchUser().then((_) {
          Get.dialog(
            SubmitSuccessDialog(
                successText: StringAssetsConstants.TruckCreatedSeccessfully),
            barrierDismissible: false,
          ).then((_) {
            // After fetching user data and closing the dialog, go to MainPage
            Get.offAll(MainPage());
          });
        });
      }
    });
  }

  RxBool onLoadingUpdateTruck = false.obs;

  Future<void> updateTruck() async {
    TruckProvider()
        .updateTruck(
      categoryId: categoryId.value,
      subcategoryId: subcategoryId.value,
      truckTypeId: truckTypeId.value,
      serialNumber: serialNumber.value,
      insuranceExpiryDate: insuranceExpiryDate.value,
      nextInspectionDate: nextInspectionDate.value,
      affiliatedWithAgency: affiliatedWithAgency.value,
      agencyDocument: agencyDocument.value,
      drivingLicense: drivingLicense.value,
      grayCard: grayCard.value,
      inspectionCertificate: inspectionCertificate.value,
      insuranceCertificate: insuranceCertificate.value,
      images: truckImages.isNotEmpty ? truckImages : null,
      onLoading: () => onLoadingSubmitTruck(true),
      onFinal: () => onLoadingSubmitTruck(false),
    )
        .then((value) {
      if (value) {
        print('Truck updated Successfully');

        userController.fetchUser().then((_) {
          Get.dialog(
            SubmitSuccessDialog(
              successText: StringAssetsConstants.TruckUpdatedSeccessfully,
            ),
            barrierDismissible: false,
          ).then((_) {
            // After fetching user data and closing the dialog, go to MainPage
            Get.offAll(MainPage());
          });
        });
      }
    });
  }
}
