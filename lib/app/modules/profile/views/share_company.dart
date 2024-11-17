import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/animated_button.dart';
import 'package:raynaa_app/app/core/components/buttons/image_picker_example.dart';
import 'package:raynaa_app/app/core/components/others/category_dropdown_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/profile/controllers/share_company_controller.dart';

class ShareCompanyView extends StatefulWidget {
  @override
  _ShareCompanyViewState createState() => _ShareCompanyViewState();
}

class _ShareCompanyViewState extends State<ShareCompanyView> {
  final ScrollController _scrollController = ScrollController();

  final ShareCompanyController controller = Get.put(ShareCompanyController());
  int _currentStep = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: SvgPicture.asset(
              ImagesConstants.background,
              fit: BoxFit.cover,
            ),
          ),
          Column(
            children: [
              SizedBox(
                height: 70.h,
              ),
              AnimationAllDirection(
                direction: Direction.up,
                howFar: 300.h,
                delay: 500,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: Icon(
                        Icons.arrow_back,
                        size: 40.h,
                      ),
                    ),
                    placeHolderText(
                        text: StringAssetsConstants.shareCompany,
                        fontSize: 30.sp,
                        fontFamily: FontsFamilyAssetsConstants.extraBold),
                    SizedBox(
                      width: 60.w,
                    )
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 0.h),
                      // Apply custom ThemeData for the
                      Theme(
                        data: ThemeData(
                          colorScheme: ColorScheme.light(
                            primary: MainColors
                                .primaryColor, // Active step color (circle and line)
                          ),
                          primaryColor: MainColors
                              .primaryColor, // Active circle and line color
                          secondaryHeaderColor: Colors
                              .white, // Background color for active step's content
                          textTheme: TextTheme(
                            bodyMedium: TextStyle(
                                color: Colors
                                    .black), // Text color inside the circle
                          ),
                        ),
                        child: AnimationAllDirection(
                          direction: Get.locale?.languageCode == 'ar'
                              ? Direction.left
                              : Direction.right,
                          howFar: 500.w,
                          delay: 500,
                          child: Container(
                            child: SingleChildScrollView(
                                controller: _scrollController,
                                child: Stepper(
                                  physics: const ClampingScrollPhysics(),
                                  currentStep: _currentStep,
                                  onStepContinue: () {
                                    if (_currentStep == 0 &&
                                        controller.logoImage.value == null) {
                                      SnackBarCustom(
                                              title: StringAssetsConstants
                                                  .missingInformation, //'Missing Information',
                                              message: StringAssetsConstants
                                                  .pleaseAddLogo)
                                          .show();
                                      return;
                                    } else if (_currentStep == 2 &&
                                        controller.formattedAddress.isEmpty) {
                                      SnackBarCustom(
                                              title: StringAssetsConstants
                                                  .missingInformation,
                                              message: StringAssetsConstants
                                                  .pleasePickLocation)
                                          .show();
                                      return;
                                    } else if (_currentStep == 3 &&
                                        controller.companyName.isEmpty) {
                                      SnackBarCustom(
                                              title: StringAssetsConstants
                                                  .missingInformation,
                                              message: StringAssetsConstants
                                                  .pleaseEnterName)
                                          .show();
                                      return;
                                    } else if (_currentStep == 4 &&
                                        controller.selectedCategoryId.value ==
                                            null) {
                                      SnackBarCustom(
                                              title: StringAssetsConstants
                                                  .missingInformation,
                                              message: StringAssetsConstants
                                                  .pleaseSelectCategory)
                                          .show();
                                      return;
                                    } else if (_currentStep == 5 &&
                                        (controller.mobileText.value?.isEmpty ==
                                                true || // Check if empty
                                            controller.mobileText.value ==
                                                null || // Ensure it's not null
                                            !controller.mobileText.value!
                                                .isNumericOnly || // Check if not numeric
                                            controller
                                                    .mobileText.value!.length !=
                                                10)) // Check if length is not 10
                                    // Check if length is not 10
                                    {
                                      SnackBarCustom(
                                              title: StringAssetsConstants
                                                  .missingInformation,
                                              message:
                                                  'Please add a correct 10-digit phone number.')
                                          .show();
                                      return;
                                    }

                                    // Increment step if validation passes
                                    if (_currentStep < 6) {
                                      setState(() {
                                        _currentStep += 1;
                                      });

                                      if (_currentStep == 5) {
                                        Future.delayed(
                                            Duration(milliseconds: 300), () {
                                          _scrollController.animateTo(
                                            _scrollController
                                                .position.maxScrollExtent,
                                            duration:
                                                Duration(milliseconds: 300),
                                            curve: Curves.easeInOut,
                                          );
                                        });
                                      }
                                    } else {
                                      // Handle form submission or navigation
                                    }
                                  },
                                  onStepCancel: () {
                                    if (_currentStep > 0) {
                                      setState(() {
                                        _currentStep -= 1;
                                      });
                                    }
                                  },
                                  steps: [
                                    Step(
                                      title: Text(
                                        StringAssetsConstants.pickLogo,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontFamily: FontsFamilyAssetsConstants
                                              .extraBold,
                                        ),
                                      ),
                                      content: AnimationAllDirection(
                                        direction:
                                            Get.locale?.languageCode == 'ar'
                                                ? Direction.left
                                                : Direction.right,
                                        delay: 550,
                                        howFar: 500.0,
                                        child: Column(
                                          children: [
                                            LogoPicker(
                                              onImagePicked: (File? image) {
                                                // Notify the controller about the selected logo image
                                                if (image != null) {
                                                  controller.logoImage.value =
                                                      image;
                                                }
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                      isActive: _currentStep >= 0,
                                      state: _currentStep > 0
                                          ? StepState.complete
                                          : StepState.indexed,
                                    ),
                                    Step(
                                      title: Row(
                                        children: [
                                          Text(
                                            StringAssetsConstants.pickImages,
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontFamily:
                                                  FontsFamilyAssetsConstants
                                                      .extraBold,
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                    horizontal: 3)
                                                .r,
                                            child: placeHolderText(
                                                text:
                                                    '(${StringAssetsConstants.optional})',
                                                fontSize: 17.sp,
                                                fontFamily:
                                                    FontsFamilyAssetsConstants
                                                        .light),
                                          ),
                                        ],
                                      ),
                                      content: ImagePickerExample(
                                        onImagesPicked: (images) {
                                          // Handle the picked images in the controller or parent widget
                                          // You can store these images in the ShareCompanyController
                                          controller.selectedImages.value =
                                              images; // Make sure to create an observable list in your controller
                                        },
                                      ),
                                      isActive: _currentStep >= 1,
                                      state: _currentStep > 1
                                          ? StepState.complete
                                          : StepState.indexed,
                                    ),
                                    Step(
                                      title: Text(
                                        StringAssetsConstants.addLocation,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontFamily: FontsFamilyAssetsConstants
                                              .extraBold,
                                        ),
                                      ),
                                      content: Column(
                                        children: [
                                          GestureDetector(
                                            onTap: controller.chooseLocation,
                                            child: Container(
                                              width: 250.w,
                                              height: 70.h,
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 5.0.w,
                                                vertical: 5.0.h,
                                              ),
                                              decoration: BoxDecoration(
                                                color: MainColors.primaryColor,
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        20.0.r),
                                              ),
                                              child: Center(
                                                child: Obx(() {
                                                  return Container(
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Text(
                                                          overflow:
                                                              TextOverflow.clip,
                                                          maxLines: 1,
                                                          controller
                                                                  .formattedAddress
                                                                  .isNotEmpty
                                                              ? StringAssetsConstants
                                                                  .changeLocation
                                                              : StringAssetsConstants
                                                                  .addLocation, // Placeholder text
                                                          style: TextStyle(
                                                            fontFamily:
                                                                FontsFamilyAssetsConstants
                                                                    .bold,
                                                            color: Colors.white,
                                                            fontSize: 22.0.sp,
                                                          ),
                                                        ),
                                                        controller
                                                                .formattedAddress
                                                                .isNotEmpty
                                                            ? Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                            .all(
                                                                            3.0)
                                                                        .r,
                                                                child: Icon(
                                                                  Icons
                                                                      .change_circle_outlined,
                                                                  color: MainColors
                                                                      .whiteColor,
                                                                ),
                                                              )
                                                            : Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                            .all(
                                                                            3.0)
                                                                        .r,
                                                                child:
                                                                    SvgPicture
                                                                        .asset(
                                                                  height: 20.h,
                                                                  IconsConstatns
                                                                      .location,
                                                                  color: MainColors
                                                                      .whiteColor,
                                                                ),
                                                              )
                                                      ],
                                                    ),
                                                  );
                                                }),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                              height:
                                                  10), // Space between the button and the location info
                                          Obx(() {
                                            if (controller
                                                .formattedAddress.isNotEmpty) {
                                              return Container(
                                                padding: EdgeInsets.all(10.0),
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color: Colors.black,
                                                      width: 0.5.w),
                                                  color: const Color.fromARGB(
                                                          255, 243, 243, 243)
                                                      .withOpacity(
                                                          0.5), // Grey background
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10.0),
                                                ),
                                                child: Column(
                                                  children: [
                                                    Text(
                                                      '${controller.formattedAddress.value}',
                                                      style: TextStyle(
                                                          fontFamily:
                                                              FontsFamilyAssetsConstants
                                                                  .bold,
                                                          color: Colors.black,
                                                          fontSize: 18.0.sp),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            } else {
                                              return Container(); // Return an empty container if no location is selected
                                            }
                                          }),
                                        ],
                                      ),
                                      isActive: _currentStep >= 2,
                                      state: _currentStep > 2
                                          ? StepState.complete
                                          : StepState.indexed,
                                    ),
                                    Step(
                                      title: Text(
                                        StringAssetsConstants.writeName,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontFamily: FontsFamilyAssetsConstants
                                              .extraBold,
                                        ),
                                      ),
                                      content: TextField(
                                        style: TextStyle(
                                          fontFamily: FontsFamilyAssetsConstants
                                              .bold, // Font for entered text
                                          color: Colors
                                              .black, // Set text color if needed
                                          fontSize: 16, // Adjust size as needed
                                        ),
                                        onChanged: (value) {
                                          controller.companyName.value = value;
                                        },
                                        decoration: InputDecoration(
                                          hintText:
                                              StringAssetsConstants.writeName,
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                      isActive: _currentStep >= 3,
                                      state: _currentStep > 3
                                          ? StepState.complete
                                          : StepState.indexed,
                                    ),
                                    Step(
                                      title: Text(
                                        StringAssetsConstants.chooseCategory,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontFamily: FontsFamilyAssetsConstants
                                              .extraBold,
                                        ),
                                      ),
                                      content: CategoryDropdown(),
                                      isActive: _currentStep >= 4,
                                      state: _currentStep > 4
                                          ? StepState.complete
                                          : StepState.indexed,
                                    ),
                                    Step(
                                      title: Row(
                                        children: [
                                          Text(
                                            // 'Extra Information ',
                                            StringAssetsConstants
                                                .extraInformation,
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontFamily:
                                                  FontsFamilyAssetsConstants
                                                      .extraBold,
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                    horizontal: 3)
                                                .r,
                                            child: placeHolderText(
                                                text:
                                                    '(${StringAssetsConstants.optional})',
                                                fontSize: 17.sp,
                                                fontFamily:
                                                    FontsFamilyAssetsConstants
                                                        .light),
                                          ),
                                        ],
                                      ),
                                      content: Container(
                                        width: 310.w,
                                        child: SingleChildScrollView(
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Container(
                                                width: 250.w,
                                                height: 100.h,
                                                child: TextField(
                                                  onChanged: (value) {
                                                    // Update the description variable in the controller
                                                    controller.description
                                                        .value = value;
                                                  },
                                                  decoration: InputDecoration(
                                                    contentPadding:
                                                        EdgeInsets.all(20),
                                                    hintText:
                                                        StringAssetsConstants
                                                            .description,
                                                    hintStyle: TextStyle(
                                                      fontFamily:
                                                          FontsFamilyAssetsConstants
                                                              .bold,
                                                      color:
                                                          MainColors.greyColor,
                                                    ),
                                                    border:
                                                        OutlineInputBorder(),
                                                  ),
                                                  style: TextStyle(
                                                    color: Colors.black,
                                                    fontFamily:
                                                        FontsFamilyAssetsConstants
                                                            .extraBold,
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                width: 320.w,
                                                height: 65.h,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    placeHolderText(
                                                        text:
                                                            StringAssetsConstants
                                                                .facebookLabel,
                                                        fontSize: 22.sp,
                                                        fontFamily:
                                                            FontsFamilyAssetsConstants
                                                                .bold),
                                                    Container(
                                                      height: 50.h,
                                                      width: 200.w,
                                                      child: TextField(
                                                        onChanged: (value) {
                                                          controller
                                                              .facebookText
                                                              .value = value;
                                                        },
                                                        decoration:
                                                            InputDecoration(
                                                          hintText:
                                                              StringAssetsConstants
                                                                  .facebook,
                                                          hintStyle: TextStyle(
                                                            fontSize: 17.sp,
                                                            fontFamily:
                                                                FontsFamilyAssetsConstants
                                                                    .bold,
                                                            color: MainColors
                                                                .greyColor,
                                                          ),
                                                          border:
                                                              OutlineInputBorder(),
                                                        ),
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontFamily:
                                                              FontsFamilyAssetsConstants
                                                                  .extraBold,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Container(
                                                width: 320.w,
                                                height: 65.h,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    placeHolderText(
                                                        text:
                                                            StringAssetsConstants
                                                                .instagramLabel,
                                                        fontSize: 22.sp,
                                                        fontFamily:
                                                            FontsFamilyAssetsConstants
                                                                .bold),
                                                    Container(
                                                      height: 50.h,
                                                      width: 200.w,
                                                      child: TextField(
                                                        onChanged: (value) {
                                                          controller
                                                              .instagramText
                                                              .value = value;
                                                        },
                                                        decoration:
                                                            InputDecoration(
                                                          hintText:
                                                              StringAssetsConstants
                                                                  .instagram,
                                                          hintStyle: TextStyle(
                                                            fontSize: 17.sp,
                                                            fontFamily:
                                                                FontsFamilyAssetsConstants
                                                                    .bold,
                                                            color: MainColors
                                                                .greyColor,
                                                          ),
                                                          border:
                                                              OutlineInputBorder(),
                                                        ),
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontFamily:
                                                              FontsFamilyAssetsConstants
                                                                  .extraBold,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Container(
                                                width: 320.w,
                                                height: 65.h,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    placeHolderText(
                                                        text:
                                                            StringAssetsConstants
                                                                .numberLabel,
                                                        fontSize: 22.sp,
                                                        fontFamily:
                                                            FontsFamilyAssetsConstants
                                                                .bold),
                                                    Container(
                                                      height: 50.h,
                                                      width: 200.w,
                                                      child: TextField(
                                                        onChanged: (value) {
                                                          controller.mobileText
                                                              .value = value;
                                                        },
                                                        decoration:
                                                            InputDecoration(
                                                          hintText:
                                                              StringAssetsConstants
                                                                  .phoneNumber,
                                                          hintStyle: TextStyle(
                                                            fontSize: 17.sp,
                                                            fontFamily:
                                                                FontsFamilyAssetsConstants
                                                                    .bold,
                                                            color: MainColors
                                                                .greyColor,
                                                          ),
                                                          border:
                                                              OutlineInputBorder(),
                                                        ),
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontFamily:
                                                              FontsFamilyAssetsConstants
                                                                  .extraBold,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Container(
                                                width: 320.w,
                                                height: 65.h,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    placeHolderText(
                                                        text:
                                                            StringAssetsConstants
                                                                .domainLabel,
                                                        fontSize: 22.sp,
                                                        fontFamily:
                                                            FontsFamilyAssetsConstants
                                                                .bold),
                                                    Container(
                                                      height: 50.h,
                                                      width: 200.w,
                                                      child: TextField(
                                                        onChanged: (value) {
                                                          controller.domainText
                                                              .value = value;
                                                        },
                                                        decoration:
                                                            InputDecoration(
                                                          hintText:
                                                              StringAssetsConstants
                                                                  .domain,
                                                          hintStyle: TextStyle(
                                                            fontSize: 17.sp,
                                                            fontFamily:
                                                                FontsFamilyAssetsConstants
                                                                    .bold,
                                                            color: MainColors
                                                                .greyColor,
                                                          ),
                                                          border:
                                                              OutlineInputBorder(),
                                                        ),
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontFamily:
                                                              FontsFamilyAssetsConstants
                                                                  .extraBold,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      isActive: _currentStep >= 5,
                                      state: _currentStep > 5
                                          ? StepState.complete
                                          : StepState.indexed,
                                    ),
                                    Step(
                                      title: Text(
                                        StringAssetsConstants.submit,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontFamily: FontsFamilyAssetsConstants
                                              .extraBold,
                                        ),
                                      ),
                                      content: Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 24.0, vertical: 14.0),
                                        decoration: BoxDecoration(
                                          color: MainColors.primaryColor,
                                          borderRadius: BorderRadius.circular(
                                                  20.0)
                                              .r, // Adjust to fit button look
                                        ),
                                        child: Obx(() {
                                          // Check the loading state
                                          if (controller
                                              .onLoadingSubmitCompany.value) {
                                            return Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                SizedBox(
                                                  width: 22
                                                      .h, // Space for the loading indicator
                                                  height: 22.h,
                                                  child:
                                                      CircularProgressIndicator(
                                                    valueColor:
                                                        AlwaysStoppedAnimation<
                                                                Color>(
                                                            Colors.white),
                                                    strokeWidth: 2,
                                                  ),
                                                ),
                                                SizedBox(
                                                    width:
                                                        8.0), // Space between indicator and text
                                                Text(
                                                  StringAssetsConstants
                                                      .submitting, // Optional: Change text to indicate loading
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontFamily:
                                                        FontsFamilyAssetsConstants
                                                            .bold,
                                                    fontSize: 22.sp,
                                                  ),
                                                ),
                                              ],
                                            );
                                          } else {
                                            // Show the submit button
                                            return GestureDetector(
                                              onTap: () {
                                                // Call the submit method from ShareCompanyController
                                                controller.submitCompany();
                                              },
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text(
                                                    StringAssetsConstants
                                                        .submit,
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontFamily:
                                                          FontsFamilyAssetsConstants
                                                              .bold,
                                                      fontSize: 22.sp,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                      width:
                                                          8.0), // Optional: Space between text and icon
                                                  Icon(
                                                    Icons.send,
                                                    color:
                                                        MainColors.whiteColor,
                                                    size: 22.h,
                                                  ),
                                                ],
                                              ),
                                            );
                                          }
                                        }),
                                      ),
                                      isActive: _currentStep >= 6,
                                      state: _currentStep == 6
                                          ? StepState.indexed
                                          : StepState.complete,
                                    ),
                                  ],
                                  controlsBuilder: (BuildContext context,
                                      ControlsDetails details) {
                                    return Column(
                                      children: [
                                        SizedBox(height: 20.h),
                                        Divider(
                                          color: MainColors.greyColor,
                                          endIndent: 20,
                                          indent: 20,
                                          thickness: 1,
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 20).r,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: <Widget>[
                                              if (_currentStep < 6)
                                                GestureDetector(
                                                  onTap: details.onStepContinue,
                                                  child: Container(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                      vertical: 12.0.h,
                                                      horizontal: 24.0.w,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: MainColors
                                                          .primaryColor,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                                  20.0)
                                                              .r,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        StringAssetsConstants
                                                            .next,
                                                        style: TextStyle(
                                                          fontFamily:
                                                              FontsFamilyAssetsConstants
                                                                  .bold,
                                                          color: Colors.white,
                                                          fontSize: 18.0,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              if (_currentStep > 0)
                                                TextButton(
                                                  onPressed:
                                                      details.onStepCancel,
                                                  child: Text(
                                                    StringAssetsConstants.back,
                                                    style: TextStyle(
                                                      fontFamily:
                                                          FontsFamilyAssetsConstants
                                                              .extraBold,
                                                      color: MainColors
                                                          .primaryColor,
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                )),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 80.h,
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 0.h,
              )
            ],
          ),
        ],
      ),
    );
  }
}

class LogoPicker extends GetView<ShareCompanyController> {
  final Function(File?)? onImagePicked; // Callback for image picking

  LogoPicker({Key? key, this.onImagePicked}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Stack(
        children: [
          GestureDetector(
            onTap: () async {
              await controller.pickLogoImage(); // Call to pick the logo image
              // Notify the parent about the picked image
              if (controller.logoImage.value != null) {
                onImagePicked?.call(controller.logoImage.value);
              } else {
                onImagePicked?.call(null); // Call with null if no image picked
              }
            },
            child: Container(
              height: 200.h,
              width: 250.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                image: controller.logoImage.value != null
                    ? DecorationImage(
                        image: FileImage(controller.logoImage.value!),
                        fit: BoxFit.cover,
                      )
                    : null,
                color: Color.fromARGB(160, 255, 255, 255),
              ),
              child: controller.logoImage.value == null
                  ? Center(
                      child: Text(StringAssetsConstants.pickLogo,
                          style: TextStyle(
                              fontSize: 16.sp,
                              color: Colors.black,
                              fontFamily: FontsFamilyAssetsConstants.bold)))
                  : null,
            ),
          ),
          Positioned(
            bottom: 7.h,
            right: 7.w,
            child: GestureDetector(
              onTap: () async {
                await controller.pickLogoImage(); // Call to pick the logo image
                // Notify the parent about the picked image
                if (controller.logoImage.value != null) {
                  onImagePicked?.call(controller.logoImage.value);
                } else {
                  onImagePicked
                      ?.call(null); // Call with null if no image picked
                }
              },
              child: CircleAvatar(
                backgroundColor: MainColors.primaryColor,
                radius: 20.r,
                child: Icon(
                  Icons.edit,
                  color: Colors.white,
                  size: 15.sp,
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
