import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/shimmers/company_component_shimmer.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/percentage_rate_controller.dart';
import 'package:raynaa_app/app/modules/company_details/views/company_detailed_view.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/company_controller.dart';
import 'package:raynaa_app/app/modules/profile/controllers/share_company_controller.dart';

class CompanyComponentHalf extends StatefulWidget {
  final double width;
  final double height;
  final String name;
  final String location;
  final double rating;
  final String imageUrl;
  final int CompanyId;
  final int maxPerStar;
  final List<String> avatars;
  final int companyStatus;
  final bool isSpeicial;

  CompanyComponentHalf({
    Key? key,
    required this.name,
    required this.CompanyId,
    required this.maxPerStar,
    required this.location,
    required this.rating,
    required this.imageUrl,
    required this.avatars,
    required this.companyStatus,
    required this.isSpeicial,
    this.width = 200, // Default width
    this.height = 250, // Default height
  }) : super(key: key);

  @override
  State<CompanyComponentHalf> createState() => _CompanyComponentState();
}

class _CompanyComponentState extends State<CompanyComponentHalf> {
  final CompanyController companyController = CompanyController();

  final CompanyDetailedController companyDetailedController =
      CompanyDetailedController();

  @override
  Widget build(BuildContext context) {
    if (companyDetailedController.onLoadingCompanyDetailed.value) {
      return ShimmerCompanyComponent(
          width: widget.width, height: widget.height);
    }
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          print(
              'max perstar from the company is :::::::::::::: ${widget.maxPerStar}');
          companyDetailedController.getCompanyDetails(widget.CompanyId);
          Get.to(CompanyDetailedView(
            companyId: widget.CompanyId,
          ));
        },
        child: Container(
          width: widget.width.w, // Use the provided width or default value
          height: widget.height.h, // Use the provided height or default value
          decoration: BoxDecoration(
            color: MainColors.whiteColor,
            borderRadius: BorderRadius.circular(15.r), // Border radius
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                spreadRadius: 2,
                blurRadius: 5,
                offset: Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: Stack(
            children: [
              // Image at the top
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: ClipRRect(
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(15.r)),
                  child: Image.network(
                    widget.imageUrl,
                    height: (widget.height * 0.6).h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      // Return a default image or a widget in case of an error
                      return Container(
                        height: (widget.height * 0.72).h,
                        width: double.infinity,
                        color: Colors.grey[
                            300], // You can change this to any color or image
                        child: Icon(Icons.error,
                            color: Colors.red), // Placeholder for error
                      );
                    },
                  ),
                ),
              ),
              // Rating area and checkmark icon
              Positioned(
                top: 10.h,
                left: 10.w,
                child: Container(
                  height: 25.h,
                  width: 55.w,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                          blurRadius: 5,
                          spreadRadius: 0.5,
                          color: Color.fromARGB(86, 48, 48, 48),
                          offset: Offset(0, 1)),
                    ],
                    borderRadius: BorderRadius.circular(5).r,
                    color: MainColors.whiteColor,
                  ),
                  child: Stack(
                    children: [
                      // Positioning the star square on the left half
                      Positioned(
                        left: 0,
                        child: Container(
                          width: 25.w,
                          height: 25.h,
                          color:
                              companyController.getRatingColor(widget.rating),
                          child: Padding(
                            padding: const EdgeInsets.all(1.0).h,
                            child: Center(
                              child: Container(
                                height: 20.h,
                                width: 20
                                    .w, // Half of the parent container's width
                                child: SvgPicture.asset(
                                  IconsConstatns.star,
                                  fit: BoxFit
                                      .cover, // Ensures the image covers the left half
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Centering the rating number on the right half
                      Positioned(
                        right: 4,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: Text(
                            widget.rating.toString(),
                            style: TextStyle(
                                fontSize:
                                    15.sp, // Adjust the font size as needed
                                fontFamily: FontsFamilyAssetsConstants.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ), ////////
              ),
              widget.companyStatus == 1
                  ? Positioned(
                      top: 12.h,
                      right: 15.w,
                      child: Container(
                        width: 75.w,
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        
                        child: Row(
                          textDirection: TextDirection.rtl,
                          children: [
                            SvgPicture.asset(
                              IconsConstatns.verified,
                              height: 25.h,
                            ),
                            SizedBox(
                              width: 4.w,
                            ),
                            
                            placeHolderText(
                              text: StringAssetsConstants.verified,
                              fontSize: 17.sp,
                              fontFamily: FontsFamilyAssetsConstants.light,
                              color: MainColors.whiteColor,
                            ),
                            
                          ],
                        ),
                      ),
                    )
                  : Container(),
              widget.isSpeicial
                  ? Positioned(
                      bottom: 95.h,
                      left: 57.w,
                      right: 57.w,
                      child: Container(
                        
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12).r,
                          gradient: LinearGradient(
                            colors: [
                              Color.fromARGB(
                                  255, 231, 131, 0), // Orange on the right
                              Colors.yellow, // Yellow on the left
                            ],
                            begin: Alignment.centerRight,
                            end: Alignment.centerLeft,
                          ),
                        ),
                        height: 23.h,
                        width: Get.locale?.languageCode == 'ar' ? 60.w : 75.w,
                        child: Center(
                          child: Text(
                            StringAssetsConstants.featured,
                            style: TextStyle(
                                color: MainColors.whiteColor,
                                fontFamily: FontsFamilyAssetsConstants.light,
                                fontSize: 13.sp),
                          ),
                        ),
                      ))
                  : Container(),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: widget.height * 0.35,
                  padding: EdgeInsets.all(8.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name Container
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                            horizontal: 8.w, vertical: 0.h),
                        decoration: BoxDecoration(
                          color: Colors.grey[0],
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Text(
                          widget.name,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16.sp,
                            fontFamily: FontsFamilyAssetsConstants.extraBold,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      SizedBox(height: 1.h),
                      // Location Container
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 2.w, vertical: 0.h),
                        decoration: BoxDecoration(
                          color: Colors.grey[0],
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(right: 0.w),
                              child: SvgPicture.asset(
                                IconsConstatns.location,
                                height: 16.h,
                                width: 16.w,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                widget.location,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: FontsFamilyAssetsConstants.light,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Spacer(),

                      // Avatars at the Bottom Left
                      Row(
                        textDirection: Get.locale?.languageCode == 'ar'
                            ? TextDirection.ltr
                            : TextDirection.rtl,
                        children: List.generate(
                          widget.avatars.take(4).length,
                          (index) => Padding(
                            padding: EdgeInsets.only(right: 1.w),
                            child: CircleAvatar(
                              backgroundImage:
                                  NetworkImage(widget.avatars[index]),
                              radius: 10.r,
                              backgroundColor: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Content below the image
            ],
          ),
        ),
      ),
    );
  }
}
