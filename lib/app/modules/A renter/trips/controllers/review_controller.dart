import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/review_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/providers/A%20renter/review_provider.dart';

class ReviewController extends GetxController {
  final TripController tripController = Get.find<TripController>();
  var selectedStarIndex = RxnInt(); // starts with 0 stars selected
  var note = RxnString();
  var reviewTripId = RxnInt();
  void updateStarIndex(int index) {
    selectedStarIndex.value = index;
  }

  ////////////////// SUBMIT TRIP ////////////////////////////////////
  ///
  RxBool onLoadingSubmitReview = false.obs;

  Future<void> submitReview(int tripId) async {
    onLoadingSubmitReview(true);

    ReviewProvider()
        .submitReview(
      tripId: tripId,
      rating: selectedStarIndex.value!,
      note: note.value,
      onLoading: () => onLoadingSubmitReview(true),
      onFinal: () => onLoadingSubmitReview(false),
    )
        .then((value) {
      if (value) {
        print('review Created Successfully');
        selectedStarIndex.value = null;
        note.value = null;

        Get.dialog(
          SubmitSuccessDialog(
            successText: StringAssetsConstants.raviewAddedSeccessfully,
          ),
          barrierDismissible: false,
        ).then((_) {
          tripController.fetchTripDetail(tripId);
          fetchReviews();
        });
      }
    });
  }

  ///////////////////////////////////////////
  ///
  var currentPageReview = 1;
  RxBool onLoadingReview = false.obs;
  ScrollController reviewScrollController = ScrollController();

  void reviewScroll() {
    reviewScrollController.addListener(() {
      double maxScroll = reviewScrollController.position.maxScrollExtent;
      if (reviewScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingReview()) {
          if (currentPageReview < (fetchedReviewList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageReview');
            print(
                'this is meta lastPage: ${fetchedReviewList()?.meta?.lastPage}');
            currentPageReview++;
            fetchReviews();
          }
        }
      }
    });
  }

  Rx<PaginationModel<ReviewModel>?> fetchedReviewList =
      PaginationModel<ReviewModel>().obs;

Future<void> fetchReviews() async {
  print('api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading Reviews :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
  
  await ReviewProvider()
      .renterFetchMyReviewToTrip(
    page: currentPageReview,
    tripId: reviewTripId.value!,
    onLoading: () => onLoadingReview(true),
    onFinal: () => onLoadingReview(false),
  )
  .then((reviewData) {
    if (reviewData != null) {
      print('Fetchedddddddddddddddddddddddddddd Review Data: $reviewData');
      
      // Check if the reviewData is valid before assigning it to fetchedReviewList
      if (currentPageReview == 1) {
        fetchedReviewList(reviewData);
        print('apiiiiiiiiiiiiiiiiiiii Reviews are fetched: $fetchedReviewList');
      } else {
        // If we're adding more data, check that it's not null first
        if (reviewData.data != null) {
          fetchedReviewList()?.data?.addAll(reviewData.data!);
          fetchedReviewList.refresh();
          print('More reviews added: ${fetchedReviewList()?.data}');
        } else {
          print('No more review data to add');
        }
      }
    } else {
      print('api no Reviews found');
    }
  });
}


  void checkReviewSubmit(tripId) {
    if (selectedStarIndex.value == null) {
      SnackBarCustom(
              title: StringAssetsConstants.inputError,
              message: StringAssetsConstants.youHaveToAddRating)
          .show();
      return;
    } else if (note.value == null) {
      SnackBarCustom(
              title: StringAssetsConstants.inputError,
              message: StringAssetsConstants.youHaveToWriteANote)
          .show();
      return;
    } else {
      submitReview(tripId);
    }
  }
}
