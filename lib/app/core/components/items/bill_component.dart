import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class BillComponent extends StatelessWidget {
  final String date;
  final String title;
  final String description1;
  final String price1;
  final String description2;
  final String price2;
  final String buttonText;

  const BillComponent({
    Key? key,
    required this.date,
    required this.title,
    required this.description1,
    required this.price1,
    required this.description2,
    required this.price2,
    required this.buttonText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300.h,
      padding:  EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(width: 0.2.w,color: MainColors.blackColor),
        color: Color(0xFFFFE8D0),
        borderRadius: BorderRadius.circular(30.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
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
                style:  TextStyle(
                  fontSize: 14,
                  color: Color.fromARGB(255, 0, 0, 0),
                  fontWeight: FontWeight.bold,
                  fontFamily: FontsFamilyAssetsConstants.bold
                ),
              ),
               SizedBox(width: 8),
              Expanded(
                child: Divider(
                  color: const Color.fromARGB(255, 255, 255, 255).withOpacity(0.6),
                  thickness: 1,
                ),
              ),
            ],
          ),
           SizedBox(height: 12),
          // Main title
          Text(
            title,
            style:  TextStyle(
              color: MainColors.primaryColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              fontFamily: FontsFamilyAssetsConstants.bold
            ),
          ),
           SizedBox(height: 8),
          // First description and price row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                description1,
                style:  TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                  fontFamily: FontsFamilyAssetsConstants.bold
                ),
              ),
              Text(
                price1,
                style:  TextStyle(
                  color:Color(0xFFD70B0B),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: FontsFamilyAssetsConstants.extraBold
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Second description and price row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                description2,
                style:  TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                  fontFamily: FontsFamilyAssetsConstants.bold
                ),
              ),
              Text(
                price2,
                style:  TextStyle(
                  color:Color(0xFFD70B0B),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: FontsFamilyAssetsConstants.extraBold
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Divider
          Divider(
            thickness: 1,
            color: Colors.grey.withOpacity(0.6),
          ),
          const SizedBox(height: 12),
          // GestureDetector with container and text
          GestureDetector(
            onTap: () {
              // Add your onTap logic here
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 50.h,
                  width: 150.w,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: Text(
                    buttonText,
                    style:  TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      fontFamily: FontsFamilyAssetsConstants.bold
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
