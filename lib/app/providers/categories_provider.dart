import 'package:get/get.dart';
import 'package:raynaa_app/app/core/styles/http_client_service.dart';
import 'package:raynaa_app/app/models/api_respoces.dart';
import 'package:raynaa_app/app/models/category_model.dart';


class CategoryProvider {
  Future<CategoryList?> fetchCategoryList({
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/category/get',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
    );

    if (response != null && response.body['data'] != null) {
      return CategoryList.fromJson(response.body['data']);
    } else {
      return null;
    }
  }
}

