import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/services/google_sign_in_service.dart';
import 'package:raynaa_app/app/core/services/local_notification_service.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/core/services/location_tracker_service.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/utils/translation_util.dart';
import 'package:raynaa_app/app/core/utils/translations/translation.dart';
import 'package:raynaa_app/app/core/utils/translations/translations_assets_reader';
import 'package:raynaa_app/app/models/push_notification_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/truck_controller.dart';
import 'package:raynaa_app/app/modules/sign_in/views/sign_in_view.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:raynaa_app/app/modules/spalash/views/splash_view.dart';
import 'package:raynaa_app/app/routes/app_bindings.dart';
import 'package:raynaa_app/app/routes/app_pages.dart';
import 'package:raynaa_app/app/controllers/user_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/main_page.dart';
import 'dart:convert';

/////////////////

late final FirebaseMessaging _messaging;

Future _firebaseMessagingBackgroundHandler(RemoteMessage message) async {}

Future<void> requestAndRegisterNotification() async {
  await Firebase.initializeApp(options: const FirebaseOptions(
      apiKey: "AIzaSyCH9Cd6BQcOCfVEJEjMpaHi14MvMl0jytM", // Your API Key
      appId: "1:66146581814:android:6fcd4d033a7f55aa598797", // Your App ID
      messagingSenderId: "66146581814", // Your Messaging Sender ID
      projectId: "gs-retour", // Your Project ID
    ),);

  FirebaseMessaging messaging = FirebaseMessaging.instance;
  messaging.getToken().then((token) async {
    print('firebase token: ${token}');

    if (await LocalStorageService.loadData(
            key: StorageKeysConstants.fcmToken, type: DataTypes.string) ==
        null) {
      LocalStorageService.saveData(
          key: StorageKeysConstants.fcmToken,
          type: DataTypes.string,
          value: token);
    }
    print(
        'device token is::::::: ${await LocalStorageService.loadData(key: StorageKeysConstants.fcmToken, type: DataTypes.string)}');
  });

  // 2. Instantiate Firebase Messaging
  _messaging = FirebaseMessaging.instance;
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // 3. On iOS, this helps to take the user permissions
  NotificationSettings settings = await _messaging.requestPermission(
    alert: true,
    badge: true,
    provisional: false,
    sound: true,
  );

  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    String? token = await _messaging.getToken();
    print("The token is " + token!);
    // For handling the received notifications
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print(message.notification?.body);
      // Parse the message received
      PushNotificationModel notification = PushNotificationModel(
        title: message.notification?.title,
        body: message.notification?.body,
      );
      LocalNotificationService.showNotification(
          title: notification.title, body: notification.body);
    });
  }
}

Future<void> fetchAndStoreUserLocation() async {
  bool serviceEnabled;
  LocationPermission permission;

  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    print('Location services are disabled.');
    return;
  }

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      print('Location permission denied.');
      return;
    }
  }

  if (permission == LocationPermission.deniedForever) {
    print('Location permission denied forever.');
    return;
  }

  try {
    Position position = await Geolocator.getCurrentPosition();
    // Save location in storage or a service
    await LocalStorageService.saveData(
      key: StorageKeysConstants.userLocation,
      type: DataTypes.string,
      value: jsonEncode({'lat': position.latitude, 'lng': position.longitude}),
    );
    print(
        'User location fetched and stored: ${position.latitude}, ${position.longitude}');
  } catch (e) {
    print('Failed to fetch user location: $e');
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  Get.put(UserController()); 
  await requestAndRegisterNotification();
  
  // await fetchAndStoreUserLocation(); // Fetch location during app initialization
  LocalNotificationService.initialize();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyCH9Cd6BQcOCfVEJEjMpaHi14MvMl0jytM", // Your API Key
      appId: "1:66146581814:android:6fcd4d033a7f55aa598797", // Your App ID
      messagingSenderId: "66146581814", // Your Messaging Sender ID
      projectId: "gs-retour", // Your Project ID
    ),
  );

  //  Get.put(GoogleSignInService());
   Get.put(TripController());
   Get.put(RenterShipmentController());
     Get.put(LocationTracker()); // Should be available app-wide

  // Get.put(LocationTracker());
  
  await TranslationsAssetsReader.initialize();
  await TranslationUtil.initialize();
  await initializeDateFormatting();
    // await autoLogout();

  runApp(const MyApp());

  // Start tracking location
  // await Geolocator.requestPermission()
  //     .then((value) {})
  //     .onError((error, stackTrace) async {
  //   await Geolocator.requestPermission();
  //   print("ERROR" + error.toString());
  // });

  // final LocationTracker locationTracker = Get.put(LocationTracker()) ;
  // locationTracker.startTracking();

  // Perform initialization
}

Future<void> autoLogout() async {
  try {
    final googleSignInService =
        Get.find<GoogleSignInService>(); // Get the instance
    final userController = Get.find<UserController>(); // Get the instance

    await googleSignInService.signOut();
    await userController.logoutUser();
    Get.offAll(SplashView()); // Navigate to SplashView after logout
  } catch (e) {
    print('Error during auto logout: $e');
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: ScreenUtilInit(
        designSize: const Size(428, 926),
        minTextAdapt: true,
        builder: (context, child) {
          return GetMaterialApp(
            initialBinding: AppBindings(),
            onInit: () async {
              print('this is current lang ::::::::::::::::::::::::::::::::');
              print(await LocalStorageService.loadData(
                  key: StorageKeysConstants.localeLang,
                  type: DataTypes.string));
              print('this is current lang ::::::::::::::::::::::::::::::::');
            },
            getPages: AppPages.routes,
            initialRoute: AppPages.INIITAL,
            locale: TranslationUtil.currentLang,
            translations: Translation(),
            debugShowCheckedModeBanner: false,
            fallbackLocale: Locale('ar'),
            title: 'Flutter Demo',
            theme: ThemeData(
              colorScheme:
                  ColorScheme.fromSeed(seedColor: MainColors.primaryColor),
              useMaterial3: true,
            ),
            defaultTransition:
                Transition.leftToRight, // Set a global transition
            transitionDuration: Duration(milliseconds: 250),
            home: child,
          );
        },
        child: SplashView(), // Set the initial view
      ),
    );
  }
}
