import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/core/styles/http_client_service.dart';
import 'package:raynaa_app/app/models/api_respoces.dart';
import 'package:raynaa_app/app/models/review_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';

class ReviewProvider {
  Future<bool> submitReview({
    int? tripId,
    int? rating,
    String? note,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/review/create',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        'trip_id': tripId,
        'rating': rating,
        'note': note,
      }),
    );

    // Print the response for debugging
    print('Shipment response::: ${response?.body}');

    if (response?.body != null) {
      return true;
    } else {
      SnackBarCustom(
              title: StringAssetsConstants.error, message: response!.message)
          .show();
      return false;
    }
  }

////////////// DRIVER FETCH SHIPMENT LIST ///////////////////////

  Future<PaginationModel<ReviewModel>?> renterFetchMyReviewToTrip({
    int? page,
    required int tripId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/review/get?page=$page',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        'trip_id': tripId,
      }),
    );

    print('API Response: ${response?.body}');

    if (response != null && response.body['data'] != null) {
      print('Fetching Trip list...');
      return PaginationModel.fromJson(
          response.body['data'], ReviewModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }
}
