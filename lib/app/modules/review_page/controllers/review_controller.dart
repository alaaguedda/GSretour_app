// import 'package:get/get.dart';
// import 'package:raynaa_app/app/models/review_model.dart';
// import 'package:raynaa_app/app/providers/company_detailed_provider.dart';
// import 'package:raynaa_app/app/providers/reviews_provider.dart';
// import 'dart:io';

// class ReviewController extends GetxController {
//   var reviews = <ReviewModel>[].obs;
//   var selectedImages = <File>[].obs;
//   var selectedRating = 0.obs; // Track selected rating
//   RxBool onLoadingReviews = false.obs;

//   List<ReviewModel> getFilteredReviewsByRating(int rating) {
//     return reviews.where((review) => review.rating == rating).toList();
//   }

//   void updateSelectedRating(int rating) {
//     selectedRating.value = rating;
//   }

//   void fetchFilteredReviews(int companyId, int rating) async {
//     onLoadingReviews(true);
//     try {
//       ReviewList? fetchedReviews = await CompanyDetailedProvider().fetchFilteredReviews(
//         companyId: companyId,
//         rating: rating,
//         onLoading: () => onLoadingReviews(true),
//         onFinal: () => onLoadingReviews(false),
//       );
//       if (fetchedReviews != null && fetchedReviews.ReviewItems != null) {
//         reviews.assignAll(fetchedReviews.ReviewItems!);
//         selectedRating.value = rating; // Set the selected rating
//       } else {
//         print('No reviews fetched or data is null');
//       }
//     } catch (error) {
//       print('Error fetching filtered reviews: $error');
//     } finally {
//       onLoadingReviews(false);
//     }
//   }

//   RxBool onLoadingSubmitReview = false.obs;
//   Future<void> submitReview({
//     required int companyId,
//     required int rating,
//     required String reviewText,
//     required String title,
//   }) async {
//     await CompanyDetailedProvider().createReview(
//       companyId: companyId,
//       rating: rating,
//       reviewText: reviewText,
//       title: title,
//       pictures: selectedImages,
//       onLoading: () => onLoadingSubmitReview(true),
//       onFinal: () => onLoadingSubmitReview(false),
//     ).then((value) {
//       value ? print('request sent seccess') : print('request not sent');
//     });
//   }
// }
