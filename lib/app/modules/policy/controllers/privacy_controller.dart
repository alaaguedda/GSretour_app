import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PrivacyController extends GetxController {
  var isLoadingPrivacyPolicy = true.obs;
  var isLoadingtermsOfUseHtml = true.obs;
  var isLoadingaboutAppHtml = true.obs;
  var privacyPolicyHtml = "".obs;
  var termsOfUseHtml = "".obs;
  var aboutAppHtml = "".obs;

  @override
  void onInit() {
    super.onInit();
    fetchPrivacyPolicy();
    fetchTermsOfUse();
    fetchAboutApp();
  }

  Future<void> fetchPrivacyPolicy() async {
    try {
      final response = await http.post(
        Uri.parse(
            'https://dev.gsretour.net/api/v1/documentation/get'), // fixed double slash
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'name': 'privacy_policy',
        }),
      );

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        privacyPolicyHtml.value = data['data'];
      } else {
        print('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      isLoadingPrivacyPolicy.value = false;
    }
  }

  Future<void> fetchTermsOfUse() async {
    try {
      final response = await http.post(
        Uri.parse(
            'https://dev.gsretour.net/api/v1/documentation/get'), // fixed double slash
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'name': 'terms_of_use',
        }),
      );

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        termsOfUseHtml.value = data['data'];
      } else {
        print('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      isLoadingtermsOfUseHtml.value = false;
    }
  }

  Future<void> fetchAboutApp() async {
    try {
      final response = await http.post(
        Uri.parse(
            'https://dev.gsretour.net/api/v1/documentation/get'), // fixed double slash
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'name': 'about_app',
        }),
      );

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        aboutAppHtml.value = data['data'];
      } else {
        print('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      isLoadingaboutAppHtml.value = false;
    }
  }
}
