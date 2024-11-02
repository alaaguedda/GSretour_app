import 'package:raynaa_app/app/core/constants/endpoint_constants.dart';
import 'package:raynaa_app/app/core/styles/http_client_service.dart';
import 'package:raynaa_app/app/models/api_respoces.dart';
import 'package:raynaa_app/app/models/notification_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';

class NotificationProvider {
  Future<PaginationModel<NotificationModel>?> getNotifications({
    required int page,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '${EndpointConstants.notification}?page=$page',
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
    required companyId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: 'notification/read',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: {
        'notification_id': companyId,
      },
    );

    if (response?.body != null) {
      return true;
    } else {
      return false;
    }
  }
}
