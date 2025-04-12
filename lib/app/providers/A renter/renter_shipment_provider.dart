import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:raynaa_app/app/core/components/others/ongoing_trip_sheet.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/core/styles/http_client_service.dart';
import 'package:raynaa_app/app/models/api_respoces.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';

class RenterShipmentProvider {
  ///////////////// FETCH SHIPMENT DETAILS /////////////////
  Future<ShipmentModel?> fetchShipmentDetails({
    required int shipmentId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/shipment/get',
      requestType: HttpRequestTypes.post,
      onLoading: onLoading,
      onFinal: onFinal,
      data: dio.FormData.fromMap({'id': shipmentId}),
    );

    if (response != null && response.body['status'] == 1) {
      var responseData = response.body['data']; // Extract the main data object
      if (responseData != null) {
        print('🛠 Extracting shipment data: $responseData'); // Debugging
        return ShipmentModel.fromJson(
            responseData); // Parse the shipment object directly
      }
    }
    return null;
  }

  Future<bool> submitShipmentRenter({
    int? startingWilayaId,
    int? arrivalWilayaId,
    double? startingPointLongitude,
    double? startingPointLatitude,
    double? arrivalPointLongitude,
    double? arrivalPointLatitude,
    double? distance,
    String? shippingDate,
    int? truckTypeId,
    int? shipmentTypeId,
    int? waitingHours, // Added
    double? price, // Added
    int? weight, // Added
    required Function onLoading,
    required Function onFinal,
  }) async {
    // Print the user token for debugging
    print(await LocalStorageService.loadData(
        key: StorageKeysConstants.userToken, type: DataTypes.string));

    // Print shipment details for debugging
    print(
        'Shipment details: $startingWilayaId, $arrivalWilayaId, $startingPointLongitude, $startingPointLatitude, $arrivalPointLongitude, $arrivalPointLatitude, $distance, $shippingDate, $truckTypeId, $shipmentTypeId, $waitingHours, $price, $weight');

    // Send the HTTP request
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/shipment/create',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        if (startingWilayaId != null) 'starting_wilaya_id': startingWilayaId,
        if (arrivalWilayaId != null) 'arrival_wilaya_id': arrivalWilayaId,
        if (startingPointLongitude != null)
          'starting_point_longitude': startingPointLongitude,
        if (startingPointLatitude != null)
          'starting_point_latitude': startingPointLatitude,
        if (arrivalPointLongitude != null)
          'arrival_point_longitude': arrivalPointLongitude,
        if (arrivalPointLatitude != null)
          'arrival_point_latitude': arrivalPointLatitude,
        if (distance != null) 'distance': distance,
        if (shippingDate != null && shippingDate!.isNotEmpty)
          'shipping_date': shippingDate,
        if (truckTypeId != null) 'truck_type_id': truckTypeId,
        if (shipmentTypeId != null) 'shipment_type_id': shipmentTypeId,
        if (waitingHours != null) 'waiting_hours': waitingHours,
        if (price != null) 'price': price,
        if (weight != null) 'weight': weight,
      }),
    );

    // Print the response for debugging
    print('Shipment response::: ${response?.body}');

    // Return true if the response body is not null
    return response?.body != null;
  }

////////////// DRIVER FETCH SHIPMENT LIST ///////////////////////

  Future<PaginationModel<ShipmentModel>?> driverFetchBookmarkedShipmentList({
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

    print('API Response: ${response?.body}');

    if (response == null || response.body == null) {
      print('API response is null.');
      return null;
    }
    if (response != null) {
      print('Fetching Shipment list...');
      return PaginationModel.fromJson(
          {'data': response.body['data']}, ShipmentModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }

  Future<PaginationModel<ShipmentModel>?> driverFetchTripShipmentsList({
    int? page,
    int? tripId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
        endPoint: '/shipment/get?page=$page',
        requestType: HttpRequestTypes.post,
        onLoading: () => onLoading(),
        onFinal: () => onFinal(),
        data: dio.FormData.fromMap({
          'trip_id': tripId,
        }));

    print('API Response: ${response?.body}');

    if (response != null && response.body['data'] != null) {
      print('Fetching Shipment list...');
      return PaginationModel.fromJson(
          response.body['data'], ShipmentModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }

  ////////////////////////// FETCH FILTERED SHIPMENT ///////////////
  Future<PaginationModel<ShipmentModel>?> fetchFilteredShipments({
    int? page,
    int? startingWilayaCode,
    int? arrivalWilayaCode,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/shipment/get?page=$page',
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
      print('Fetching Shipment list...');
      return PaginationModel.fromJson(
          response.body['data'], ShipmentModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }

  /////////////////////////////////////

 Future<ShipmentUpdateResult> driverUpdateShipment({
    int? shipmentId,
    String? newStatus,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/shipment/update',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        'id': shipmentId,
        'status': newStatus,
      }),
    );

    print('Shipment response::: ${response?.body}');

    if (response?.statusCode == 200 || response?.statusCode == 201) {
      return ShipmentUpdateResult.success;
    } else if (response?.message == "The trip status is not ongoing.") {
      return ShipmentUpdateResult.tripNotOngoing;
    } else {
      return ShipmentUpdateResult.failure;
    }
  }

//////////////////////////////////
  Future<PaginationModel<ShipmentModel>?> fetchShipmentListRenter({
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
        endPoint: '/shipment/get?page=$page',
        requestType: HttpRequestTypes.post,
        onLoading: () => onLoading(),
        onFinal: () => onFinal(),
        data: dio.FormData.fromMap({}));

    print('API Response: ${response?.body}');

    if (response != null && response.body['data'] != null) {
      print('Fetching Shipment list...');
      return PaginationModel.fromJson(
          response.body['data'], ShipmentModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }

  Future<PaginationModel<ShipmentModel>?> fetchMyShipmentListRenter({
    int? page,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ;

    ApiResponse? response = await HttpClientService.sendRequest(
        endPoint: '/shipment/get?page=$page',
        requestType: HttpRequestTypes.post,
        onLoading: () => onLoading(),
        onFinal: () => onFinal(),
        data: dio.FormData.fromMap({
          'renter_id': await LocalStorageService.loadData(
              key: StorageKeysConstants.userId, type: DataTypes.int),
          'has_trip': "yes",
        }));
    print('API Response: ${response?.body}');
    if (response != null && response.body['data'] != null) {
      print('Fetching MY Shipment list...');
      return PaginationModel.fromJson(
          response.body['data'], ShipmentModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }

  Future<bool> DeleteShipmentRenter({
    required ShipmentId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/Shipment/delete',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: {
        'Shipment_id': ShipmentId,
      },
    );

    if (response?.body != null) {
      return true;
    } else {
      return false;
    }
  }

  //////////////// FETCH SHIPMENT NO TRIP /////////////////////////

  Future<PaginationModel<ShipmentModel>?> fetchMyShipmentNoTripListRenter({
    int? page,
    int? tripIdToLinkWith,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/shipment/get?page=$page',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        'renter_id': await LocalStorageService.loadData(
            key: StorageKeysConstants.userId, type: DataTypes.int),
        'has_trip': "no",
        if (tripIdToLinkWith != null) 'trip_id': tripIdToLinkWith,
      }),
    );
    print('API Response: ${response?.body}');
    if (response != null && response.body['data'] != null) {
      print('Fetching MY ShipmentNoTrip list...');
      return PaginationModel.fromJson(
          response.body['data'], ShipmentModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }

////////////////////// FETCH SHIPPED SHIPMENTS //////////////////
  Future<PaginationModel<ShipmentModel>?> fetchShippedShipments({
    int? page,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/shipment/get?page=$page',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        'renter_id': await LocalStorageService.loadData(
            key: StorageKeysConstants.userId, type: DataTypes.int),
        'status': "shipped",
      }),
    );
    print('API Response: ${response?.body}');
    if (response != null && response.body['data'] != null) {
      print('Fetching shipped shipments list...');
      return PaginationModel.fromJson(
          response.body['data'], ShipmentModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }
  ////////////////// fetch shipment Type ///////////////////////

  Future<List<ShipmentTypeModel>?> fetchShipmentType({
    int? page,
    int? subCategory,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/shipment/type/get',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        'all': 1,
      }),
    );

    print('API Response: ${response?.body}');

    if (response != null && response.body['data'] != null) {
      List data = response.body['data'];
      return data.map((item) => ShipmentTypeModel.fromJson(item)).toList();
    } else {
      print(
          'SHIPMENT TYPE API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }
}
enum ShipmentUpdateResult {
  success,
  tripNotOngoing,
  failure,
}