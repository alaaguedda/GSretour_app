import 'dart:ffi';

import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';
import 'dart:io';

import 'package:raynaa_app/app/providers/company_detailed_provider.dart';
import 'package:raynaa_app/app/providers/reviews_provider.dart';

class RateMyExperienceControllers extends GetxController {
  final CompanyDetailedController companyDetailedController =
      Get.put(CompanyDetailedController());
  var selectedStarIndex = RxnInt();
  var reviewText = RxnString();
  var selectedImages = <File>[].obs;
  var replyText = RxnString();
  var userId = RxnInt();
  Future<void> inituserId() async {
    userId.value = await LocalStorageService.loadData(
        key: StorageKeysConstants.userId, type: DataTypes.int);
  }

  void updateStarIndex(int index) {
    selectedStarIndex.value = index;
  }

  RxBool onLoadingSubmitReview = false.obs;
  void submitReview({
    required int companyId,
  }) {
    ReviewProvider()
        .submitCompanyReview(
      onLoading: () => onLoadingSubmitReview(true),
      onFinal: () => onLoadingSubmitReview(false),
      CompanyId: companyId,
      rating: selectedStarIndex.value,
      review: reviewText.value,
      pictures: selectedImages,
    )
        .then((value) {
      value
          ? {
              print('Review submitted successfully'),
              showSuccessDialog(),
              companyDetailedController.getCompanyDetails(companyId),
              companyDetailedController.getReviewsByRating(companyId, 0)
            }
          : print('Review submission failed');
    });
  }

  RxBool onLoadingSubmitReply = false.obs;
  void submitReply({
    required int companyId,
    required int reviewId,
    String reply = '',
  }) {
    ReviewProvider()
        .submitReviewReply(
      onLoading: () => onLoadingSubmitReply(true),
      onFinal: () => onLoadingSubmitReply(false),
      companyId: companyId,
      reviewId: reviewId,
      reply: replyText.value,
    )
        .then((value) {
      value
          ? {
              print('reply submitted successfully'),
              Get.put(CompanyDetailedController()),
              Get.find<CompanyDetailedController>().refresh(),
              Get.back(),
              SnackBarCustom(
                      title: 'successfully',
                      message: 'reply submitted successfully')
                  .show(),
            }
          : print(
              'reply submission failed :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::');
    });
  }

  void showSuccessDialog() {
    Get.dialog(
      SubmitSuccessDialog(
        successText: 'Review Submitted successfully',
      ),
      barrierDismissible: false,
    );
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    inituserId();
  }
}
