import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/navigator_button.dart';
import 'package:raynaa_app/app/core/components/items/reminder_box.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/add%20trip/views/add_trip_view.dart';
import 'package:raynaa_app/app/modules/add%20trip/views/transportation_type_view.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/google_map_controller.dart';
import 'package:raynaa_app/app/modules/home_page/views/google_map_view.dart';
import 'package:raynaa_app/app/modules/my%20trips/views/my_trip_view.dart';
import 'package:raynaa_app/app/modules/my%20wallet/views/my_wallet_view.dart';
import 'package:raynaa_app/app/modules/search%20orders/search_view.dart';
import 'package:raynaa_app/app/modules/seek%20help/seek_help_view.dart'; // For SVG handling

class HomeView extends StatelessWidget {
  final GoogleMapViewController googleMapViewController =
      Get.put(GoogleMapViewController());
  HomeView({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                MainColors.primaryColor, // Orange color
                MainColors.shadeColor, // Light orange color
              ],
              begin: Alignment.centerRight,
              end: Alignment.centerLeft,
            ),
          ),
        ),
        elevation: 0,
        toolbarHeight: 100.0.h,
        title: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 35.0.r,
                  backgroundImage: AssetImage(''), // Add your image path here
                ),
                Positioned(
                  bottom: 2.h,
                  right: 2.w,
                  child: Container(
                    width: 15.0.w,
                    height: 15.0.h,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 2.0.w,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(width: 10.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'userName',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'userType',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(2.0.r),
        child: Column(
          children: [
            SizedBox(
              height: 50.h,
            ),
            ReminderBox(
                title: 'تذكير',
                description: 'اذا لم تقم بالتسجيل قم بالتسجيل',
                buttonText: 'اكمال الملفات',
                onClose: () {Get.to(MyWalletView());}),
            SizedBox(height: 16.h),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        NavigatorButton(
                            svgPath: IconsConstatns.MyTrip,
                            indicatorText: 'رحلاتي',
                            onTap: () {
                              Get.to(MyTripView());
                            }),
                        NavigatorButton(
                            svgPath: IconsConstatns.addTrip,
                            indicatorText: 'اضافة رحلة',
                            onTap: () {
                              Get.to(TwoFieldPage());
                            }),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        NavigatorButton(
                            svgPath: IconsConstatns.seekHelp,
                            indicatorText: 'طلب اغاثة',
                            onTap: () {
                              Get.to(SeekHelpView());
                            }),
                        NavigatorButton(
                            svgPath: IconsConstatns.search,
                            indicatorText: 'البحث',
                            onTap: () {
                              Get.to(SearchView());
                            }),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
