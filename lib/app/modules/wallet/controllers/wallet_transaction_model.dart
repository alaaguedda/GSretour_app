import 'package:raynaa_app/app/models/trip_model.dart';

class WalletTransactionModel {
  final int id;
  final int invoiceId;
  final double totalAmount;
  final double taxAmount;
  final TripModel trip;

  WalletTransactionModel({
    required this.id,
    required this.invoiceId,
    required this.totalAmount,
    required this.taxAmount,
    required this.trip,
  });

  factory WalletTransactionModel.fromJson(Map<String, dynamic> json) {
    return WalletTransactionModel(
      id: json['id'] ?? -1,
      invoiceId: json['invoice_id'] ?? -1,
      totalAmount: (json['total_amount'] ?? 0).toDouble(),
      taxAmount: (json['tax_amount'] ?? 0).toDouble(),
      trip: TripModel.fromJson(json['trip'] ?? {}),
    );
  }
}


