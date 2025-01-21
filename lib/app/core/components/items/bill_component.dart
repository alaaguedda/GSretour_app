import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/payment_method_view.dart';

class BillComponent extends StatelessWidget {
  final String date;
  final String title;
  final String description1;
  final String price1;
  final String description2;
  final String status;
  final String buttonText;
  final bool isPayed;

  const BillComponent({
    Key? key,
    required this.date,
    required this.title,
    required this.description1,
    required this.price1,
    required this.description2,
    required this.status,
    required this.buttonText,
    required this.isPayed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: isPayed ? 230.h : 280.h,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        border: Border.all(width: 0.5.w, color: MainColors.blackColor),
        color: isPayed ? const Color(0xFFEBEBEB) : const Color(0xFFFFE8D0),
        borderRadius: BorderRadius.circular(30.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2.r,
            blurRadius: 5.r,
            offset: Offset(0, 3.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date with horizontal line
          Row(
            children: [
              Text(
                date,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontFamily: FontsFamilyAssetsConstants.bold,
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Divider(
                  color: Colors.white.withOpacity(0.6),
                  thickness: 1.h,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          // Main title
          Text(
            title,
            style: TextStyle(
              color: isPayed ? Colors.black : MainColors.primaryColor,
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              fontFamily: FontsFamilyAssetsConstants.bold,
            ),
          ),
          SizedBox(height: 8.h),
          // First description and price row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                description1,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.black,
                  fontFamily: FontsFamilyAssetsConstants.bold,
                ),
              ),
              Text(
                price1,
                style: TextStyle(
                  color: isPayed ? Colors.green : const Color(0xFFD70B0B),
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: FontsFamilyAssetsConstants.extraBold,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          // Second description and status row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                description2,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.black,
                  fontFamily: FontsFamilyAssetsConstants.bold,
                ),
              ),
              Text(
                status,
                style: TextStyle(
                  color: isPayed ? Colors.green : const Color(0xFFD70B0B),
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: FontsFamilyAssetsConstants.extraBold,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          // Divider
          if (!isPayed)
            Divider(
              thickness: 1.h,
              color: Colors.grey.withOpacity(0.6),
            ),
          SizedBox(height: 12.h),
          // Payment button
          if (!isPayed)
            GestureDetector(
              onTap: () {
                Get.to(PaymentMethodsView());
              },
              child: Center(
                child: Container(
                  height: 50.h,
                  width: 150.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: Text(
                    buttonText,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      fontFamily: FontsFamilyAssetsConstants.bold,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
