class InvoiceModel {
  final int id;
  final String month;
  final double totalAmount;
  final double taxAmount;
  final String invoiceStatus;

  InvoiceModel({
    required this.id,
    required this.month,
    required this.totalAmount,
    required this.taxAmount,
    required this.invoiceStatus,
  });

  factory InvoiceModel.fromJson(Map<String, dynamic> json) {
    return InvoiceModel(
      id: json['id'] ?? -1,
      month: json['month'] ?? '',
      totalAmount: (json['total_amount'] ?? 0).toDouble(),
      taxAmount: (json['tax_amount'] ?? 0).toDouble(),
      invoiceStatus: json['status'] ?? '',
    );
  }
}
