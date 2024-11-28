class UserModel {
  final int id;
  final String? firstname;
  final String? lastname;
  final String username;
  final String email;
  final String? mobile;
  final String? gender;
  final String? dateOfBirth;
  final String? image;
  final Address? address; // Use a nested model for address
  final int status;
  final int role;
  final String? fcmToken;

  UserModel({
    required this.id,
    this.firstname,
    this.lastname,
    required this.username,
    required this.email,
    this.mobile,
    this.gender,
    this.dateOfBirth,
    this.image,
    this.address, // Updated to use the Address model
    required this.status,
    required this.role,
    this.fcmToken,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      firstname: json['firstname'],
      lastname: json['lastname'],
      username: json['username'],
      email: json['email'],
      mobile: json['mobile'],
      gender: json['gender'],
      dateOfBirth: json['date_of_birth'],
      image: json['image'],
      address: json['address'] != null
          ? Address.fromJson(json['address']) // Parse the nested address object
          : null,
      status: json['status'],
      role: json['role'],
      fcmToken: json['fcm_token'],
    );
  }
}

class Address {
  final String? country;
  final String? address;
  final String? state;
  final String? zip;
  final String? city;

  Address({
    this.country,
    this.address,
    this.state,
    this.zip,
    this.city,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      country: json['country'],
      address: json['address'],
      state: json['state'],
      zip: json['zip'],
      city: json['city'],
    );
  }
}
