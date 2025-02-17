import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/truck_model.dart';
import 'package:raynaa_app/app/providers/A%20driver/truck_provider.dart';

class TruckController extends GetxController {
//////////////      GATEGORY

  var currentPageCategories = 1;
  RxBool onLoadingcategories = false.obs;
  ScrollController categoriesScrollController = ScrollController();

  void CategoryScroll() {
    categoriesScrollController.addListener(() {
      double maxScroll = categoriesScrollController.position.maxScrollExtent;
      if (categoriesScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingcategories()) {
          if (currentPageCategories <
              (fetchedCategoyList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageCategories');
            print(
                'this is meta lastPage: ${fetchedCategoyList()?.meta?.lastPage}');
            currentPageCategories++;
            fetchcategories();
          }
        }
      }
    });
  }

  ///
  Rx<PaginationModel<CategoryModel>?> fetchedCategoyList =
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
        if (currentPageCategories == 1) {
          // Reset the list when refreshing (only the first time)
          fetchedCategoyList(Category);
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes  :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          // Append the new data for pagination
          fetchedCategoyList()?.data?.addAll(Category.data ?? []);
          fetchedCategoyList.refresh();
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
            fetchSubcategories();
          }
        }
      }
    });
  }

  Rx<PaginationModel<SubcategoryModel>?> fetchedsubcategoryList =
      PaginationModel<SubcategoryModel>().obs;

  Future<void> fetchSubcategories() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading Subcategories :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await TruckProvider()
        .fetchSubCategories(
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
            fetchTruckTypes();
          }
        }
      }
    });
  }

  Rx<PaginationModel<TruckTypeModel>?> fetchedTruckTypeList =
      PaginationModel<TruckTypeModel>().obs;

  Future<void> fetchTruckTypes() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading TruckTypes :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await TruckProvider()
        .fetchTruckType(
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
var agencyDocument = <File>[].obs;
var drivingLicense = Rxn<File>();
var grayCard = Rxn<File>();
var inspectionCertificate = Rxn<File>();
var insuranceCertificate = Rxn<File>();

var truckImages = <File>[].obs;



  RxBool onLoadingSubmitTruck = false.obs;
  void submitTruck() {
    TruckProvider()
        .createTruck(
      categoryId: 1,
      subcategoryId: 1,
      truckTypeId: 1,
      serialNumber: '',
      insuranceExpiryDate: 'insuranceExpiryDate',
      nextInspectionDate: 'nextInspectionDate',
      affiliatedWithAgency: 1,
      agencyDocument: '',
      drivingLicense: '',
      grayCard: '',
      inspectionCertificate: '',
      insuranceCertificate:'' ,
      images: [],
      onLoading: () => onLoadingSubmitTruck(true),
      onFinal: () => onLoadingSubmitTruck(false),

    )
        .then((value) {
      if (value) {
        print('Truck Creat Seccess');
        showSuccessDialog();
      }
    });
  }

  void showSuccessDialog() {
    Get.dialog(
      SubmitSuccessDialog(
        successText: 'truck created seccefully',
      ),
      barrierDismissible: false,
    );
  }
}
