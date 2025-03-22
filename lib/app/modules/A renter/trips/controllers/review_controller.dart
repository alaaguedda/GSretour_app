import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/providers/A%20renter/review_provider.dart';

class ReviewController extends GetxController {
  var selectedStarIndex = 0.obs; // starts with 0 stars selected
  var note = RxnString();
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

        Get.dialog(
          SubmitSuccessDialog(
            successText: StringAssetsConstants.raviewAddedSeccessfully,
          ),
          barrierDismissible: false,
        ).then((_) {});
      }
    });
  }
}
