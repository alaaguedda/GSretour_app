import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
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

    return response?.body != null;
  }

////////////// DRIVER FETCH SHIPMENT LIST ///////////////////////

  Future<PaginationModel<ReviewModel>?> driverFetchBookmarkedShipmentList({
    int? page,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/review/get?page=$page',
      requestType: HttpRequestTypes.get,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
    );

    print('API Response: ${response?.body}');

    if (response == null || response.body == null) {
      print('API response is null.');
      return null;
    }
    if (response != null) {
      print('Fetching Shipment list...');
      return PaginationModel.fromJson(
          {'data': response.body['data']}, ReviewModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }
}
