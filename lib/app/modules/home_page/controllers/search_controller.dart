import 'package:get/get.dart';
import 'package:raynaa_app/app/modules/home_page/company_data.dart';
import 'package:raynaa_app/app/modules/home_page/company_model_fake.dart';


class SearchControllerLogic extends GetxController {
  var searchQuery = ''.obs;
  var filteredCompanies = <CompanyData>[].obs;

  final CompanyModelFake companyModelFake = CompanyModelFake();
  late List<CompanyData> allCompanies;

  SearchControllerLogic(String categoryName) {
    // Initialize the list based on category
    allCompanies = companyModelFake.getCompanies()
        .where((company) => company.category == categoryName).toList();
    filteredCompanies.value = allCompanies; // Initially show all companies
  }

  // Define setSearchQuery
  void setSearchQuery(String query) {
    searchQuery.value = query;
    if (query.isEmpty) {
      filteredCompanies.value = allCompanies; // Reset to all companies
    } else {
      filteredCompanies.value = allCompanies
          .where((company) =>
              company.name.toLowerCase().contains(query.toLowerCase()) ||
              company.location.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }
}
