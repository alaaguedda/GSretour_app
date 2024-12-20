import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/profile/views/language_selector.dart';

class CustomDrawer extends StatelessWidget {
  final String avatarUrl = IconsConstatns.list; // Example Avatar URL
  final String userName = 'John Doe'; // Example User Name
  final String userType = 'Premium User'; // Example User Type

  @override
  Widget build(BuildContext context) {
    return AnimationAllDirection(
      direction: Direction.left,
      howFar: 400,
      delay: 400,
      child: Drawer(
        child: Container(
          color: Colors.orange, // Set background color to orange
          child: Column(
            children: [
              SizedBox(
                height: 70.h,
              ),
              // User Info Section
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Container(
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
                              color: Colors.white,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            userType,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.7),
                              fontSize: 16.sp,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Divider(color: Colors.white.withOpacity(0.4)), // Divider

              // Private Builders Section with Rows
              Expanded(
                child: ListView(
                  children: [
                    // List of rows
                    ...List.generate(
                      7, // 7 rows
                      (index) => _DrawerRowBuilder(
                        svgIconPath: IconsConstatns.list, // Change the SVG path
                        text: 'الصف ${index + 1}', // Change the text
                        onPressed: () {
                         showLanguageSelector(context);
                        },
                      ),
                    ),
                    SizedBox(
                      height: 110.h,
                    ),
                    // Divider
                    Divider(
                        color: Colors.white.withOpacity(0.4)), // Bottom Divider

                    // Final Row
                    Padding(
                      padding: EdgeInsets.all(16.0),
                      child: _DrawerRowBuilder(
                        svgIconPath:
                            IconsConstatns.about, // Example icon for final row
                        text: 'Final Row', // Final row label
                        onPressed: () {
                          print('Final Row pressed');
                        },
                      ),
                    ),
                  ],
                ),
              ),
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
        padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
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
