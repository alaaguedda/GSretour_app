
import 'package:raynaa_app/app/core/styles/http_client_service.dart';
import 'package:raynaa_app/app/models/user_model.dart';
// Update the path according to your project structure

class UserProvider {
  Future<UserModel?> fetchUser(String token) async {
    final response = await HttpClientService.sendRequest(
      endPoint: '/me', // Replace with your actual user API endpoint
      requestType: HttpRequestTypes.get,
      header: {'Authorization': 'Bearer $token'},
    );

    if (response != null && response.body != null) {
      return UserModel.fromJson(response.body);
    } else {
      return null; // Handle the case where user data is not fetched
    }
  }
}
