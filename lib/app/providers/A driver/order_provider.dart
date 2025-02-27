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
import 'package:raynaa_app/app/models/pagination_model.dart';

class ShipmentProvider {
  /////////////////////
  ///

  Future<bool> LinkTripWithShipment({
    int? shipmentId,
    int? TripId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/order/link',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        'order_id': shipmentId,
        'trip_id': TripId,
      }),
    );

    print('order response::: ${response?.body}');
    return response?.body != null;
  }

  //////////////////////////

  Future<bool> submitShipment({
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
      endPoint: '/order/create',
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

    print('order response::: ${response?.body}');
    return response?.body != null;
  }
  /////////////////////////////////////

//////////////////
  Future<bool> Updateorder({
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
      endPoint: '/order/update',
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

    print('order response::: ${response?.body}');
    return response?.body != null;
  }

//////////////////////////////////
  Future<PaginationModel<OrderModel>?> fetchOrderList({
    int? page,
    int? categoryId,
    String? searchText,
    String? orderType,
    required Function onLoading,
    required Function onFinal,
  }) async {
    if (categoryId != 0) {
      print(' category id ::::::::::: $categoryId');
    }
    ;
    // searchText != null || searchText != ''
    //     ? {print('this is search  ::::::::: $searchText')}
    //     : {print('no seach :::::::::::')};
    ApiResponse? response = await HttpClientService.sendRequest(
        endPoint: '/order/get?page=$page',
        requestType: HttpRequestTypes.post,
        onLoading: () => onLoading(),
        onFinal: () => onFinal(),
        data: dio.FormData.fromMap({
          if (categoryId != 0) 'category_id': categoryId,
          if (searchText != '') 'search': searchText,
          if (orderType != null && orderType.isNotEmpty)
            'type': orderType, // Improved condition
        }));
    print('API Response: ${response?.body}');
    if (response != null && response.body['data'] != null) {
      print(
          'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: fetchorderList :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      return PaginationModel.fromJson(
          response.body['data'], OrderModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');

      return null;
    }
  }

  Future<OrderModel?> fetchMyorderList({
    int? categoryId,
    String? searchText,
    required Function onLoading,
    required Function onFinal,
  }) async {
    if (categoryId != 0) {
      print(' category id ::::::::::: $categoryId');
    }
    ;

    ApiResponse? response = await HttpClientService.sendRequest(
        endPoint: '/order/my',
        requestType: HttpRequestTypes.post,
        onLoading: () => onLoading(),
        onFinal: () => onFinal(),
        data: dio.FormData.fromMap({
          if (categoryId != 0) 'category_id': categoryId,
          if (searchText != '') 'search': searchText
        }));
    print('API Response: ${response?.body}');
    if (response != null && response.body['data'] != null) {
      return OrderModel.fromJson(response.body);
    } else {
      return null;
    }
  }

  /////////

  Future<PaginationModel<OrderModel>?> fetchRecievedOrderList({
    int? page,
    int? categoryId,
    String? searchText,
    String? orderType,
    required Function onLoading,
    required Function onFinal,
  }) async {
    if (categoryId != 0) {
      print(' category id ::::::::::: $categoryId');
    }
    ;
    // searchText != null || searchText != ''
    //     ? {print('this is search  ::::::::: $searchText')}
    //     : {print('no seach :::::::::::')};
    ApiResponse? response = await HttpClientService.sendRequest(
        endPoint: '/order/get?page=$page',
        requestType: HttpRequestTypes.post,
        onLoading: () => onLoading(),
        onFinal: () => onFinal(),
        data: dio.FormData.fromMap({
          if (categoryId != 0) 'category_id': categoryId,
          if (searchText != '') 'search': searchText,
          if (orderType != null && orderType.isNotEmpty)
            'type': orderType, // Improved condition
        }));
    print('API Response: ${response?.body}');
    if (response != null && response.body['data'] != null) {
      print(
          'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: fetchorderList :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      return PaginationModel.fromJson(
          response.body['data'], OrderModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');

      return null;
    }
  }

  ///

  Future<bool> Deleteorder({
    required orderId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/order/delete',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: {
        'order_id': orderId,
      },
    );

    if (response?.body != null) {
      return true;
    } else {
      return false;
    }
  }
}
