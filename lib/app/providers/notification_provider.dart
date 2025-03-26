import 'package:flutter/material.dart';
import 'package:raynaa_app/app/core/constants/endpoint_constants.dart';
import 'package:raynaa_app/app/core/styles/http_client_service.dart';
import 'package:raynaa_app/app/models/api_respoces.dart';
import 'package:raynaa_app/app/models/notification_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';

class NotificationProvider {
  Future<PaginationModel<NotificationModel>?> fetchNotifications({
    required int page,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/notification/get?page=$page',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
    );
    if (response?.body != null) {
      return PaginationModel.fromJson(
          response?.body["data"], NotificationModel.fromJson);
    }
    onFinal();
    return null;
}

  Future<bool> NotificationRead({
    required NotificationId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: 'notification/read',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: {
        'notification_id': NotificationId,
      },
    );

    if (response?.body != null) {
      return true;
    } else {
      return false;
    }
  }
}
