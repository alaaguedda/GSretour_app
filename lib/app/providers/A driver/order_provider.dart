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
import 'package:raynaa_app/app/models/order_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';

class OrderProvider {
  Future<bool> submitOrder({
    int? tripId,
    int? shipmentId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    // Print the user token for debugging
    print(await LocalStorageService.loadData(
        key: StorageKeysConstants.userToken, type: DataTypes.string));

    // Print shipment details for debugging

    // Send the HTTP request
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/order/create',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        'trip_id': tripId,
        'shipment_id': shipmentId,
      }),
    );

    return response?.body != null;
  }

  //////////////////// DELETE ORDER ////////////////////
  Future<bool> deleteOrder({
    int? orderId,
    
    required Function onLoading,
    required Function onFinal,
  }) async {
   
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/order/delete',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        'id': orderId,
        
      }),
    );

    return response?.body != null;
  }

  /////////////////////////////////////

  Future<bool> UpdateOrder({
    int? orderId,
    String? status,
    required Function onLoading,
    required Function onFinal,
  }) async {
    print(await LocalStorageService.loadData(
        key: StorageKeysConstants.userToken, type: DataTypes.string));

    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/order/update',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        'id': orderId,
        'status': status,
      }),
    );

    print('Shipment response::: ${response?.body}');
    return response?.body != null;
  }

//////////////////////////////////
  Future<PaginationModel<OrderModel>?> fetchTripPendingIncomingOrderList({
    int? page,
    int? tripId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/order/get?page=$page',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap(
          {'trip_id': tripId, 'status': "pending", 'type': "incoming"}),
    );

    print('API Response: ${response?.body}');

    if (response != null && response.body['data'] != null) {
      print('Fetching order list...');

      // ✅ Extract only the list part
      return PaginationModel.fromJson(
          {'data': response.body['data']}, // Wrap the list inside a map
          OrderModel.fromJson);
    }

    print('API Response Message ::::::::::: ${response?.body['message']}');
    return null;
  }
  Future<PaginationModel<OrderModel>?> fetchTripPendingOutgoingOrderList({
    int? page,
    int? tripId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/order/get?page=$page',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap(
          {'trip_id': tripId, 'status': "pending", 'type': "outgoing"}),
    );

    print('API Response: ${response?.body}');

    if (response != null && response.body['data'] != null) {
      print('Fetching order list...');

      // ✅ Extract only the list part
      return PaginationModel.fromJson(
          {'data': response.body['data']}, // Wrap the list inside a map
          OrderModel.fromJson);
    }

    print('API Response Message ::::::::::: ${response?.body['message']}');
    return null;
  }

/////////// FETCH TRIP ACCEPTED ORDER //////////////////////
  Future<PaginationModel<ShipmentModel>?> fetchTripAcceptedOrderList({
    int? page,
    int? tripId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/order/get?page=$page',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({'trip_id': tripId, 'status': "accepted"}),
    );

    print('API Response: ${response?.body}');

    if (response != null && response.body['data'] != null) {
      print('Fetching trip list...');
      return PaginationModel.fromJson(
          response.body['data'], ShipmentModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }

////////////////////// FETCH SHIPMENT  PENDING ORDERS ///////////////

  Future<PaginationModel<OrderModel>?> fetchShipmentPendingIncomingOrderList({
    int? page,
    int? shipmentId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/order/get?page=$page',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap(
          {'shipment_id': shipmentId, 'status': "pending",'type':"incoming"}),
    );

    print('API Response: ${response?.body}');

    if (response != null && response.body['data'] != null) {
      print('Fetching order list...');

      // ✅ Extract only the list part
      return PaginationModel.fromJson(
          {'data': response.body['data']}, // Wrap the list inside a map
          OrderModel.fromJson);
    }

    print('API Response Message ::::::::::: ${response?.body['message']}');
    return null;
  }
////////////////////// FETCH SHIPMENT  PENDING OUTGOING ORDERS ///////////////

  Future<PaginationModel<OrderModel>?> fetchShipmentPendingOutgoingOrderList({
    int? page,
    int? shipmentId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/order/get?page=$page',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap(
          {'shipment_id': shipmentId, 'status': "pending",'type':"outgoing"}),
    );

    print('API Response: ${response?.body}');

    if (response != null && response.body['data'] != null) {
      print('Fetching order list...');

      // ✅ Extract only the list part
      return PaginationModel.fromJson(
          {'data': response.body['data']}, // Wrap the list inside a map
          OrderModel.fromJson);
    }

    print('API Response Message ::::::::::: ${response?.body['message']}');
    return null;
  }

  ////////////////////// FETCH SHIPMENT  ACCEPTED ORDERS ///////////////
  Future<PaginationModel<OrderModel>?> fetchShipmentAcceptedOrderList({
    int? shipmentId,
    int? page,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/order/get?page=$page',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap(
          {'shipment_id': shipmentId, 'status': "accepted"}),
    );

    print('API Response: ${response?.body}');

    if (response != null && response.body['data'] != null) {
      print('Fetching trip list...');
      return PaginationModel.fromJson(
          response.body['data'], OrderModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }
}
