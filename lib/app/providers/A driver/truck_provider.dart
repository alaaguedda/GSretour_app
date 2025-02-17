import 'dart:io';
import 'package:dio/dio.dart' as dio;
import 'package:raynaa_app/app/core/styles/http_client_service.dart';
import 'package:raynaa_app/app/models/api_respoces.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/truck_model.dart';

class TruckProvider {
  Future<bool> createTruck({
    required int categoryId,
    required int subcategoryId,
    required int truckTypeId,
    required String serialNumber,
    String? grayCard,
    String? drivingLicense,
    String? insuranceCertificate,
    required String insuranceExpiryDate,
    String? inspectionCertificate,
    required String nextInspectionDate,
    required int affiliatedWithAgency,
    String? agencyDocument,
    List<File>? images,
    required Function onLoading,
    required Function onFinal,
  }) async {
    List<dio.MultipartFile>? imageFiles;

    if (images != null && images.isNotEmpty) {
      imageFiles = await Future.wait(images.map((file) async {
        return dio.MultipartFile.fromFile(file.path, filename: file.path);
      })).then((value) => value.toList());
    }

    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: "/truck/create",
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        'category_id': categoryId,
        'subcategory_id': subcategoryId,
        'truck_type_id': truckTypeId,
        'serial_number': serialNumber,
        'gray_card': grayCard,
        'driving_license': drivingLicense,
        'insurance_certificate': insuranceCertificate,
        'insurance_expiry_date': insuranceExpiryDate,
        'inspection_certificate': inspectionCertificate,
        'next_inspection_date': nextInspectionDate,
        'affiliated_with_agency': affiliatedWithAgency,
        'agency_document': agencyDocument,
        if (imageFiles != null)
          for (int i = 0; i < imageFiles.length; i++)
            'images[$i]': imageFiles[i],
      }),
    );

    if (response?.body != null) {
      return true;
    } else {
      return false;
    }
  }

  Future<PaginationModel<CategoryModel>?> fetchCategories({
    int? page,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/category/get?page=$page',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
    );
    print('API Response: ${response?.body}');
    if (response != null && response.body['data'] != null) {
      return PaginationModel.fromJson(
          response.body['data'], CategoryModel.fromJson);
    } else {
      print('CATEGORY API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }

  Future<PaginationModel<SubcategoryModel>?> fetchSubCategories({
    int? page,
    int? categoryId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
        endPoint: '/subcategory/get?page=$page',
        requestType: HttpRequestTypes.post,
        onLoading: () => onLoading(),
        onFinal: () => onFinal(),
        data: dio.FormData.fromMap({
          'category_id': categoryId,
        }));
    print('API Response: ${response?.body}');
    if (response != null && response.body['data'] != null) {
      return PaginationModel.fromJson(
          response.body['data'], SubcategoryModel.fromJson);
    } else {
      print('SUBCATEGORY  API Response  ::::::::::: ${response?.body['message']}');
      return null;
    }
  }
  Future<PaginationModel<TruckTypeModel>?> fetchTruckType({
    int? page,
    int? categoryId,
    int? subCategory,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
        endPoint: '/truck/type/get?page=$page',
        requestType: HttpRequestTypes.post,
        onLoading: () => onLoading(),
        onFinal: () => onFinal(),
        data: dio.FormData.fromMap({
          'category_id': categoryId,
          'subcategory_id': subCategory,
        }));
    print('API Response: ${response?.body}');
    if (response != null && response.body['data'] != null) {
      return PaginationModel.fromJson(
          response.body['data'], TruckTypeModel.fromJson);
    } else {
      print(' TRUCK TYPE API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }
}
