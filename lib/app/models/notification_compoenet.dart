import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class NotificationCompoenet extends StatelessWidget {
  
   NotificationCompoenet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 96.h,
      width: 450.w,
      child: Row(
        textDirection: TextDirection.ltr,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 10,top: 10).r,
            child: Container(
              decoration: BoxDecoration(
                  color: MainColors.whiteColor.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20.r)),
              width: 290,
              height: 70,
              child: Center(
                  child: Padding(
                padding: const EdgeInsets.all(12.0).r,
                child: Text(
                    '',
                    style: TextStyle(fontFamily: FontsFamilyAssetsConstants.bold),
                    overflow: TextOverflow.ellipsis),
              )),
            ),
          ),
          Column(
            children: [
              SizedBox(height: 6.h,),
              SvgPicture.asset(
                IconsConstatns.raynaaNotification,
                height: 50.h,
              ),
              
            ],
          ),
          SizedBox(
            width: 2.w,
          )
        ],
      ),
    );
  }
}
