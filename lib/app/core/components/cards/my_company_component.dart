import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/dialog_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/company_detailed_model.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/percentage_rate_controller.dart';
import 'package:raynaa_app/app/modules/company_details/views/company_detailed_view.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/company_controller.dart';
import 'package:raynaa_app/app/modules/profile/views/update_company_view.dart';

class MyCompanyComponent extends StatelessWidget {
  final double width;
  final double height;
  final String name;
  final String location;
  final double rating;
  final String imageUrl;
  final int CompanyId;
  final int maxPerStar;
  final List<String> avatars;
  final CompanyController companyController = Get.put(CompanyController());
  final CompanyDetailedController companyDetailedController =
      Get.put(CompanyDetailedController());

  // Constructor with optional named parameters for width and height
  MyCompanyComponent(
      {Key? key,
      this.width = 400, // Default width
      this.height = 350, // Default height
      required this.name,
      required this.CompanyId,
      required this.maxPerStar,
      required this.location,
      required this.rating,
      required this.imageUrl,
      required this.avatars})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          companyDetailedController.getCompanyDetails(CompanyId);
          Get.to(CompanyDetailedView(
            companyId: CompanyId,
            
          ));
          final PercentageRateController percentageRateController =
              Get.put(PercentageRateController());
          percentageRateController.updateMaxRating(maxPerStar);
        },
        child: Container(
          width: width.w, // Use the provided width or default value
          height: height.h, // Use the provided height or default value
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
                    imageUrl, // Replace with your image URL
                    height: (height * 0.55)
                        .h, // Adjust the image height relative to the container height
                    width: double.infinity,
                    fit: BoxFit.cover,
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
                          color: companyController.getRatingColor(rating),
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
                            rating.toString(),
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
              Positioned(
                top: 15.h,
                right: 15.w,
                child: Row(
                  textDirection: TextDirection.ltr,
                  children: [
                    placeHolderText(
                      text: StringAssetsConstants.verified,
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
              ),
              Positioned(
                bottom: 0,
                child: Container(
                  height: height * 0.32,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: width * 0.59,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 16.w),
                                  child: Row(
                                    textDirection:
                                        Get.locale?.languageCode == 'ar'
                                            ? TextDirection.ltr
                                            : TextDirection.rtl,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      // Circular icon
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(12).r,
                                          gradient: LinearGradient(
                                            colors: [
                                              Color.fromARGB(255, 231, 131,
                                                  0), // Orange on the right
                                              Colors
                                                  .yellow, // Yellow on the left
                                            ],
                                            begin: Alignment.centerRight,
                                            end: Alignment.centerLeft,
                                          ),
                                        ),
                                        height: 23.h,
                                        width: Get.locale?.languageCode == 'ar'? 60.w:75.w,
                                        child: Center(
                                          child: Text(
                                            StringAssetsConstants.featured,
                                            style: TextStyle(
                                                color: MainColors.whiteColor,
                                                fontFamily:
                                                    FontsFamilyAssetsConstants
                                                        .light,
                                                fontSize: 13.sp),
                                          ),
                                        ),
                                      ),

                                      SizedBox(width: 5.w),
                                      // Restaurant name
                                      Container(
                                        width: width * 0.32,
                                        child: Text(
                                          overflow: TextOverflow.ellipsis,
                                          name,
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 16.sp,
                                              fontFamily:
                                                  FontsFamilyAssetsConstants
                                                      .extraBold),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                          right: 12,
                                          top: 5,
                                          bottom: 10,
                                          left: 12)
                                      .r,
                                  child: Container(
                                      width: 200.w,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        textDirection:
                                            Get.locale?.languageCode == 'ar'
                                                ? TextDirection.rtl
                                                : TextDirection.ltr,
                                        children: [
                                          Padding(
                                            padding:
                                                const EdgeInsets.all(3.0).r,
                                            child: SvgPicture.asset(
                                                IconsConstatns.location),
                                          ),
                                          Expanded(
                                            child: Text(
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              location, //'أولاد فايت ،شراقة ، الجزائر'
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
                                width: width * 0.2,
                                child: Row(
                                  textDirection:
                                      Get.locale?.languageCode == 'ar'
                                          ? TextDirection.ltr
                                          : TextDirection.rtl,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: List.generate(
                                    avatars.take(4).length,
                                    (index) => CircleAvatar(
                                      backgroundImage:
                                          NetworkImage(avatars[index]),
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GestureDetector(
                              onTap: () {
                                showCustomDialog(context,
                                    dialogText: StringAssetsConstants
                                        .areYouSureDeleteCompany,
                                    // 'Are you sure you want to delete this company',
                                    dialogTextColor: MainColors.blackColor,
                                    dialogBackgroundColor:
                                        Color.fromARGB(255, 255, 255, 255),
                                    dialogBorderColor: const Color.fromARGB(
                                        255, 255, 255, 255),
                                    buttonText1: StringAssetsConstants.confirm,
                                    buttonTextColor1: MainColors.whiteColor,
                                    buttonBackgroundColor1: Colors.red,
                                    buttonText2: StringAssetsConstants.cancel,
                                    buttonTextColor2: MainColors.blackColor,
                                    onPressedButton1: () {
                                  companyController.DeleteMyCompany(
                                      companyId: CompanyId);
                                  companyController.fetchMyCompanies();
                                }, onPressedButton2: () {});
                              },
                              child: Container(
                                height: 50.h,
                                width:Get.locale?.languageCode == 'ar'?   100.w : 120.w,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10).r,
                                    color:
                                        MainColors.greyColor.withOpacity(0.2)),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.delete_outline_outlined,
                                        size: 20.h,
                                      ),
                                      placeHolderText(
                                          text: StringAssetsConstants.DELETE,
                                          fontSize: 18.sp,
                                          fontFamily:
                                              FontsFamilyAssetsConstants.bold),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GestureDetector(
                              onTap: () {
                                companyDetailedController.getCompanyDetails(
                                    CompanyId);
                                Get.to(UpdateCompanyView(
                                  companyId: CompanyId,
                                  rating: maxPerStar,
                                ));
                              },
                              child: Container(
                                height: 50.h,
                                width:Get.locale?.languageCode == 'ar'?   100.w : 120.w,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10).r,
                                  color: MainColors.primaryColor,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.edit,
                                        size: 20.h,
                                        color: MainColors.whiteColor,
                                      ),
                                      placeHolderText(
                                          color: MainColors.whiteColor,
                                          text: StringAssetsConstants.EDIT,
                                          fontSize: 18.sp,
                                          fontFamily:
                                              FontsFamilyAssetsConstants.bold),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          )
                        ],
                      )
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
