import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/bookmarked_company_model.dart';
import 'package:raynaa_app/app/models/category_model.dart';
import 'package:raynaa_app/app/models/company_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/modules/home_page/company_model_fake.dart';
import 'package:raynaa_app/app/modules/home_page/company_data.dart';
import 'package:raynaa_app/app/providers/bookmark_provider.dart';
import 'package:raynaa_app/app/providers/company_provider.dart';

class CompanyController extends GetxController {
  RxList<CompanyModel> availableCompanies = <CompanyModel>[].obs;
  RxList<CompanyModel> MyavailableCompanies = <CompanyModel>[].obs;
  RxList<CompanyModel> availableCompaniesBycategory = <CompanyModel>[].obs;
  RxList<CompanyModel> availableCompaniesBySearch = <CompanyModel>[].obs;
  RxList<CompanyModel> availableRaynaaLikCompany = <CompanyModel>[].obs;
  RxList<CompanyModel> availableSpiecialCompany = <CompanyModel>[].obs;
  RxList<CompanyModel> availableBookmarkedCompanies = <CompanyModel>[].obs;
  RxList<CompanyModel> originalCompanies = <CompanyModel>[].obs;
  // RxList<BookmarkedCompanyModel> availableBookmarkedCompanies =<BookmarkedCompanyModel>[].obs;
  var firstLoad = true.obs;
  RxInt categoryId = 0.obs;
  var currentPage = 1;
  var currentPageMostReviewd = 1;
  var currentPageSearch = 1;
  var currentPageRaynaaLik = 1;
  var currentPageBookmarks = 1;
  TextEditingController searchController = TextEditingController();

  RxBool onLoadingCompanies = false.obs;
  RxBool onLoadingCompaniesMostReviewd = false.obs;
  RxBool onLoadingCompaniesSearch = false.obs;
  RxBool onLoadingCompaniesRaynaaLik = false.obs;
  RxBool onLoadingMyCompanies = false.obs;
  RxBool onLoadingCompaniesByCategory = false.obs;
  RxBool onLoadingCompaniesBySearch = false.obs;
  RxBool onLoadingCompaniesBookmarks = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCompanies();
    fetchMyCompanies();
    fetchCompaniesMostReviewd();
    fetchCompaniesRaynaaLik();
    fetchCompaniesBookmarks();
    infinityScrollEvent();
    infinityScrollEventMsotReviewd();
    infinityScrollEventSearch();
    infinityScrollEventRaynaaLik();
    infinityScrollEventBookmarks();
    searchController.clear();
    super.onClose();
  }
////////////////////




ScrollController companiesSearchScrollController = ScrollController();

void infinityScrollEventSearch() {
  companiesSearchScrollController.addListener(() {
    double maxScroll = companiesSearchScrollController.position.maxScrollExtent;
    if (companiesSearchScrollController.offset > maxScroll * 0.99) {
      if (!onLoadingCompaniesSearch.value) {
        if (currentPageSearch < (fetchedCompanyListSearch.value?.meta?.lastPage ?? 0)) {
          print('this is current page: $currentPageSearch');
          currentPageSearch++;
          fetchCompaniesSearch(); // Calling the correct function
        }
      }
    }
  });
}

///

Rx<PaginationModel<CompanyModel>?> fetchedCompanyListSearch =
    PaginationModel<CompanyModel>().obs;

Future<void> fetchCompaniesSearch() async {
  print(
      'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading companies :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

  await CompanyProvider()
      .fetchCompanyList(
    page: currentPageSearch,
    onLoading: () => onLoadingCompaniesSearch(true),
    onFinal: () => onLoadingCompaniesSearch(false),
    categoryId: 0,
    searchText: searchController.text,
    // Adjusted for search functionality
  )
      .then((home) {
    if (home != null) {
      if (currentPageSearch == 1) {
        // Reset the list when refreshing (only the first time)
        fetchedCompanyListSearch(home);
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes  :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      } else {
        // Append the new data for pagination
        fetchedCompanyListSearch()?.data?.addAll(home.data ?? []);
        fetchedCompanyListSearch.refresh();
      }
    } else {
      print(
          'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
    }
  });
}


//////////////////////////////
 ScrollController companiesMostReviewdScrollController = ScrollController();

  void infinityScrollEventMsotReviewd() {
  companiesMostReviewdScrollController.addListener(() {
    double maxScroll = companiesMostReviewdScrollController.position.maxScrollExtent;
    if (companiesMostReviewdScrollController.offset > maxScroll * 0.99) {
      if (!onLoadingCompaniesMostReviewd.value) {
        if (currentPageMostReviewd < (fetchedCompanyListMostReviewed.value?.meta?.lastPage ?? 0)) {
          print('this is current page: $currentPageMostReviewd');
          currentPageMostReviewd++;
          fetchCompaniesMostReviewd();  // Fixed: calling the correct function
        }
      }
    }
  });
}
///

  Rx<PaginationModel<CompanyModel>?> fetchedCompanyListMostReviewed =
      PaginationModel<CompanyModel>().obs;

  Future<void> fetchCompaniesMostReviewd() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading companies :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await CompanyProvider()
        .fetchCompanyList(
      page: currentPageMostReviewd,
      onLoading: () => onLoadingCompaniesMostReviewd(true),
      onFinal: () => onLoadingCompaniesMostReviewd(false),
      categoryId: 0,
      searchText: '',
      companyType: 'most_reviewed',
    )
        .then((home) {
      if (home != null) {
        if (currentPageMostReviewd == 1) {
          // Reset the list when refreshing (only the first time)
          fetchedCompanyListMostReviewed(home);
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes  :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          // Append the new data for pagination
          fetchedCompanyListMostReviewed()?.data?.addAll(home.data ?? []);
          fetchedCompanyListMostReviewed.refresh();
        }
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }
//////////////////////////////
///
///
///
 ScrollController companiesBookmarksScrollController = ScrollController();

void infinityScrollEventBookmarks() {
  companiesBookmarksScrollController.addListener(() {
    double maxScroll = companiesBookmarksScrollController.position.maxScrollExtent;

    if (companiesBookmarksScrollController.offset > maxScroll * 0.99) { // Adjusted multiplier
      if (!onLoadingCompaniesBookmarks() &&
          currentPageBookmarks < (fetchedCompanyListBookmarks()?.meta?.lastPage ?? 0)) {
        print('Fetching next page for Bookmarks');
        currentPageBookmarks++;
        fetchCompaniesBookmarks();
      }
    }
  });
}

///

Rx<PaginationModel<CompanyModel>?> fetchedCompanyListBookmarks =
    PaginationModel<CompanyModel>().obs;

Future<void> fetchCompaniesBookmarks() async {
  print(
      'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading companies :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

  await CompanyProvider()
      .fetchCompanyList(
    page: currentPageBookmarks,
    onLoading: () => onLoadingCompaniesBookmarks(true),
    onFinal: () => onLoadingCompaniesBookmarks(false),
    categoryId: 0,
    searchText: '',
    companyType: 'bookmarks',
  )
      .then((home) {
    if (home != null) {
      if (currentPageBookmarks == 1) {
        // Reset the list when refreshing (only the first time)
        fetchedCompanyListBookmarks(home);
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      } else {
        // Append the new data for pagination
        fetchedCompanyListBookmarks()?.data?.addAll(home.data ?? []);
        fetchedCompanyListBookmarks.refresh();
      }
    } else {
      print(
          'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
    }
  });
}
///
///
///
///
 ScrollController companiesRaynaaLikScrollController = ScrollController();

  void infinityScrollEventRaynaaLik() {
  companiesRaynaaLikScrollController.addListener(() {
    double maxScroll = companiesRaynaaLikScrollController.position.maxScrollExtent;

    if (companiesRaynaaLikScrollController.offset > maxScroll * 0.99) { // Adjusted multiplier
      if (!onLoadingCompaniesRaynaaLik() &&
          currentPageRaynaaLik < (fetchedCompanyListRaynaaLik()?.meta?.lastPage ?? 0)) {
        print('Fetching next page for RaynaaLik');
        currentPageRaynaaLik++;
        fetchCompaniesRaynaaLik();
      }
    }
  });
}

///

  Rx<PaginationModel<CompanyModel>?> fetchedCompanyListRaynaaLik =
      PaginationModel<CompanyModel>().obs;

  Future<void> fetchCompaniesRaynaaLik() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading companies :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await CompanyProvider()
        .fetchCompanyList(
      page: currentPageRaynaaLik,
      onLoading: () => onLoadingCompaniesRaynaaLik(true),
      onFinal: () => onLoadingCompaniesRaynaaLik(false),
      categoryId: 0,
      searchText: '',
      companyType: 'promoted',
    )
        .then((home) {
      if (home != null) {
        if (currentPageRaynaaLik == 1) {
          // Reset the list when refreshing (only the first time)
          fetchedCompanyListRaynaaLik(home);
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes  :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          // Append the new data for pagination
          fetchedCompanyListRaynaaLik()?.data?.addAll(home.data ?? []);
          fetchedCompanyListRaynaaLik.refresh();
        }
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }

///////////
///////////////////////////////
 ScrollController companiesScrollController = ScrollController();

  void infinityScrollEvent() {
    companiesScrollController.addListener(() {
      double maxScroll = companiesScrollController.position.maxScrollExtent;
      if (companiesScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingCompanies()) {
          if (currentPage < (fetchedCompanyList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPage');
            print(
                'this is meta lastPage: ${fetchedCompanyList()?.meta?.lastPage}');
            currentPage++;
            fetchCompanies();
          }
        }
      }
    });
  }
///
  Rx<PaginationModel<CompanyModel>?> fetchedCompanyList =
      PaginationModel<CompanyModel>().obs;

  Future<void> fetchCompanies() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading companies :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await CompanyProvider()
        .fetchCompanyList(
      page: currentPage,
      onLoading: () => onLoadingCompanies(true),
      onFinal: () => onLoadingCompanies(false),
      categoryId: 0,
      searchText: '',
    )
        .then((home) {
      if (home != null) {
        if (currentPage == 1) {
          // Reset the list when refreshing (only the first time)
          fetchedCompanyList(home);
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes  :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          // Append the new data for pagination
          fetchedCompanyList()?.data?.addAll(home.data ?? []);
          fetchedCompanyList.refresh();
        }
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }

  // Future<void> fetchCompanies() async {
  //   onLoadingCompanies(true);
  //   print('Starting fetchCompanies...');
  //   try {
  //     fetchedCompanyList.value = await CompanyProvider().fetchCompanyList(
  //       onLoading: () => onLoadingCompanies(true),
  //       onFinal: () => onLoadingCompanies(false),
  //       categoryId: 0,
  //       searchText: '',
  //     );

  //     print('Finished API call. Response: $fetchedCompanyList');

  //     if (fetchedCompanyList != null && fetchedCompanyList.data != null) {
  //       availableCompanies.assignAll(fetchedCompanyList.data!);
  //       originalCompanies.assignAll(fetchedCompanyList.data!);
  //       availableBookmarkedCompanies.assignAll(
  //         fetchedCompanyList.data!
  //             .where((company) => company.isBookmarked)
  //             .toList(),
  //       );
  //       availableRaynaaLikCompany.assignAll(
  //         fetchedCompanyList.data!
  //             .where((company) => company.companyStatus == 1)
  //             .toList(),
  //       );
  //       availableSpiecialCompany.assignAll(
  //         fetchedCompanyList.data!
  //             .where((company) => company.isSpiecial)
  //             .toList(),
  //       );
  //       print('Assigned companies: ${availableCompanies.length}');
  //       print(
  //           'Assigned BOOOOOOOOOOOKmarkedcompanies: ${availableBookmarkedCompanies.length}');
  //       print(
  //           'Assigned RAYNAAAAAAAAAAAAAAAAAAAAAAAAA : ${availableRaynaaLikCompany.length}');
  //       // Set availableCompaniesBycategory to availableCompanies if it's empty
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
    print('Starting fetchCompaniesByCategory...');

    PaginationModel<CompanyModel>? fetchedCompanyListBYCategory =
        await CompanyProvider().fetchCompanyList(
      onLoading: () => onLoadingCompaniesByCategory(true),
      onFinal: () => onLoadingCompaniesByCategory(false),
      categoryId: categoryId.value,
      searchText: searchController.text,
    );

    print('Finished API call. Response: $fetchedCompanyListBYCategory');

    if (fetchedCompanyListBYCategory != null &&
        fetchedCompanyListBYCategory.data != null) {
      availableCompaniesBycategory
          .assignAll(fetchedCompanyListBYCategory.data!);
      print(
          'Assigned companies by category: ${availableCompaniesBycategory.length}');
    } else {
      // If no results, keep availableCompaniesBycategory as availableCompanies
      availableCompaniesBycategory.assignAll(availableCompanies);
      print(
          'No companies fetched by category, defaulted to availableCompanies.');
    }

    print('fetchCompaniesByCategory finished.');
  }
///////////////////////

  void fetchCompaniesBySearch() async {
    print('Starting fetchCompaniesByCategory...');

    PaginationModel<CompanyModel>? fetchedCompanyListBySearch =
        await CompanyProvider().fetchCompanyList(
      onLoading: () => onLoadingCompaniesBySearch(true),
      onFinal: () => onLoadingCompaniesBySearch(false),
      categoryId: categoryId.value,
      searchText: searchController.text,
    );

    print('Finished API call. Response: $fetchedCompanyListBySearch');

    if (fetchedCompanyListBySearch != null &&
        fetchedCompanyListBySearch.data != null) {
      availableCompaniesBySearch.assignAll(fetchedCompanyListBySearch.data!);
      print(
          'Assigned companies by search: ${availableCompaniesBySearch.length}');
    } else {
      // If no results, keep availableCompaniesBycategory as availableCompanies
      availableCompaniesBySearch.assignAll(availableCompanies);
      print('No companies fetched by search, defaulted to availableCompanies.');
    }

    print('fetchCompaniesByCategory finished.');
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
