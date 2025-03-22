

import 'package:http/http.dart';
import 'package:raynaa_app/app/models/api_respoces.dart';

class WalletTransactionsListModel extends ApiResponse {
  final List<WalletTransactionsModel>? transactions;

   WalletTransactionsListModel({
     super.statusCode,
     super.message,
    this.transactions,
  });

  // تحويل JSON إلى WalletTransactionsListModel
  factory WalletTransactionsListModel.fromJson(Map<String, dynamic> json) {
    return WalletTransactionsListModel(
      statusCode: json['status'],
      message: json['message'],
      transactions: json['data'] != null
          ? (json['data'] as List<dynamic>)
              .map((transaction) =>
                  WalletTransactionsModel.fromJson(transaction as Map<String, dynamic>))
              .toList()
          : [],
    );
  }

  // تحويل WalletTransactionsListModel إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'status': statusCode,
      'message': message,
      'data': transactions?.map((transaction) => transaction.toJson()).toList() ?? [],
    };
  }
}
class WalletTransactionsModel {
  String? title;
  DateTime? time;
  double? amount;
  String? type;
    String? status;
      String? description;
         

  WalletTransactionsModel({this.title, this.time, this.amount, this.type});

  WalletTransactionsModel.fromJson(Map<String, dynamic> json) {
    title = json['description'];
    time = json['created_at'] != null ? DateTime.parse(json['created_at']) : null;
    amount = json['amount'] != null ? double.tryParse(json['amount'].toString()) : null;
    type = json['type'];
    status=json["status"];
    description=json["description"];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['time'] = time?.toIso8601String().replaceFirst('T', ' ').substring(0, 16);
    data['amount'] = amount;
    data['type'] = type;
    data["description"]=description;
    data["status"]=status;
    return data;
  }
}