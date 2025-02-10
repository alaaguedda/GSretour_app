class AppSettingModel {
  final String serialNumberSettings;
  final String grayCardSettings;
  final String drivingLicenseSettings;
  final String insuranceCertificateSettings;
  final String insuranceExpiryDateSettings;
  final String inspectionCertificateSettings;
  final String nextInspectionDateSettings;
  final String affiliatedWithAgencySettings;

  AppSettingModel({
    required this.serialNumberSettings,
    required this.grayCardSettings,
    required this.drivingLicenseSettings,
    required this.insuranceCertificateSettings,
    required this.insuranceExpiryDateSettings,
    required this.inspectionCertificateSettings,
    required this.nextInspectionDateSettings,
    required this.affiliatedWithAgencySettings,
  });

  factory AppSettingModel.fromJson(Map<String, dynamic> json) {
    return AppSettingModel(
      serialNumberSettings: json['serial_number'] ?? '',
      grayCardSettings: json['gray_card'] ?? '',
      drivingLicenseSettings: json['driving_license'] ?? '',
      insuranceCertificateSettings: json['insurance_certificate'] ?? '',
      insuranceExpiryDateSettings: json['insurance_expiry_date'] ?? '',
      inspectionCertificateSettings: json['inspection_certificate'] ?? '',
      nextInspectionDateSettings: json['next_inspection_date'] ?? '',
      affiliatedWithAgencySettings: json['affiliated_with_agency'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'serial_number': serialNumberSettings,
      'gray_card': grayCardSettings,
      'driving_license': drivingLicenseSettings,
      'insurance_certificate': insuranceCertificateSettings,
      'insurance_expiry_date': insuranceExpiryDateSettings,
      'inspection_certificate': inspectionCertificateSettings,
      'next_inspection_date': nextInspectionDateSettings,
      'affiliated_with_agency': affiliatedWithAgencySettings,
    };
  }
}
