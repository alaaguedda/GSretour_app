import 'package:raynaa_app/app/core/styles/http_client_service.dart';
import 'package:raynaa_app/app/models/api_respoces.dart';
import 'package:raynaa_app/app/models/app_setting_model.dart';

class AppSettingsProvider {
  Future<AppSettingModel?> getAppSettings({
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/setting/get',
      requestType: HttpRequestTypes.post,
       onLoading: () => onLoading(),
      onFinal: () => onFinal(),
    );
     print('API Response: ${response?.body}');
    if(response != null && response.body['data'] != null){
      return AppSettingModel.fromJson(response.body['data']);
    }else{
      return null;
    }
    
  }
}
