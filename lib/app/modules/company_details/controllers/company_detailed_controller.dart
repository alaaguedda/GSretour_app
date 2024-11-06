import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'dart:io';
import 'package:raynaa_app/app/models/company_detailed_model.dart';
import 'package:flutter/material.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/percentage_rate_controller.dart';
import 'package:raynaa_app/app/modules/company_details/views/company_detailed_view.dart';
import 'package:raynaa_app/app/providers/bookmark_provider.dart';
import 'package:raynaa_app/app/providers/company_detailed_provider.dart';
import 'package:raynaa_app/app/providers/reviews_provider.dart';

class CompanyDetailedController extends GetxController {
  RxBool isLoading = true.obs;
  RxBool isClicked = true.obs;
  Rx<CompanyDetailedModel?> avielableCompanyDetailed =
      CompanyDetailedModel().obs;
  var reviews = <ReviewModel>[].obs;
  var allReviews = <ReviewModel>[].obs;

  var selectedImages = <File>[].obs;
  var selectedRating = 0.obs;
  RxBool onLoadingCompanyDetailed = false.obs;
  RxBool onLoadingFiltredReviews = false.obs;
  RxBool onLoadingAllFiltredReviews = false.obs;
  final PageController pageController = PageController();
  RxInt currentIndex = 0.obs;
  RxBool isBookmarked = false.obs;
  var userId = RxnInt();
  Future<void> inituserId() async {
    userId.value = await LocalStorageService.loadData(
        key: StorageKeysConstants.userId, type: DataTypes.int);
  }


  void updateCurrentIndex(int index) {
    currentIndex.value = index;
  }

  void initPageController() {
    pageController.addListener(() {
      int newIndex = pageController.page!.round();
      if (newIndex != currentIndex.value) {
        updateCurrentIndex(newIndex);
      }
    });
  }

  @override
  void onInit() {
    super.onInit();
    initPageController();
    inituserId();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  // Update selected rating
  void updateSelectedRating(int rating) {
    selectedRating.value = rating;
  }

  //////////////////
  RxBool onLoadingAddBookmark = false.obs;
  void addBookmark({required int companyId}) {
  BookmarkProvider()
      .submitBookmark(
    onLoading: () => onLoadingAddBookmark(true),
    onFinal: () => onLoadingAddBookmark(false),
    companyId: companyId,
  )
      .then((value) {
    if (value) {
      isBookmarked(true); // Update local bookmark status
      print('bookmark submitted successfully');
    } else {
      print('bookmark submission failed');
    }
  });
}

  RxBool onLoadingRemoveBookmark = false.obs;
  void removeBookmark({required int companyId}) {
  BookmarkProvider()
      .removeBookmark(
    onLoading: () => onLoadingRemoveBookmark(true),
    onFinal: () => onLoadingRemoveBookmark(false),
    companyId: companyId,
  )
      .then((value) {
    if (value) {
      isBookmarked(false); // Update local bookmark status
      print('bookmark removed successfully');
    } else {
      print('bookmark removing failed');
    }
  });
}

  // Fetch company details, reviews, and star counts
  Future<void> getCompanyDetails(int companyId ) async {
  reviews.clear();
  
  onLoadingCompanyDetailed(true);
  CompanyDetailedProvider()
      .fetchCompanyDetailedList(
    companyId: companyId,
    
    onLoading: () => onLoadingCompanyDetailed(true),
    onFinal: () => onLoadingCompanyDetailed(false),
  )
      .then((value) {
    if (value != null && value.companyDetailed != null) {
      avielableCompanyDetailed(value.companyDetailed);
      isBookmarked(avielableCompanyDetailed.value!.isBookmarked ?? false); // Initialize bookmark status
      print(' this is the name :::::::::::: ${avielableCompanyDetailed.value!.name}');
      onLoadingCompanyDetailed(false);
    }
  });
}


  ////////////////////////////

  Future<void> getReviewsByRating(int companyId, int rating) async {
    
    onLoadingFiltredReviews(true);
    ReviewProvider()
        .fetchReviewsByRating(
      companyId: companyId,
      rating: rating,
      onLoading: () => onLoadingFiltredReviews(true),
      onFinal: () => onLoadingFiltredReviews(false),
    )
        .then((value) {
      if (value != null) {
        print('this is the reviews value from controller :::::::::::::::::: $value');
        reviews(value);
        
        onLoadingFiltredReviews(false);

        print(' this is the review :::::::::::: $reviews');
      }
    });
  }
  Future<void> getAllReviewsByRating(int companyId, int rating) async {
    
    onLoadingAllFiltredReviews(true);
    ReviewProvider()
        .fetchReviewsByRating(
      companyId: companyId,
      rating: rating,
      onLoading: () => onLoadingAllFiltredReviews(true),
      onFinal: () => onLoadingAllFiltredReviews(false),
    )
        .then((value) {
      if (value != null || value!.isNotEmpty) {
        
        allReviews(value);
        onLoadingFiltredReviews(false);

        print(' this is the review :::::::::::: $reviews');
      }
    });
  }

  void toggleIcon() {
    isClicked.value = !isClicked.value;
  }

  Color getContainerColor(double rating, int index) {
    if (rating >= 4.0) {
      if (index <= rating.floor()) {
        return MainColors.primaryColor;
      }
    } else if (rating >= 2.0) {
      if (index <= rating.floor()) {
        return Colors.orange;
      }
    } else {
      if (index <= rating.floor()) {
        return Colors.red;
      }
    }
    return Color.fromARGB(255, 200, 200, 200); // Empty containers
  }
}
