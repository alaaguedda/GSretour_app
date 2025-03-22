import 'package:raynaa_app/app/models/api_respoces.dart';


class PaymentAccountInfoResponse extends ApiResponse {
  final String? ccp;
  final String? baridiMob;
  final String? formImage;
  final String? successUrl;
  final String? failureUrl;

   PaymentAccountInfoResponse({
    required super.statusCode,
    required super.message,
    required this.ccp,
    required this.baridiMob,
    required this.formImage,
    required this.successUrl,
    required this.failureUrl,
  });

  factory PaymentAccountInfoResponse.fromJson(Map<String, dynamic> json) {
    return PaymentAccountInfoResponse(
      statusCode: json['status'],
      message: json['message'],
      ccp: json['data'] != null ? json['data']['ccp'] : null,
      baridiMob: json['data'] != null ? json['data']['baridi_mob'] : null,
      formImage: json['data'] != null ? json['data']['form_image'] : null,
      successUrl: json['data'] != null ? json['data']['success_url'] : null,
      failureUrl: json['data'] != null ? json['data']['failure_url'] : null,
    );
  }
}
