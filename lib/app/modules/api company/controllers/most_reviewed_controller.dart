// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:get/get.dart';
// import 'package:raynaa_app/app/core/styles/colors.dart';
// import 'package:raynaa_app/app/modules/api%20company/model/api_company_model.dart';

// class MostReviewedController extends GetxController {
//   var isLoading = true.obs;
//   var mostReviewedList = <ApiCompanyModelFake>[].obs;

//   @override
//   void onInit() {
//     fetchMostReviewedCompanies();
//     super.onInit();
//   }

//   void fetchMostReviewedCompanies() async {
//   try {
//     isLoading(true);
//     final response = await http.get(Uri.parse(''));
//     print(response.body);


//     if (response.statusCode == 200) {
//       List<dynamic> data = jsonDecode(response.body)['data']['most_reviewed'];
//       mostReviewedList.value = data.map((item) => ApiCompanyModelFake.fromJson(item)).toList();
//     } else {
//       // Handle error
//       print('Failed to load data');
//     }
//   } catch (e) {
//     // Handle exception
//     print('Error: $e');
//   } finally {
//     isLoading(false);
//   }
// }
// Color getRatingColor(double rating) {
//     if (rating >= 4) {
//       return MainColors.primaryColor;
//     } else if (rating >= 2 && rating < 4) {
//       return Colors.orange;
//     } else {
//       return Colors.red;
//     }
//   }

// }