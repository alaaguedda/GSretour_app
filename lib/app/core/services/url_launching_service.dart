import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io';

void launchWhatsApp(String? userPhoneNumber) async {
  var phoneNumber = userPhoneNumber!.substring(1);
  var url = 'https://wa.me/+213$phoneNumber';
  if (!await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)) {
    String googlePlayUrl =
        'https://play.google.com/store/apps/details?id=com.whatsapp';
    if (await canLaunch(googlePlayUrl)) {
      await launch(googlePlayUrl);
    } else {
      // في حالة عدم القدرة على فتح متجر Google Play
      print('Could not launch $googlePlayUrl');
    }
    ;
  }

  
}


void launchPhoneApp(String? userPhoneNumber) async {
  if (userPhoneNumber != null && userPhoneNumber.isNotEmpty) {
    var phoneNumber = userPhoneNumber.startsWith('+')
        ? userPhoneNumber
        : '+213${userPhoneNumber.substring(1)}'; // Add country code if necessary

    var url = 'tel:$phoneNumber';
    if (!await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)) {
      print('Could not launch $url');
    }
  } else {
    print('Invalid phone number');
  }
}

void launchFacebook(String userName) async {
    if (userName.startsWith('http')) {
      // Extract the username from the URL by splitting on '/'
      userName = Uri.parse(userName).pathSegments.last;
    }
    var url = 'https://www.facebook.com/$userName';

    if (!await launchUrl(Uri.parse(url),
        mode: LaunchMode.externalApplication)) {
      String googlePlayUrl =
          'https://play.google.com/store/apps/details?id=com.facebook.katana';

      if (await canLaunch(googlePlayUrl)) {
        await launch(googlePlayUrl);
      } else {
        // في حالة عدم القدرة على فتح متجر Google Play
        print('Could not launch $googlePlayUrl');
      }
    }
  }

  void launchInstagram(String userName) async {
    if (userName.startsWith('http')) {
      // Extract the username from the URL by splitting on '/'
      userName = Uri.parse(userName).pathSegments.last;
    }
    var url = 'https://www.instagram.com/$userName';

    if (!await launchUrl(Uri.parse(url),
        mode: LaunchMode.externalApplication)) {
      String googlePlayUrl =
          'https://play.google.com/store/apps/details?id=com.instagram.android';

      if (await canLaunch(googlePlayUrl)) {
        await launch(googlePlayUrl);
      } else {
        // في حالة عدم القدرة على فتح متجر Google Play
        print('Could not launch $googlePlayUrl');
      }
    }
  }


void launchDomain(String domain) async {
  // Ensure the URL starts with 'http' or 'https' for a valid launch
  
    domain = '$domain';
  

  if (!await launchUrl(Uri.parse(domain),
      mode: LaunchMode.externalApplication)) {
    String googlePlayUrl =
        'https://play.google.com/store/apps/details?id=com.android.chrome';

    if (await canLaunch(googlePlayUrl)) {
      await launch(googlePlayUrl);
    } else {
      // In case Google Play Store cannot be opened
      print('Could not launch $googlePlayUrl');
    }
  }
}
