import 'dart:io';
import 'package:dio/dio.dart' as dio;
import 'package:raynaa_app/app/core/styles/http_client_service.dart';
import 'package:raynaa_app/app/models/api_respoces.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/truck_model.dart';

class TruckProvider {
  //////////////////////// FETCH TRUCK ///////////////////////////
  Future<TruckModel?> fetchTruck({
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/truck/get',
      requestType: HttpRequestTypes.get,
      onLoading: onLoading,
      onFinal: onFinal,
    );

    if (response != null && response.body['status'] == 1) {
      var responseData = response.body['data']; // Extract the main data object
      if (responseData != null) {
        print('🛠 Extracting trck data: $responseData'); // Debugging
        return TruckModel.fromJson(
            responseData); // Parse the trip object directly
      }
    }
    return null;
  }

  Future<bool> createTruck({
    int? categoryId, // Made nullable
    int? subcategoryId,
    int? truckTypeId,
    String? serialNumber,
    File? grayCard,
    File? drivingLicense,
    File? insuranceCertificate,
    String? insuranceExpiryDate,
    File? inspectionCertificate,
    String? nextInspectionDate,
    int? affiliatedWithAgency,
    File? agencyDocument,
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

    // ✅ **Only send values if they are not null or empty**
    Map<String, dynamic> formData = {
      if (categoryId != null) 'category_id': categoryId,
      if (subcategoryId != null) 'subcategory_id': subcategoryId,
      if (truckTypeId != null) 'truck_type_id': truckTypeId,
      if (serialNumber != null && serialNumber.isNotEmpty)
        'serial_number': serialNumber,
      if (grayCard != null)
        'gray_card': await dio.MultipartFile.fromFile(grayCard.path,
            filename: grayCard.path),
      if (drivingLicense != null)
        'driving_license': await dio.MultipartFile.fromFile(drivingLicense.path,
            filename: drivingLicense.path),
      if (insuranceCertificate != null)
        'insurance_certificate': await dio.MultipartFile.fromFile(
            insuranceCertificate.path,
            filename: insuranceCertificate.path),
      if (insuranceExpiryDate != null && insuranceExpiryDate.isNotEmpty)
        'insurance_expiry_date': insuranceExpiryDate,
      if (inspectionCertificate != null)
        'inspection_certificate': await dio.MultipartFile.fromFile(
            inspectionCertificate.path,
            filename: inspectionCertificate.path),
      if (nextInspectionDate != null && nextInspectionDate.isNotEmpty)
        'next_inspection_date': nextInspectionDate,
      if (affiliatedWithAgency != null)
        'affiliated_with_agency': affiliatedWithAgency,
      if (agencyDocument != null)
        'agency_document': await dio.MultipartFile.fromFile(agencyDocument.path,
            filename: agencyDocument.path),
      if (imageFiles != null)
        for (int i = 0; i < imageFiles.length; i++) 'images[$i]': imageFiles[i],
    };

    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: "/truck/create",
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap(formData),
    );

    return response?.body != null;
  }

////////  UPDATE TRUCK
  ///
  Future<bool> updateTruck({
    int? categoryId, // Made nullable
    int? subcategoryId,
    int? truckTypeId,
    String? serialNumber,
    File? grayCard,
    File? drivingLicense,
    File? insuranceCertificate,
    String? insuranceExpiryDate,
    File? inspectionCertificate,
    String? nextInspectionDate,
    int? affiliatedWithAgency,
    File? agencyDocument,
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

    // ✅ **Only send values if they are not null or empty**
    Map<String, dynamic> formData = {
      if (categoryId != null) 'category_id': categoryId,
      if (subcategoryId != null) 'subcategory_id': subcategoryId,
      if (truckTypeId != null) 'truck_type_id': truckTypeId,
      if (serialNumber != null && serialNumber.isNotEmpty)
        'serial_number': serialNumber,
      if (grayCard != null)
        'gray_card': await dio.MultipartFile.fromFile(grayCard.path,
            filename: grayCard.path),
      if (drivingLicense != null)
        'driving_license': await dio.MultipartFile.fromFile(drivingLicense.path,
            filename: drivingLicense.path),
      if (insuranceCertificate != null)
        'insurance_certificate': await dio.MultipartFile.fromFile(
            insuranceCertificate.path,
            filename: insuranceCertificate.path),
      if (insuranceExpiryDate != null && insuranceExpiryDate.isNotEmpty)
        'insurance_expiry_date': insuranceExpiryDate,
      if (inspectionCertificate != null)
        'inspection_certificate': await dio.MultipartFile.fromFile(
            inspectionCertificate.path,
            filename: inspectionCertificate.path),
      if (nextInspectionDate != null && nextInspectionDate.isNotEmpty)
        'next_inspection_date': nextInspectionDate,
      if (affiliatedWithAgency != null)
        'affiliated_with_agency': affiliatedWithAgency,
      if (agencyDocument != null)
        'agency_document': await dio.MultipartFile.fromFile(agencyDocument.path,
            filename: agencyDocument.path),
      if (imageFiles != null)
        for (int i = 0; i < imageFiles.length; i++) 'images[$i]': imageFiles[i],
    };

    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: "/truck/update",
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap(formData),
    );

    return response?.body != null;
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
      print(
          'CATEGORY API Response Message ::::::::::: ${response?.body['message']}');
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
      print(
          'SUBCATEGORY  API Response  ::::::::::: ${response?.body['message']}');
      return null;
    }
  }

  Future<PaginationModel<TruckTypeModel>?> fetchTruckType({
    int? page,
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
          'subcategory_id': subCategory,
        }));
    print('API Response: ${response?.body}');
    if (response != null && response.body['data'] != null) {
      return PaginationModel.fromJson(
          response.body['data'], TruckTypeModel.fromJson);
    } else {
      print(
          ' TRUCK TYPE API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }
}
