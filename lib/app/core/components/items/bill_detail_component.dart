import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/wallet_transaction_model.dart';

class BillDetailComponent extends StatelessWidget {
  final WalletTransactionModel transactionData;
  BillDetailComponent({super.key, required this.transactionData});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  child: Row(
                    children: [
                      placeHolderText(
                          text: StringAssetsConstants.tripDate,
                          fontSize: 20.sp,
                          fontFamily: FontsFamilyAssetsConstants.extraBold),
                      placeHolderText(
                          text: transactionData.trip.startAtDate,
                          fontSize: 20.sp,
                          fontFamily: FontsFamilyAssetsConstants.bold),
                    ],
                  ),
                ),
                Container(
                  child: Row(
                    children: [
                      placeHolderText(
                          text: StringAssetsConstants.DepartureTime,
                          fontSize: 20.sp,
                          fontFamily: FontsFamilyAssetsConstants.extraBold),
                      placeHolderText(
                          text: transactionData.trip.startAtTime,
                          fontSize: 20.sp,
                          fontFamily: FontsFamilyAssetsConstants.bold),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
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
                        height: 20.h,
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
            SizedBox(
              height: 10.h,
            ),
            Row(
              children: [
                placeHolderText(
                    text: StringAssetsConstants.vehicalType,
                    fontSize: 20.sp,
                    fontFamily: FontsFamilyAssetsConstants.extraBold),
                SizedBox(
                  width: 20.w,
                ),
                placeHolderText(
                    text: transactionData.trip.TruckTypeName,
                    fontSize: 20.sp,
                    fontFamily: FontsFamilyAssetsConstants.bold),
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //     children: [
            //       Text('المؤشر 4:',
            //           style: TextStyle(
            //               fontSize: 17.sp,
            //               fontWeight: FontWeight.bold,
            //               fontFamily: FontsFamilyAssetsConstants.bold)),
            //       Text('25000دج',
            //           style: TextStyle(
            //               fontSize: 17.sp,
            //               fontFamily: FontsFamilyAssetsConstants.bold)),
            //     ],
            //   ),
            // ),
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //     children: [
            //       Text('المؤشر 4:',
            //           style: TextStyle(
            //               fontSize: 17.sp,
            //               fontWeight: FontWeight.bold,
            //               fontFamily: FontsFamilyAssetsConstants.bold)),
            //       Text('2000دج',
            //           style: TextStyle(
            //               fontSize: 17.sp,
            //               fontFamily: FontsFamilyAssetsConstants.bold)),
            //     ],
            //   ),
            // ),

            // // Fifth indicator row
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //     children: [
            //       Text('المؤشر 5:',
            //           style: TextStyle(
            //               fontSize: 17.sp,
            //               fontWeight: FontWeight.bold,
            //               fontFamily: FontsFamilyAssetsConstants.extraBold)),
            //       Text('27000دج',
            //           style: TextStyle(
            //               color: MainColors.primaryColor,
            //               fontSize: 19.sp,
            //               fontFamily: FontsFamilyAssetsConstants.bold)),
            //     ],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
