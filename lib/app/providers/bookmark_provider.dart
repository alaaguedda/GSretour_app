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
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';

class BookmarkProvider{
  Future<bool> ToggleBookmark({ 
    int? itemId,
   
    required Function onLoading,
    required Function onFinal,
  }) async {
   
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/favorite/toggle',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        'id': itemId,
        
      }),
    );

    // Print the response for debugging
    print('Shipment response::: ${response?.body}');

    // Return true if the response body is not null
    return response?.body != null;
  }
}