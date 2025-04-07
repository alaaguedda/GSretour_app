import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/payment_method_view.dart';
import 'package:raynaa_app/app/modules/wallet/models/invoice_model.dart';

class BillComponent extends StatelessWidget {
  final InvoiceModel invoiceData;
  final VoidCallback onPressedPay;

  BillComponent({
    Key? key,
    required this.invoiceData,
    required this.onPressedPay,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isPayed = invoiceData.invoiceStatus == "paid";
    bool isNotPayed = invoiceData.invoiceStatus == "unpaid";
    bool isUnpayable = invoiceData.invoiceStatus == "unpayable";

    return Padding(
      padding: const EdgeInsets.all(12.0).r,
      child: Container(
        height: isPayed ? 200.h : 270.h,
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
                  invoiceData.month,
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
                    color: const Color.fromARGB(255, 0, 0, 0).withOpacity(0.2),
                    thickness: 1.h,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            // Main title
            Text(
              StringAssetsConstants.bill,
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
                  StringAssetsConstants.AmountDue,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontFamily: FontsFamilyAssetsConstants.bold,
                  ),
                ),
                Text(
                  invoiceData.taxAmount.toStringAsFixed(2).toString(),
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
                      : isUnpayable
                          ? StringAssetsConstants.unpayable
                          : isNotPayed
                              ? StringAssetsConstants.notPaid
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
            SizedBox(height: 12.h),
            // Divider
            if (!isPayed)
              Divider(
                thickness: 1.h,
                color: Colors.grey.withOpacity(0.6),
              ),
            SizedBox(height: 12.h),
            // Payment button
            if (invoiceData.invoiceStatus == "unpayable")
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  placeHolderText(
                      text: StringAssetsConstants.YouCanPayByTheEndOfTheMonth,
                      fontSize: 18.sp,
                      fontFamily: FontsFamilyAssetsConstants.bold)
                ],
              )
            else if (!isPayed && invoiceData.invoiceStatus != "unpayable")
              GestureDetector(
                onTap: onPressedPay,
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
                      StringAssetsConstants.Pay,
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
      ),
    );
  }
}
