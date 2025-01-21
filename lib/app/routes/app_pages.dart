import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:raynaa_app/app/modules/A%20driver/bookmark/views/bookmark_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/home_page_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/notification/views/notification_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/profile/views/profile_view.dart';
import 'package:raynaa_app/app/modules/sign_in/views/sign_in_view.dart';
import 'package:raynaa_app/app/modules/spalash/views/splash_view.dart';
part 'app_routes.dart';

class AppPages {
  AppPages._();
  static const INIITAL = Routes.SPLASH;

  static final routes = [
    GetPage(name: _Paths.SPLASH, page: () =>  SplashView()),
    GetPage(name: _Paths.SIGN_IN, page: () => SignInView()),
    GetPage(name: _Paths.Profile, page: () => ProfileView()),
    GetPage(name: _Paths.Notification, page: () => NotificationView()),
    
    GetPage(name: _Paths.Bookmark, page: () => BookmarkView()),
    GetPage(name: _Paths.HOME, page: () => HomeView())

  ];
}
