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

class CompanyProvider {
  /////////////////////
  Future<bool> submitCompany({
    int? categoryId = 0,
    String? companyName,
    String? description,
    String? address,
    String? domain,
    String? email,
    String? facebook,
    String? instagram,
    String? mobile,
    File? image,
    List<File>? pictures,
    required Function onLoading,
    required Function onFinal,
  }) async {
    List<dio.MultipartFile>? pictureFiles;

    // If pictures is not null and contains files, convert them to MultipartFile
    if (pictures != null && pictures.isNotEmpty) {
      // Use await to get the list of MultipartFile
      pictureFiles = await Future.wait(pictures.map((file) async {
        return dio.MultipartFile.fromFile(file.path, filename: file.path);
      })).then(
          (value) => value.toList()); // Ensuring we get a List<MultipartFile>
    }
    print(await LocalStorageService.loadData(
        key: StorageKeysConstants.userToken, type: DataTypes.string));
    print('the values $categoryId , $companyName , $description , $image');
    pictures!.forEach((element) {
      print(element);
    });
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/company/store',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        'name': companyName,
        'category_id': categoryId, // Nullable
        'description': description, // Nullable
        'address': address, // Address is null for now
        'email': 'email@example.com',
        if (domain != null && domain.isNotEmpty) 'domain': domain,
        'facebook_username': facebook,
        'instagram_username': instagram,
        'mobile': mobile,
        if (image != null)
          'image': await dio.MultipartFile.fromFile(image.path,
              filename: image!.path), // Uploading the logo

        for (int i = 0; i < pictures.length; i++)
          'pictures[$i]': await dio.MultipartFile.fromFile(pictures[i].path,
              filename: pictures[i].path),
      }),
    );

    print('okokok::: ${response?.body["company"]}');
    if (response?.body != null) {
      return true;
    } else {
      return false;
    }
  }
  /////////////////////////////////////

  Future<bool> UpdateCompany({
    int? categoryId = 0,
    int? companyId = -1,
    String? companyName,
    String? description,
    String? address,
    String? domain,
    String? email,
    String? facebook,
    String? instagram,
    String? mobile,
    File? image,
    List<File>? pictures,
    required Function onLoading,
    required Function onFinal,
  }) async {
    List<dio.MultipartFile>? pictureFiles;

    // If pictures is not null and contains files, convert them to MultipartFile
    // if (pictures != null && pictures.isNotEmpty) {
    //   // Use await to get the list of MultipartFile
    //   pictureFiles = await Future.wait(pictures.map((file) async {
    //     return dio.MultipartFile.fromFile(file.path, filename: file.path);
    //   })).then(
    //       (value) => value.toList()); // Ensuring we get a List<MultipartFile>
    // }
    // print(await LocalStorageService.loadData(
    //     key: StorageKeysConstants.userToken, type: DataTypes.string));
    // print('the values $categoryId , $companyName , $description , $image');
    // pictures!.forEach((element) {
    //   print(element);
    // });
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/company/update',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        'company_id': companyId,
        'name': companyName,
        'category_id': categoryId, // Nullable
        'description': description, // Nullable
        'address': address, // Address is null for now
        'email': 'email@example.com',
        'domain': domain,
        'facebook_username': facebook,
        'instagram_username': instagram,
        'mobile': mobile,
        // if (image != null)
        //   'image': await dio.MultipartFile.fromFile(image.path,
        //       filename: image!.path), // Uploading the logo

        // for (int i = 0; i < pictures.length; i++)
        //   'pictures[$i]': await dio.MultipartFile.fromFile(pictures[i].path,
        //       filename: pictures[i].path),
      }),
    );

    print('okokok::: ${response?.body["company"]}');
    if (response?.body != null) {
      return true;
    } else {
      return false;
    }
  }

//////////////////////////////////
  Future<PaginationModel<CompanyModel>?> fetchCompanyList({
    int? page,
    int? categoryId,
    String? searchText,
    String? companyType,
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
        endPoint: '/company/get?page=$page',
        requestType: HttpRequestTypes.post,
        onLoading: () => onLoading(),
        onFinal: () => onFinal(),
        data: dio.FormData.fromMap({
          if (categoryId != 0) 'category_id': categoryId,
          if (searchText != '') 'search': searchText,
          if (companyType != null && companyType.isNotEmpty)
            'type': companyType, // Improved condition
        }));
    print('API Response: ${response?.body}');
    if (response != null && response.body['data'] != null) {
      print(
          'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: fetchCompanyList :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      return PaginationModel.fromJson(
          response.body['data'], CompanyModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');

      return null;
    }
  }

  Future<CompanyList?> fetchMyCompanyList({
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
        endPoint: '/company/my',
        requestType: HttpRequestTypes.post,
        onLoading: () => onLoading(),
        onFinal: () => onFinal(),
        data: dio.FormData.fromMap({
          if (categoryId != 0) 'category_id': categoryId,
          if (searchText != '') 'search': searchText
        }));
    print('API Response: ${response?.body}');
    if (response != null && response.body['data'] != null) {
      return CompanyList.fromJson(response.body);
    } else {
      return null;
    }
  }

  Future<bool> DeleteCompany({
    required companyId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/company/delete',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: {
        'company_id': companyId,
      },
    );

    if (response?.body != null) {
      return true;
    } else {
      return false;
    }
  }
}
