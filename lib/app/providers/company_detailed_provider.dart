import 'package:raynaa_app/app/core/styles/http_client_service.dart';
import 'package:raynaa_app/app/models/api_respoces.dart';
import 'package:raynaa_app/app/models/company_detailed_model.dart';

import 'dart:io';
import 'package:dio/dio.dart' as dio;

class CompanyDetailedProvider {
  // Fetch company details, reviews, and star counts in one request
  Future<CompanyDetailedList?> fetchCompanyDetailedList({
    required int companyId,
    required int rating,
    required Function onLoading,
    required Function onFinal,
  }) async {
    print('this is the rating ::::::::::::::::::::: $rating');
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/company/reviews',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: {
        'company_id': companyId,
        'rating': rating,
      },
    );

    print(
        'API Response from the provider ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: ${response?.body} ');

    if (response != null && response.body != null) {
      return CompanyDetailedList.fromJson(
          response.body); // Pass the whole response body
    } else {
      return null;
    }
  }


}
