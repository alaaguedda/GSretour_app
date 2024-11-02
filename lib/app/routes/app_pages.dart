import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/modules/RAYNAALIK/views/raynaalik_view.dart';
import 'package:raynaa_app/app/modules/bookmark/views/bookmark_view.dart';
import 'package:raynaa_app/app/modules/home_page/views/home_page_view.dart';
import 'package:raynaa_app/app/modules/notification/views/notification_view.dart';
import 'package:raynaa_app/app/modules/profile/views/profile_view.dart';
import 'package:raynaa_app/app/modules/sign_in/views/sign_in_view.dart';
import 'package:raynaa_app/app/modules/spalash/views/splash_view.dart';
part 'app_routes.dart';

class AppPages {
  AppPages._();
  static const INIITAL = Routes.SPLASH;

  static final routes = [
    GetPage(name: _Paths.SPLASH, page: () => const SplashView()),
    GetPage(name: _Paths.SIGN_IN, page: () => SignInView()),
    GetPage(name: _Paths.Profile, page: () => ProfileView()),
    GetPage(name: _Paths.Notification, page: () => NotificationView()),
    GetPage(name: _Paths.Raynaalik, page: () => RaynaalikView()),
    GetPage(name: _Paths.Bookmark, page: () => BookmarkView()),
    GetPage(name: _Paths.HOME, page: () => HomeView())

  ];
}
