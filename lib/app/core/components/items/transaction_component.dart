import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/payment_method_view.dart';
import 'package:raynaa_app/app/modules/wallet/models/wallet_transaction_model.dart';

class TransactionComponent extends StatelessWidget {
  WalletTransactionModel transactionData;

   TransactionComponent({
    Key? key,
    required this.transactionData,
   
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0).r,
      child: Container(
        height: 230.h,
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          border: Border.all(width: 0.5.w, color: MainColors.blackColor),
          color: const Color(0xFFF6F6F6),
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
                  "--------",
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
                    color: const Color.fromARGB(255, 82, 82, 82).withOpacity(0.6),
                    thickness: 1.h,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            // Main title
            Padding(
              padding:  EdgeInsets.all(0.0).r,
              child: Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Start Location
                    Container(
                      padding: EdgeInsets.only(bottom: 0.0.h),
                      child: Row(
                        children: [
                          Container(
                            width: 8.w,
                            height: 8.w,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle, color: Colors.black),
                          ),
                          SizedBox(width: 8.w),
                          Text(transactionData.trip.startingWilaya,
                              style: TextStyle(
                                  color: MainColors.blackColor,
                                  fontSize: 17.sp,
                                  fontFamily: FontsFamilyAssetsConstants.bold)),
                        ],
                      ),
                    ),
                    // Line
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 2.5.w),
                      child: Container(
                        width: 2.w,
                        height: 15.h,
                        color: Colors.black,
                      ),
                    ),
                    // End Location
                    Container(
                      padding: EdgeInsets.only(top: 0.0.h),
                      child: Row(
                        children: [
                          Container(
                            width: 8.w,
                            height: 8.w,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle, color: Colors.black),
                          ),
                          SizedBox(width: 8.w),
                          Text(transactionData.trip.arrivalWilaya,
                              style: TextStyle(
                                  color: MainColors.blackColor,
                                  fontSize: 17.sp,
                                  fontFamily: FontsFamilyAssetsConstants.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 12.h),
            // First description and price row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  StringAssetsConstants.adminstrationTax,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontFamily: FontsFamilyAssetsConstants.bold,
                  ),
                ),
                Text(
                  '${transactionData.taxAmount.toString() + ' '+ StringAssetsConstants.DA + ' - '}',
                  style: TextStyle(
                    color: Color(0xFFD70B0B),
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
                  StringAssetsConstants.yourBalanceInTheTrip,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontFamily: FontsFamilyAssetsConstants.bold,
                  ),
                ),
                Text(
                 '${transactionData.totalAmount.toString() + ' '+ StringAssetsConstants.DA + '    '}',
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: FontsFamilyAssetsConstants.extraBold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            // Divider
      
            // Payment button
          ],
        ),
      ),
    );
  }
}
