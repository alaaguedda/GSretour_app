import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/core/styles/http_client_service.dart';
import 'package:raynaa_app/app/models/api_respoces.dart';

import 'dart:io';
import 'package:dio/dio.dart' as dio;
import 'package:raynaa_app/app/models/company_detailed_model.dart';

class ReviewProvider {
  // Fetch filtered reviews based on company ID and rating
  Future<bool> submitCompanyReview({
    int? rating = 0,
    String? review,
    List<File>? pictures,
    required CompanyId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    List<dio.MultipartFile>? pictureFiles;

    // If pictures is not null and contains files, convert them to MultipartFile
    if (pictures != null && pictures.isNotEmpty) {
      // Use await to get the list of MultipartFile
      pictureFiles = await Future.wait(pictures.map((file) async {
        return dio.MultipartFile.fromFile(file.path, filename: file.path);
      })).then(
          (value) => value.toList()); // Ensuring we get a List<MultipartFile>
    }
    print(await LocalStorageService.loadData(
        key: StorageKeysConstants.userToken, type: DataTypes.string));
    print('the values $CompanyId , $review , $rating');
    pictures!.forEach((element) {
      print(element);
    });
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/company/reviews/submit',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        'company_id': CompanyId,
        'rating': rating,
        'review': review,
        for (int i = 0; i < pictures.length; i++)
          'pictures[$i]': await dio.MultipartFile.fromFile(pictures[i].path,
              filename: pictures[i].path),
      }),
    );

    print('okokok::: ${response?.body["review"]}');
    if (response?.body != null) {
      return true;
    } else {
      return false;
    }
  }
  //////////////////

  Future<bool> submitReviewReply({
    required companyId,
    required reviewId,
    required reply,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/company/review/replay',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: {
        'company_id': companyId,
        'review_id': reviewId,
        'reply': reply,
      },
    );

    if (response?.body != null) {
      return true;
    } else {
      return false;
    }
  }
  /////////////////////

  Future<List<ReviewModel>?> fetchReviewsByRating({
    required int companyId,
    required int rating,
    required Function onLoading,
    required Function onFinal,
  }) async {
    print('this is raitng from fetch reviews :::::::::: $rating');
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/company/reviews/filter',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: {
        'company_id': companyId,
        'rating': rating,
      },
    );

    print(
        'API Response from the provider ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: ${response?.body} ');

    if (response != null && response.body != null) {
      // Access the 'filtered_reviews' list within the response
      if (response.body is Map<String, dynamic> &&
          response.body.containsKey('user_reviews')) {
        List<dynamic> reviewsJson = response.body['user_reviews'];
        return reviewsJson.map((json) => ReviewModel.fromJson(json)).toList();
      }
    }
    return null;
  }
}
