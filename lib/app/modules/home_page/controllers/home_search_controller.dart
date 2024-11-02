import 'package:get/get.dart';

import 'package:raynaa_app/app/modules/home_page/company_data.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/company_controller.dart';

class HomeSearchController extends GetxController {
  final CompanyController companyController = CompanyController();
  var companies = <CompanyData>[].obs;
  var filteredCompanies = <CompanyData>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Load companies
    filteredCompanies.value = companies; // Initialize with all companies
  }

  void filterCompanies(String query) {
    if (query.isEmpty) {
      filteredCompanies.value = companies; // Show all when query is empty
    } else {
      filteredCompanies.value = companies.where((company) {
        return company.name.toLowerCase().contains(query.toLowerCase()) ||
               company.location.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
  }
}
