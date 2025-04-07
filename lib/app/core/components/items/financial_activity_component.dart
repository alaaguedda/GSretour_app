import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/payment_method_view.dart';
import 'package:raynaa_app/app/modules/wallet/models/finencial_activity_model.dart';
import 'package:raynaa_app/app/modules/wallet/models/invoice_model.dart';

class FinancialActivityComponent extends StatelessWidget {
  final FinancialActivityModel activityData;

  FinancialActivityComponent({
    Key? key,
    required this.activityData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isPayed = activityData.status == "paid";
    bool isPending = activityData.status == "pending";
    bool isfailed = activityData.status == "failed";

    return Padding(
      padding: const EdgeInsets.all(12.0).r,
      child: Container(
        height: 240.h,
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          border: Border.all(width: 0.5.w, color: MainColors.blackColor),
          color: isPayed ? const Color(0xFFF6F6F6) : const Color(0xFFFFE8D0),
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
                  activityData.createdAt.toString(),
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
              activityData.paymentMethod,
              style: TextStyle(
                color: isPayed ? Colors.black : MainColors.primaryColor,
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                fontFamily: FontsFamilyAssetsConstants.bold,
              ),
            ),
            SizedBox(height: 8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  StringAssetsConstants.account,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontFamily: FontsFamilyAssetsConstants.bold,
                  ),
                ),
                Flexible(
                  child: Container(
                    width: 200.w, // Ensure the container uses available width
                    child: Text(
                      activityData.account,
                      overflow: TextOverflow
                          .ellipsis, // Adds ellipsis when text overflows
                      maxLines: 1, // Ensures the text stays in a single line
                      textAlign: Get.locale?.languageCode == 'ar' // Check if the locale is Arabic
              ? TextAlign.left // For Arabic, align to the left
              : TextAlign.right, // Align the text to the right
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                        fontFamily: FontsFamilyAssetsConstants.extraBold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 8.h),
            // First description and price row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  StringAssetsConstants.moneyAmount,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontFamily: FontsFamilyAssetsConstants.bold,
                  ),
                ),
                Text(
                  '${activityData.amount.toString()} ${StringAssetsConstants.DA} ',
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
                  StringAssetsConstants.status,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontFamily: FontsFamilyAssetsConstants.bold,
                  ),
                ),
                Text(
                  isPayed
                      ? StringAssetsConstants.paid
                      : isfailed
                          ? StringAssetsConstants.failed
                          : isPending
                              ? StringAssetsConstants.pending
                              : StringAssetsConstants.unknown,
                  style: TextStyle(
                    color: isPayed ? Colors.green : const Color(0xFFD70B0B),
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: FontsFamilyAssetsConstants.extraBold,
                  ),
                ),
              ],
            ),
            // Divider

            SizedBox(height: 12.h),
            // Payment button
          ],
        ),
      ),
    );
  }
}
