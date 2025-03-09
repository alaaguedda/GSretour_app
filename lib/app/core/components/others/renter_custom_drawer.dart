import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/faded_divider.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20renter/my%20shipment/views/renter_my_shipment_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/views/my_trip_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/my_wallet_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/profile/views/edit_vehical_information_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/profile/views/language_selector.dart';

class RenterCustomDrawer extends StatelessWidget {
  final String avatarUrl = IconsConstatns.list; // Example Avatar URL
  final String userName = 'عيسى علي'; // Example User Name
  final String userType = 'سائق'; // Example User Type

  @override
  Widget build(BuildContext context) {
    return AnimationAllDirection(
      direction: Direction.left,
      howFar: 400,
      delay: 400,
      child: Drawer(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerRight,
              end: Alignment.centerLeft,
              colors: [
                MainColors.primaryColor, // Starting color
                Color.fromARGB(215, 253, 158, 25), // Ending color
              ],
            ),
          ),
          child: Column(
            children: [
              SizedBox(height: 70.h),
              // User Info Section
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 60.r,
                      backgroundImage: AssetImage(avatarUrl), // Avatar image
                    ),
                    SizedBox(width: 16.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          userName,
                          style: TextStyle(
                            fontFamily: FontsFamilyAssetsConstants.extraBold,
                            color: Colors.white,
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          userType,
                          style: TextStyle(
                            fontFamily: FontsFamilyAssetsConstants.bold,
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 16.sp,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              FadedDivider(
                color: Color.fromARGB(255, 255, 239, 192),
                thickness: 2.3,
                width: 350.w,
              ), // Divider

              // Individually Added Rows
              Expanded(
                child: ListView(
                  children: [
                    _DrawerRowBuilder(
                      svgIconPath: IconsConstatns.profile,
                      text: StringAssetsConstants.profile,
                      onPressed: () {},
                    ),
                    
                    _DrawerRowBuilder(
                      svgIconPath: IconsConstatns.myOrders,
                      text:StringAssetsConstants.myOrders,
                      onPressed: () {
                        Get.to(RenterMyShipmentView());
                      },
                    ),
                    
                    _DrawerRowBuilder(
                      svgIconPath: IconsConstatns.conditions,
                      text: StringAssetsConstants.termsOfCondition,
                      onPressed: () {
                        
                      },
                    ),
                    _DrawerRowBuilder(
                      svgIconPath: IconsConstatns.about,
                      text: StringAssetsConstants.aboutApp,
                      onPressed: () {
                        
                      },
                    ),
                    _DrawerRowBuilder(
                      svgIconPath: IconsConstatns.share,
                      text: StringAssetsConstants.shareApp,
                      onPressed: () {
                        
                      },
                    ),
                    _DrawerRowBuilder(
                      svgIconPath: IconsConstatns.about,
                      text: StringAssetsConstants.FAQ,
                      onPressed: () {
                        
                      },
                    ),
                    _DrawerRowBuilder(
                      svgIconPath: IconsConstatns.language,
                      text: StringAssetsConstants.changeLanguage,
                      onPressed: () {
                        showLanguageSelector(context);
                      },
                    ),
                  ],
                ),
              ),
              FadedDivider(
                color: Color.fromARGB(255, 255, 239, 192),
                thickness: 2.3,
                width: 350.w,
              ),
              Container(
                height: 90.h,
                color: MainColors.transparentColor,
                child: _DrawerRowBuilder(
                    svgIconPath: IconsConstatns.list,
                    text: StringAssetsConstants.signout,
                    onPressed: () {}),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerRowBuilder extends StatelessWidget {
  final String svgIconPath; // Path for the SVG icon
  final String text; // Text to display in the row
  final VoidCallback onPressed; // Function for the row press action

  const _DrawerRowBuilder({
    required this.svgIconPath,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed, // Call the onPressed function when tapped
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 14.0.h, horizontal: 18.0.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SvgPicture.asset(
                  svgIconPath, // Dynamic SVG path for each row
                  width: 24.w,
                  height: 24.h,
                  color: Colors.white,
                ),
                SizedBox(width: 16.w),
                Text(
                  text, // Dynamic text for each row
                  style: TextStyle(
                    fontFamily: FontsFamilyAssetsConstants.bold,
                    color: Colors.white,
                    fontSize: 18.sp,
                  ),
                ),
              ],
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
              size: 20.sp,
            ),
          ],
        ),
      ),
    );
  }
}
