

import 'package:raynaa_app/app/models/api_respoces.dart';

class BalanceModel extends ApiResponse {
  final int? balance;

   BalanceModel({
     super.statusCode,
     super.message,
    this.balance,
  });

  // تحويل JSON إلى WalletTransactionsListModel
  factory BalanceModel.fromJson(Map<String, dynamic> json) {
    return BalanceModel(
      statusCode: json['status'],
      message: json['message'],
      balance: json['data'] ?? 00,
         
    );
  }

  // تحويل WalletTransactionsListModel إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'status': statusCode,
      'message': message,
      'data': balance
    };
  }
}