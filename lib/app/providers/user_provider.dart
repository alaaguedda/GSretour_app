import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/_http/interface/request_base.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/core/styles/http_client_service.dart';
import 'package:raynaa_app/app/models/api_respoces.dart';

import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/google_map_view.dart';

import 'package:raynaa_app/app/models/user_model.dart';
// Update the path according to your project structure

class UserProvider {
  Future<bool> logoutUser({
    required Function onLoading,
    required Function onFinal,
  }) async {
    final ApiResponse? response = await HttpClientService.sendRequest(
        endPoint: "/auth/logout",
        requestType: HttpRequestTypes.get,
        onLoading: onLoading,
        onFinal: onFinal);
    if (response != null && response.body['data'] != null) {
      return true;
    } else {
      return false; // Handle the case where user data is not fetched
    }
  }

////////////////// DELET ACCOUNT ////////////////////////////
  Future<bool> deleteAccount({
    required Function onLoading,
    required Function onFinal,
  }) async {
    final ApiResponse? response = await HttpClientService.sendRequest(
        endPoint: "/account/delete",
        requestType: HttpRequestTypes.get,
        onLoading: onLoading,
        onFinal: onFinal);
    if (response != null) {
      return true;
    } else {
      return false; // Handle the case where user data is not fetched
    }
  }

///////////////

  Future<bool> updateUser({
    String? fullName,
    String? phoneNumber,
    String? password,
    String? confirmPassword,
    String? role,
    File? image,
    File? IdCard,
    File? selfieIdCard,
    required Function onLoading,
    required Function onFinal,
  }) async {
    // Log the input data before building the request
    print('Preparing to update user...');

    print('mobile: $phoneNumber');

    print('image: ${IdCard != null ? IdCard.path : 'No image provided'}');

    print('Sending request to /user/update...');
    final ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/account/update',
      requestType: HttpRequestTypes.post,
      onLoading: onLoading,
      onFinal: onFinal,
      data: dio.FormData.fromMap({
        if (fullName != null) 'name': fullName,
        if (phoneNumber != null) 'phone': phoneNumber,
        if (password != null && password.isNotEmpty) 'password': password,
        if (image != null)
          'image': await dio.MultipartFile.fromFile(
            image.path,
            filename: image.path.split('/').last,
          ),
        if (IdCard != null)
          'id_card': await dio.MultipartFile.fromFile(
            IdCard.path,
            filename: IdCard.path.split('/').last,
          ),
        if (selfieIdCard != null)
          'id_card_selfie': await dio.MultipartFile.fromFile(
            selfieIdCard.path,
            filename: selfieIdCard.path.split('/').last,
          ),
        if (role != null && role.isNotEmpty) 'role': role,
      }),
    );

    // Log the response details
    if (response != null) {
      print('Response received.');
      print('Status code: ${response.statusCode}');
      print('Message: ${response.message}');
      print('Body: ${response.body}');
      return true;
    } else if (response?.message ==
        "هذه الخانة phone <strong>مستخدمة بالفعل</strong>.") {
      SnackBarCustom(
              title: StringAssetsConstants.inputError,
              message: StringAssetsConstants.thisPhoneNumberIsAlreadyUsed)
          .show();

      return false;
    } else {
      print('Response is null. Request failed.');
      return false;
    }
  }

  //////////

  Future<UserModel?> fetchUser({
    required Function onLoading,
    required Function onFinal,
  }) async {
    print("🚀 [fetchUser] Initiating API request to fetch user data...");

    try {
      ApiResponse? response = await HttpClientService.sendRequest(
        endPoint: '/account/get',
        requestType: HttpRequestTypes.get,
        onLoading: onLoading,
        onFinal: onFinal,
        // header: {'Authorization': 'Bearer $token'},
      );

      print('this is raw respoooooooooooooooooooonse $response');

      if (response != null) {
        // Check if the response body is a String, and if so, decode it
        var decodedResponse;
        if (response.body is String) {
          decodedResponse = json.decode(response.body); // Decode it
        } else if (response.body is Map<String, dynamic>) {
          decodedResponse =
              response.body; // If it's already a Map, use it directly
        } else {
          throw Exception("Unexpected response format");
        }

        print(
            "✅ [fetchUser] API request successful! Full Response: $decodedResponse");

        if (decodedResponse.containsKey('data')) {
          return UserModel.fromJson(decodedResponse['data']);
        } else {
          print("⚠️ [fetchUser] Response does not contain 'data' key!");
        }
      } else {
        print("⚠️ [fetchUser] API request failed. Response is null.");
      }
    } catch (e) {
      print("❌ [fetchUser] Exception occurred: $e");
    }

    return null;
  }
}
