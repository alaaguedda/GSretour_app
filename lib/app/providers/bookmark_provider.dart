import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/core/styles/http_client_service.dart';
import 'package:raynaa_app/app/models/api_respoces.dart';

import 'dart:io';
import 'package:dio/dio.dart' as dio;
import 'package:raynaa_app/app/models/bookmarked_company_model.dart';
import 'package:raynaa_app/app/models/company_detailed_model.dart';

class BookmarkProvider {
  Future<bool> submitBookmark({
    required companyId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/bookmarks',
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

  Future<bool> removeBookmark({
    required companyId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/bookmarks/delete',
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
   Future<BookmarkedCompanyList?> fetchBookmarkedCompanyList({
    int? categoryId,
    String? searchText,
    required Function onLoading,
    required Function onFinal,
  }) async {
    if (categoryId != 0) {print(' category id ::::::::::: $categoryId');};
    
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/bookmarks',
      requestType: HttpRequestTypes.get,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data:dio.FormData.fromMap( {
        if (categoryId != 0) 'category_id': categoryId,
         if (searchText != '') 'search': searchText
})
    );
    print('API Response: ${response?.body}');
    if (response != null && response.body['data'] != null) {
      return BookmarkedCompanyList.fromJson(response.body['data']);
    } else {
      return null;
    }
  }
}
