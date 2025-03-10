import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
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
import 'package:raynaa_app/app/models/order_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';

class TripProvider {
////////////////// FETCH TRIP DETAILS ///////////////////////////

  Future<TripModel?> fetchTripDetails({
  required int tripId,
  required Function onLoading,
  required Function onFinal,
}) async {
  ApiResponse? response = await HttpClientService.sendRequest(
    endPoint: '/trip/get',
    requestType: HttpRequestTypes.post,
    onLoading: onLoading,
    onFinal: onFinal,
    data: dio.FormData.fromMap({'trip_id': tripId}),
  );

  if (response != null && response.body['status'] == 1) {
    var responseData = response.body['data']; // Extract the main data object
    if (responseData != null && responseData['data'] != null) {
      List<dynamic> tripList = responseData['data']; // Get the actual list
      if (tripList.isNotEmpty) {
        print('🛠 Extracting first trip: ${tripList[0]}'); // Debugging
        return TripModel.fromJson(tripList[0]);  // Parse the first trip
      }
    }
  }
  return null; // Handle empty list or unexpected response
}


//////////////////// SUBMIT TRIP ////////////////
  Future<bool> submitTrip({
    int? startingWilayaId,
    int? arrivalWilayaId,
    double? startingPointLongitude,
    double? startingPointLatitude,
    double? arrivalPointLongitude,
    double? arrivalPointLatitude,
    double? distance,
    String? startsAt,
    required Function onLoading,
    required Function onFinal,
  }) async {
    print(await LocalStorageService.loadData(
        key: StorageKeysConstants.userToken, type: DataTypes.string));
    print(
        'Trip details: $startingWilayaId, $arrivalWilayaId, $startingPointLongitude, $startingPointLatitude, $arrivalPointLongitude, $arrivalPointLatitude, $distance, $startsAt');

    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/trip/create',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        'starting_wilaya_id': startingWilayaId,
        'arrival_wilaya_id': arrivalWilayaId,
        'starting_point_longitude': startingPointLongitude,
        'starting_point_latitude': startingPointLatitude,
        'arrival_point_longitude': arrivalPointLongitude,
        'arrival_point_latitude': arrivalPointLatitude,
        'distance': distance,
        'starts_at': startsAt,
      }),
    );

    print('Trip response::: ${response?.body}');

    if (response?.statusCode == 200 || response?.statusCode == 201) {
      return true;
    } else {
      String errorMessage = response?.message ?? 'An unexpected error occurred';

      SnackBarCustom(
        title: StringAssetsConstants.inputError,
        message: errorMessage,
      ).show();

      return false;
    }
  }

  Future<PaginationModel<TripModel>?> fetchMyTripList({
    int? page,
    int? startingWilayaId,
    int? arrivalWilayaId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    if (startingWilayaId != null) {
      print('Starting Wilaya ID ::::::::::: $startingWilayaId');
    }
    if (arrivalWilayaId != null) {
      print('Arrival Wilaya ID ::::::::::: $arrivalWilayaId');
    }

    ApiResponse? response = await HttpClientService.sendRequest(
        endPoint: '/trip/get?page=$page',
        requestType: HttpRequestTypes.post,
        onLoading: () => onLoading(),
        onFinal: () => onFinal(),
        data: dio.FormData.fromMap({
          'driver_id': await LocalStorageService.loadData(
              key: StorageKeysConstants.userId, type: DataTypes.int),
        }));

    print('API Response: ${response?.body}');

    if (response != null && response.body['data'] != null) {
      print('Fetching trip list...');
      return PaginationModel.fromJson(
          response.body['data'], TripModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }

  Future<PaginationModel<TripModel>?> fetchTripList({
    int? page,
    int? startingWilayaId,
    int? arrivalWilayaId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    if (startingWilayaId != null) {
      print('Starting Wilaya ID ::::::::::: $startingWilayaId');
    }
    if (arrivalWilayaId != null) {
      print('Arrival Wilaya ID ::::::::::: $arrivalWilayaId');
    }

    ApiResponse? response = await HttpClientService.sendRequest(
        endPoint: '/trip/get?page=$page',
        requestType: HttpRequestTypes.post,
        onLoading: () => onLoading(),
        onFinal: () => onFinal(),
        data: dio.FormData.fromMap({
          if (startingWilayaId != null) 'starting_wilaya_id': startingWilayaId,
          if (arrivalWilayaId != null) 'arrival_wilaya_id': arrivalWilayaId,
        }));

    print('API Response: ${response?.body}');

    if (response != null && response.body['data'] != null) {
      print('Fetching trip list...');
      return PaginationModel.fromJson(
          response.body['data'], TripModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }
}
