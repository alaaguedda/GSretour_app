import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class ShareService {
  static const String SCHEME = "raynaa";
  static const String HOST = "company";
  static const String PLAYSTORE_URL =
      "https://play.google.com/store/apps/details?id=com.raynaa.raynaa_app";

  // Generate sharing link for a company - convert int to string here
  String generateCompanyShareLink(int companyId) {
    return 'https://www.raynaa.com/detail/$companyId';
  }

  // Share company function - using int for companyId
  Future<void> shareCompanyInSocial({
    required int companyId,
    String? companyName,
    String? companyDescription,
  }) async {
    final shareLink = generateCompanyShareLink(companyId);
    
    // Customize share message
    final shareMessage = '''
${companyName ?? 'Check out this amazing company'} on Raynaa!
${companyDescription ?? ''}

Download Raynaa to see more:
$shareLink
''';

    try {
      await Share.share(
        shareMessage.trim(),
        subject: 'Check out ${companyName ?? 'this company'} on Raynaa',
      );
    } catch (e) {
      print('Error sharing: $e');
    }
  }
}

// Usage example:
/*
final ShareService _shareService = ShareService();

IconButton(
  icon: SvgPicture.asset(
    IconsConstatns.share,
    color: Colors.white
  ),
  onPressed: () => _shareService.shareCompanyInSocial(
    companyId: 123,  // Now you can pass integer directly
    companyName: companyName,    // Optional
    companyDescription: description,  // Optional
  ),
),
*/