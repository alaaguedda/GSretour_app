import 'package:raynaa_app/app/models/api_respoces.dart';

class WalletModel extends ApiResponse {
  final double? balance;

  WalletModel({
    super.statusCode,
    super.message,
    this.balance,
  });

  // تحويل JSON إلى WalletModel
  factory WalletModel.fromJson(Map<String, dynamic> json) {
    return WalletModel(
      statusCode: json['status'],
      message: json['message'],
      balance: json['data'] != null ? json['data']['balance'] ?? 0.0 : 0.0,
    );
  }

  // تحويل WalletModel إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'status': statusCode,
      'message': message,
      'data': {
      'balance': balance,
      }
    };
  }
}
