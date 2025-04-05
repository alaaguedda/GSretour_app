// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// class PrivacyPolicyHtmlController extends GetxController {
//   var isLoading = true.obs;
//   var privacyPolicyHtml = "".obs;

//   @override
//   void onInit() {
//     super.onInit();
//     fetchPrivacyPolicy();
//   }

//   Future<void> fetchPrivacyPolicy() async {
//     try {
//       // Replace this with your actual API URL
//       final response = await http.get(Uri.parse('https://raynaa.com/api/v1/policy/service'));

//       if (response.statusCode == 200) {
//         var data = json.decode(response.body);
//         privacyPolicyHtml.value = data['data']['details'];
//       } else {
//         // Handle error
//         print('Failed to load data');
//       }
//     } catch (e) {
//       print('Error: $e');
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }
