import 'company_data.dart';

class CompanyModelFake {
  List<CompanyData> _companies = [];

  CompanyModelFake() {
    // Initialize with some data including image URLs and categories
    _companies = [
      CompanyData(
        name: "TechCorp", 
        location: "New York", 
        rating: 4.5, 
        imageUrl: "https://picsum.photos/400/200?random=1",
        category: "Restaurant" ,// New field
        isRaynaa: true,
      ),
      CompanyData(
        name: "HealthInc", 
        location: "Los Angeles", 
        rating: 3.8, 
        imageUrl: "https://picsum.photos/400/200?random=2",
        category: "Restaurant",
        isRaynaa: true, // New field
      ),
      CompanyData(
        name: "EduPlus", 
        location: "San Francisco", 
        rating: 5.0, 
        imageUrl: "https://picsum.photos/400/200?random=3",
        category: "Restaurant",
        isRaynaa: true, // New field
      ),
      CompanyData(
        name: "MarketPlace", 
        location: "Chicago", 
        rating: 1.8, 
        imageUrl: "https://picsum.photos/400/200?random=4",
        category: "Restaurant",
        isRaynaa: true, // New field
      ),
      CompanyData(
        name: "InnovateX", 
        location: "Boston", 
        rating: 4.5, 
        imageUrl: "https://picsum.photos/400/200?random=5",
        category: "Bank",
        isRaynaa: false, // New field
      ),
      CompanyData(
        name: "FinTechPro", 
        location: "Miami", 
        rating: 2.7, 
        imageUrl: "https://picsum.photos/400/200?random=6",
        category: "Bank",
        isRaynaa: false, // New field
      ),
      CompanyData(
        name: "GreenSolutions", 
        location: "Austin", 
        rating: 4.4, 
        imageUrl: "https://picsum.photos/400/200?random=7",
        category: "Bank",
        isRaynaa: false, // New field
      ),
      CompanyData(
        name: "BlueOcean", 
        location: "Seattle", 
        rating: 4.9, 
        imageUrl: "https://picsum.photos/400/200?random=8",
        category: "Bank" ,
        isRaynaa: false,// New field
      ),
    ];
  }

  List<CompanyData> getCompanies() {
    return _companies;
  }
}
