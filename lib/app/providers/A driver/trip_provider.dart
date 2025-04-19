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
////////////////////////// FETCH SEEK HELP TRIPS ///////////////////////////////

  Future<PaginationModel<TripModel>?> fetchSeekHelpTrip({
    int? page,
    double? locationLat,
    double? locationLang,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/driver/nearby?page=$page',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        if (locationLat != null) 'latitude': locationLat,
        if (locationLang != null) 'longitude': locationLang,
      }),
    );

    print('API Response: ${response?.body}');

    if (response != null && response.body['data'] != null) {
      print('Fetching Trip list...');
      return PaginationModel.fromJson(
          response.body['data'], TripModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }
/////////////////////////// FETCH FILTERED TRIPS /////////////////

  Future<PaginationModel<TripModel>?> fetchFilteredTrips({
    int? page,
    int? startingWilayaCode,
    int? arrivalWilayaCode,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/trip/get?page=$page',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        if (startingWilayaCode != null)
          'starting_wilaya_id': startingWilayaCode,
        if (arrivalWilayaCode != null) 'arrival_wilaya_id': arrivalWilayaCode,
      }),
    );

    print('API Response: ${response?.body}');

    if (response != null && response.body['data'] != null) {
      print('Fetching Trip list...');
      return PaginationModel.fromJson(
          response.body['data'], TripModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }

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
      data: dio.FormData.fromMap({'id': tripId}),
    );

    if (response != null && response.body['status'] == 1) {
      var responseData = response.body['data']; // Extract the main data object
      if (responseData != null) {
        print('🛠 Extracting trip data: $responseData'); // Debugging
        return TripModel.fromJson(
            responseData); // Parse the trip object directly
      }
    }
    return null;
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

  //////////////////////// Update Trip Status /////////////////////
  Future<TriptUpdateResult> updateTrip({
    int? tripId,
    String? newStatus,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/trip/update',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({'id': tripId, 'status': newStatus}),
    );

    if (response?.statusCode == 200 || response?.statusCode == 201) {
      return TriptUpdateResult.success;
    } else if (response?.message == "The trip has pending shipments.") {
      print('here the driver have a trip on going ');
      return TriptUpdateResult.stillShipmentsToDeliver;
    } else if (response?.message ==
        "The driver already have an ongoing trip.") {
      SnackBarCustom(
        title: StringAssetsConstants.inputError,
        message: StringAssetsConstants.youHaveAnOtherOngoingTripAlready,
      ).show();
      return TriptUpdateResult.failure;
    } else {
      SnackBarCustom(
        title: StringAssetsConstants.inputError,
        message: response?.message,
      ).show();
      return TriptUpdateResult.failure;
    }
  }

  Future<PaginationModel<TripModel>?> fetchMyTripList({
    int? page,
    int? shipmentId,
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
          if (shipmentId != null) 'shipment_id': shipmentId,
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

//////////////// FETCH NORMAL TRIP LIST ///////////////////////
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

  /////////////////////// FETCH TRIP BOOKMARK ///////////////////////
  ///
  Future<PaginationModel<TripModel>?> renterFetchBookmarkedTripList({
    int? page,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/favorite/get?page=$page',
      requestType: HttpRequestTypes.get,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
    );

    print('API Response printed: ${response?.body}');

    if (response == null || response.body == null) {
      print('API response is null.');
      return null;
    }
    if (response != null) {
      print('Fetching Shipment list...');
      return PaginationModel.fromJson(
          {'data': response.body['data']}, TripModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }
}

enum TriptUpdateResult {
  success,
  stillShipmentsToDeliver,
  failure,
}
