import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/bookmarked_company_model.dart';
import 'package:raynaa_app/app/models/category_model.dart';
import 'package:raynaa_app/app/models/company_model.dart';
import 'package:raynaa_app/app/modules/home_page/company_model_fake.dart';
import 'package:raynaa_app/app/modules/home_page/company_data.dart';
import 'package:raynaa_app/app/providers/bookmark_provider.dart';
import 'package:raynaa_app/app/providers/company_provider.dart';

class CompanyController extends GetxController {
  RxList<CompanyModel> availableCompanies = <CompanyModel>[].obs;
  RxList<CompanyModel> MyavailableCompanies = <CompanyModel>[].obs;
  RxList<CompanyModel> availableCompaniesBycategory = <CompanyModel>[].obs;
  RxList<CompanyModel> availableRaynaaLikCompany = <CompanyModel>[].obs;
  RxList<CompanyModel> availableSpiecialCompany = <CompanyModel>[].obs;
  RxList<CompanyModel> availableBookmarkedCompanies = <CompanyModel>[].obs;
  // RxList<BookmarkedCompanyModel> availableBookmarkedCompanies =<BookmarkedCompanyModel>[].obs;
  var firstLoad = true.obs;
  RxInt categoryId = 0.obs;
  TextEditingController searchController = TextEditingController();

  RxBool onLoadingCompanies = false.obs;
  RxBool onLoadingMyCompanies = false.obs;
  RxBool onLoadingCompaniesByCategory = false.obs;
  RxBool onLoadingBookmarkedCompanies = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCompanies();
    fetchMyCompanies();
    fetchCompaniesByCategory();

    searchController.clear();
    super.onClose();
  }



  Future<void> fetchCompanies() async {
    onLoadingCompanies(true);
    print('Starting fetchCompanies...');
    try {
      CompanyList? fetchedCompanyList =
          await CompanyProvider().fetchCompanyList(
        onLoading: () => onLoadingCompanies(true),
        onFinal: () => onLoadingCompanies(false),
        categoryId: 0,
        searchText: '',
      );

      print('Finished API call. Response: $fetchedCompanyList');

      if (fetchedCompanyList != null &&
          fetchedCompanyList.companyItems != null) {
        availableCompanies.assignAll(fetchedCompanyList.companyItems!);
        availableBookmarkedCompanies.assignAll(
          fetchedCompanyList.companyItems!
              .where((company) => company.isBookmarked)
              .toList(),
        );
        availableRaynaaLikCompany.assignAll(
          fetchedCompanyList.companyItems!
              .where((company) => company.companyStatus == 1)
              .toList(),
        );
        availableSpiecialCompany.assignAll(
          fetchedCompanyList.companyItems!
              .where((company) => company.isSpiecial)
              .toList(),
        );
        print('Assigned companies: ${availableCompanies.length}');
        print(
            'Assigned BOOOOOOOOOOOKmarkedcompanies: ${availableBookmarkedCompanies.length}');
        print(
            'Assigned RAYNAAAAAAAAAAAAAAAAAAAAAAAAA : ${availableRaynaaLikCompany.length}');
        // Set availableCompaniesBycategory to availableCompanies if it's empty
        if (availableCompaniesBycategory.isEmpty) {
          availableCompaniesBycategory.assignAll(availableCompanies);
          print(
              'availableCompaniesBycategory initialized with availableCompanies.');
        }
      } else {
        print('No companies fetched or data is null');
      }
    } catch (error) {
      print('Error fetching companies: $error');
    } finally {
      onLoadingCompanies(false);
      print('fetchCompanies finished.');
    }
  }

  /////////////
  ///
  ///
  // void fetchBookmarkedCompanies() async {
  //   onLoadingBookmarkedCompanies(true);
  //   print('Starting fetchCompanies...');
  //   try {
  //     BookmarkedCompanyList? fetchedBookmarkedCompanyList =
  //         await BookmarkProvider().fetchBookmarkedCompanyList(
  //       onLoading: () => onLoadingBookmarkedCompanies(true),
  //       onFinal: () => onLoadingBookmarkedCompanies(false),
  //       categoryId: 0,
  //       searchText: '',
  //     );

  //     print('Finished API call. Response: $fetchedBookmarkedCompanyList');

  //     if (fetchedBookmarkedCompanyList != null &&
  //         fetchedBookmarkedCompanyList.companyItems != null) {
  //       availableBookmarkedCompanies.assignAll(fetchedBookmarkedCompanyList.companyItems!);
  //       print('Assigned companies: ${availableBookmarkedCompanies.length}');

  //       if (availableCompaniesBycategory.isEmpty) {
  //         availableCompaniesBycategory.assignAll(availableCompanies);
  //         print(
  //             'availableCompaniesBycategory initialized with availableCompanies.');
  //       }

  //     } else {
  //       print('No companies fetched or data is null');
  //     }
  //   } catch (error) {
  //     print('Error fetching companies: $error');
  //   } finally {
  //     onLoadingCompanies(false);
  //     print('fetchCompanies finished.');
  //   }
  // }
  ///

  void fetchMyCompanies() async {
    onLoadingMyCompanies(true);
    print('Starting fetchCompanies...');
    try {
      CompanyList? fetchedCompanyList =
          await CompanyProvider().fetchMyCompanyList(
        onLoading: () => onLoadingMyCompanies(true),
        onFinal: () => onLoadingMyCompanies(false),
        categoryId: 0,
        searchText: '',
      );

      print('Finished API call. Response: $fetchedCompanyList');

      if (fetchedCompanyList != null &&
          fetchedCompanyList.companyItems != null) {
        // Filter companies with status = 1
        MyavailableCompanies.assignAll(
          fetchedCompanyList.companyItems!
              .where((company) => company.status == 1)
              .toList(),
        );
        print('Assigned companies: ${MyavailableCompanies.length}');

        // Set availableCompaniesBycategory to availableCompanies if it's empty
      } else {
        print('No companies fetched or data is null');
      }
    } catch (error) {
      print('Error fetching companies: $error');
    } finally {
      onLoadingMyCompanies(false);
      print('fetchCompanies finished.');
    }
  }

///////////////

  void fetchCompaniesByCategory() async {
    availableCompaniesBycategory.clear();
    onLoadingCompaniesByCategory(true);
    print('Starting fetchCompaniesByCategory...');
    try {
      CompanyList? fetchedCompanyList =
          await CompanyProvider().fetchCompanyList(
        onLoading: () => onLoadingCompaniesByCategory(true),
        onFinal: () => onLoadingCompaniesByCategory(false),
        categoryId: categoryId.value,
        searchText: searchController.text,
      );

      print('Finished API call. Response: $fetchedCompanyList');

      if (fetchedCompanyList != null &&
          fetchedCompanyList.companyItems != null) {
        availableCompaniesBycategory
            .assignAll(fetchedCompanyList.companyItems!);
        print(
            'Assigned companies by category: ${availableCompaniesBycategory.length}');
      } else {
        // If no results, keep availableCompaniesBycategory as availableCompanies
        availableCompaniesBycategory.assignAll(availableCompanies);
        print(
            'No companies fetched by category, defaulted to availableCompanies.');
      }
    } catch (error) {
      print('Error fetching companies by category: $error');
    } finally {
      onLoadingCompaniesByCategory(false);
      print('fetchCompaniesByCategory finished.');
    }
  }

  ///////////

  RxBool onLoadingDeleteCompany = false.obs;
  void DeleteMyCompany({required int companyId}) {
    CompanyProvider()
        .DeleteCompany(
      onLoading: () => onLoadingDeleteCompany(true),
      onFinal: () => onLoadingDeleteCompany(false),
      companyId: companyId,
    )
        .then((value) {
      if (value) {
        // Update local bookmark status
        print('company deleted successfully');
        Get.back();
      } else {
        print('bookmark deletion failed');
      }
    });
  }

  Color getRatingColor(double rating) {
    if (rating >= 4) {
      return MainColors.primaryColor;
    } else if (rating >= 2 && rating < 4) {
      return Colors.orange;
    } else if (rating >= 1 && rating < 2) {
      return Colors.red;
    } else {
      return MainColors.greyColor;
    }
  }
}
