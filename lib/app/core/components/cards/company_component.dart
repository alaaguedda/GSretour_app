import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/shimmers/company_component_shimmer.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/percentage_rate_controller.dart';
import 'package:raynaa_app/app/modules/company_details/views/company_detailed_view.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/company_controller.dart';
import 'package:raynaa_app/app/modules/profile/controllers/share_company_controller.dart';

class CompanyComponent extends StatefulWidget {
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

  CompanyComponent({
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
    this.width = 400, // Default width
    this.height = 220, // Default height
  }) : super(key: key);

  @override
  State<CompanyComponent> createState() => _CompanyComponentState();
}

class _CompanyComponentState extends State<CompanyComponent> {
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
              companyDetailedController.getCompanyDetails(
              widget.CompanyId, widget.maxPerStar);
          Get.to(CompanyDetailedView(
            companyId: widget.CompanyId,
            maxRating: widget.maxPerStar,
          ));
          final PercentageRateController percentageRateController =
              Get.put(PercentageRateController());
          percentageRateController.updateMaxRating(widget.maxPerStar);
          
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
                    height: (widget.height * 0.72).h,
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
              widget.companyStatus == 1?
              Positioned(
                top: 15.h,
                right: 15.w,
                child: Row(
                  textDirection: TextDirection.ltr,
                  children: [
                    placeHolderText(
                      text: 'موثق',
                      fontSize: 17.sp,
                      fontFamily: FontsFamilyAssetsConstants.light,
                      color: MainColors.whiteColor,
                    ),
                    SizedBox(
                      width: 7.w,
                    ),
                    SvgPicture.asset(
                      IconsConstatns.verified,
                      height: 25.h,
                    ),
                  ],
                ),
              ) : Container(),
              Positioned(
                bottom: 0,
                child: Container(
                  height: widget.height * 0.3,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: widget.width * 0.59,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Row(
                                textDirection: Get.locale?.languageCode == 'ar'
                                    ? TextDirection.ltr
                                    : TextDirection.rtl,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  widget.isSpeicial?
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12).r,
                                      gradient: LinearGradient(
                                        colors: [
                                          Color.fromARGB(255, 231, 131,
                                              0), // Orange on the right
                                          Colors.yellow, // Yellow on the left
                                        ],
                                        begin: Alignment.centerRight,
                                        end: Alignment.centerLeft,
                                      ),
                                    ),
                                    height: 23.h,
                                    width: 60.w,
                                    child: Center(
                                      child: Text(
                                        'مميزة',
                                        style: TextStyle(
                                            color: MainColors.whiteColor,
                                            fontFamily:
                                                FontsFamilyAssetsConstants
                                                    .light,
                                            fontSize: 13.sp),
                                      ),
                                    ),
                                  ):Container(),

                                  SizedBox(width: 5.w),
                                  // Restaurant name
                                  Container(
                                    width: widget.width * 0.32,
                                    child: Text(
                                      overflow: TextOverflow.ellipsis,
                                      widget.name,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 16.sp,
                                          fontFamily: FontsFamilyAssetsConstants
                                              .extraBold),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                      right: 12, top: 5, bottom: 10, left: 12)
                                  .r,
                              child: Container(
                                  width: 200.w,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    textDirection:
                                        Get.locale?.languageCode == 'ar'
                                            ? TextDirection.rtl
                                            : TextDirection.ltr,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(3.0).r,
                                        child: SvgPicture.asset(
                                            IconsConstatns.location),
                                      ),
                                      Expanded(
                                        child: Text(
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          widget
                                              .location, //'أولاد فايت ،شراقة ، الجزائر'
                                          style: TextStyle(
                                              fontFamily:
                                                  FontsFamilyAssetsConstants
                                                      .light,
                                              fontSize: 14.sp),
                                        ),
                                      ),
                                    ],
                                  )),
                            )
                          ],
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: widget.width * 0.2,
                            child: Row(
                              textDirection: Get.locale?.languageCode == 'ar'
                                  ? TextDirection.ltr
                                  : TextDirection.rtl,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: List.generate(
                                widget.avatars.take(4).length,
                                (index) => CircleAvatar(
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
