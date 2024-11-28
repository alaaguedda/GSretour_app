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
import 'package:raynaa_app/app/models/category_model.dart';
import 'package:raynaa_app/app/models/company_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/modules/home_page/views/google_map_view.dart';

import 'package:raynaa_app/app/models/user_model.dart';
// Update the path according to your project structure

class UserProvider {
  Future<bool> updateUser({
    String? firstname,
    String? lastname,
    String? mobile,
    String? username,
    File? image,
    String? gender,
    String? dateOfBirth,
    required Function onLoading,
    required Function onFinal,
  }) async {
    // Log the input data before building the request
    print('Preparing to update user...');
    print('firstname: $firstname');
    print('lastname: $lastname');
    print('mobile: $mobile');
    print('username: $username');
    print('gender: $gender');
    print('dateOfBirth: $dateOfBirth');
    print('image: ${image != null ? image.path : 'No image provided'}');

    // Construct the FormData

    // Log the FormData to see what is being sent

    // Send the request
    print('Sending request to /user/profile/update...');
    final ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/user/profile/update',
      requestType: HttpRequestTypes.post,
      onLoading: onLoading,
      onFinal: onFinal,
      data: dio.FormData.fromMap({
        if (mobile != null && mobile.isNotEmpty) 'mobile': mobile,
        if (username != null && username.isNotEmpty) 'username': username,
        if (gender != null && gender.isNotEmpty) 'gender': gender,
        if (dateOfBirth != null && dateOfBirth.isNotEmpty)
          'date_of_birth': dateOfBirth,
        if (image != null)
          'image': await dio.MultipartFile.fromFile(
            image.path,
            filename: image.path.split('/').last,
          ),
      }),
    );

    // Log the response details
    if (response != null) {
      print('Response received.');
      print('Status code: ${response.statusCode}');
      print('Message: ${response.message}');
      print('Body: ${response.body}');
      return true;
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
    final response = await HttpClientService.sendRequest(
      endPoint: '/me', // Replace with your actual user API endpoint
      requestType: HttpRequestTypes.get,
      onLoading: onLoading,
      onFinal: onFinal,
      // header: {'Authorization': 'Bearer $token'},
    );

    if (response != null && response.body['data'] != null) {
      return UserModel.fromJson(response.body['data']);
    } else {
      return null; // Handle the case where user data is not fetched
    }
  }
}
