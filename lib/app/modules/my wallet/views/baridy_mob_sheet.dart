import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/others/multi_image_picker.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class BaridyMobSheet extends StatelessWidget {
  final String title;
  final String numbersToCopy;
  final String textBelowNumbers;
  final String textBelowField;

  const BaridyMobSheet({
    Key? key,
    required this.title,
    required this.numbersToCopy,
    required this.textBelowNumbers,
    required this.textBelowField,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    TextEditingController numericFieldController = TextEditingController();

    return Container(
      height: 670.h,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.r),
          topRight: Radius.circular(30.r),
        ),
      ),
      child: Expanded(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: FontsFamilyAssetsConstants.extraBold,
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 22.h),

              // Wide Container with Numbers and Copy Icon
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey, width: 1.r),
                  borderRadius: BorderRadius.circular(15.r),
                  color: Colors.grey[100],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      numbersToCopy,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Clipboard.setData(ClipboardData(text: numbersToCopy));
                        SnackBarCustom(
                          gradient: LinearGradient(
                            colors: [
                              Color.fromARGB(255, 253, 181, 74), // Pale Orange
                              MainColors.primaryColor, // Orange
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          title: 'تم',
                          message: 'تم حفظ الرقم',
                        ).show();
                      },
                      child: Icon(
                        Icons.copy,
                        size: 24.sp,
                        color: Colors.orange,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32.h),

              // Text Below Numbers
              Text(
                'ادخل حسابك هنا',
                style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontFamily: FontsFamilyAssetsConstants.bold),
              ),
              SizedBox(height: 8.h),

              // Numeric Text Field
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                decoration: BoxDecoration(
                  border: Border.all(
                      color: const Color.fromARGB(255, 0, 0, 0), width: 1.r),
                  borderRadius: BorderRadius.circular(15.r),
                ),
                child: TextField(
                  controller: numericFieldController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                  ),
                ),
              ),
              SizedBox(height: 32.h),

              // Text Below Numeric Field
              Text(
                'إرفع صورة الوصل هنا',
                style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontFamily: FontsFamilyAssetsConstants.bold),
              ),
              SizedBox(height: 8.h),

              // Image Picker Component
              MultiImagePickerComponent(
                initialSvg: ImagesConstants.addImage,
                componentKey: 'bottom_sheet_image_picker',
              ),
              SizedBox(
                height: 80.h,
              ),
              PrimaryButton(text: StringAssetsConstants.next, onPressed: (){})
            ],
          ),
        ),
      ),
    );
  }
}
