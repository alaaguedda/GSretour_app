import 'package:intl/intl.dart';

class FinancialActivityModel {
  final int id;
  final double amount;
  final String paymentMethod;
  final String status;
  final String type;
  final String account;
  final String receipt;
  final String createdAt; // Full timestamp as string
  final String date; // Only the date (yyyy-MM-dd)
  final String time; // Only the time (HH:mm:ss)

  FinancialActivityModel({
    required this.id,
    required this.amount,
    required this.paymentMethod,
    required this.status,
    required this.type,
    required this.account,
    required this.receipt,
    required this.createdAt,
    required this.date,
    required this.time,
  });

  factory FinancialActivityModel.fromJson(Map<String, dynamic> json) {
    String formattedDateTime = '';
    String formattedDate = '';
    String formattedTime = '';

    if (json['created_at'] != null && json['created_at'].isNotEmpty) {
      try {
        DateTime parsedDate = DateTime.parse(json['created_at']);
        formattedDateTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(parsedDate); // Full date-time
        formattedDate = DateFormat('yyyy-MM-dd').format(parsedDate); // Extracted date
        formattedTime = DateFormat('HH:mm:ss').format(parsedDate); // Extracted time
      } catch (e) {
        formattedDateTime = json['created_at']; // Keep original string if parsing fails
        formattedDate = '';
        formattedTime = '';
      }
    }

    return FinancialActivityModel(
      id: json['id'] ?? -1,
      amount: (json['amount'] ?? 0).toDouble(),
      paymentMethod: json['payment_method'] ?? '',
      status: json['status'] ?? '',
      type: json['type'] ?? '',
      account: json['account'] ?? '',
      receipt: json['receipt'] ?? '',
      createdAt: formattedDateTime,
      date: formattedDate,
      time: formattedTime,
    );
  }
}
