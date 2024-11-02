import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io';

void launchAnotherApp(String? userPhoneNumber) async {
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
