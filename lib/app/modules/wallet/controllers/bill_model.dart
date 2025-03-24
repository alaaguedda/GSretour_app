import 'package:raynaa_app/app/models/trip_model.dart';

class InvoiceModel {
  final double income;
  final double expense;

  InvoiceModel({
    required this.income,
    required this.expense,
    
    
  });

  factory InvoiceModel.fromJson(Map<String, dynamic> json) {
    return InvoiceModel(
      income: json['income'] ?? -1,
      expense: json['expense'] ?? -1,
     
    );
  }
}
