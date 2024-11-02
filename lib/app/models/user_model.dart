class UserModel {
  final int id;
  final String? firstname;
  final String? lastname;
  final String username;
  final String email;
  final String? mobile;
  final String? image;
  final String? address;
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
    this.image,
    this.address,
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
      image: json['image'],
      address: json['address'],
      status: json['status'],
      role: json['role'],
      fcmToken: json['fcm_token'],
      
    );
  }
}
