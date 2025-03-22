

import 'package:raynaa_app/app/models/api_respoces.dart';

class depositModel extends ApiResponse {
  final String? deposit;

   depositModel({
     super.statusCode,
     super.message,
    this.deposit,
  });

  // تحويل JSON إلى WalletTransactionsListModel
  factory depositModel.fromJson(Map<String, dynamic> json) {
    return depositModel(
      statusCode: json['status'],
      message: json['message'],
      deposit: json['data'] ?? "",
         
    );
  }

  // تحويل WalletTransactionsListModel إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'status': statusCode,
      'message': message,
      'data': deposit
    };
  }
}