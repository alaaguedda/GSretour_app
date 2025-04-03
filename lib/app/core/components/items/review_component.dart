import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/models/review_model.dart';

class ReviewComponent extends StatelessWidget {
  final ReviewModel reviewData;

  const ReviewComponent({Key? key, required this.reviewData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        /// **Note Container (80% width)**
        Container(
          width: 0.8.sw, // 80% of screen width
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Text(
            reviewData.note,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 16.sp, color: Colors.black,fontFamily: FontsFamilyAssetsConstants.bold),
          ),
        ),

        SizedBox(width: 8.w), // Spacing between containers

        /// **Orange Container**
        Container(
          width: 40.w, // Fixed width for the icon box
          height: 40.h,
          decoration: BoxDecoration(
            color: Colors.orange,
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      ],
    );
  }
}
