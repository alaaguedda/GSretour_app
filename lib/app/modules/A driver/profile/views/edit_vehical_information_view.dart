import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/others/Typing_text_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/animation_boom.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/components/others/faded_divider.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/truck_controller.dart';
import 'package:raynaa_app/app/modules/sign_in/views/sign_in_as_driver_view.dart';
import 'package:raynaa_app/app/controllers/user_controller.dart';

class EditVehicalInformationView extends StatelessWidget {
  final TruckController truckController = Get.put(TruckController());
  final UserController userController = Get.find<UserController>();
  final RxList<int> selectedIndexes = <int>[].obs;

  EditVehicalInformationView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    truckController.fetchtruck();
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      body: Obx(() {
        if (truckController.onLoadingtruck.value ||
            (truckController.currentTruck.value == null ||
                userController.currentUser.value == null)) {
          return Center(child: WaitAnimation());
        } else {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
            child: Column(
              children: [
                SizedBox(
                  height: 40.h,
                ),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 0.w, vertical: 14.h),
                  width: double.infinity,
                  color: MainColors.whiteColor,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        child: IconButton(
                            onPressed: () {
                              Get.back();
                            },
                            icon: Icon(Icons.arrow_back_ios)),
                      ),
                      Container(
                        width: 280.w,
                        child: Center(
                          child: placeHolderText(
                              text:
                                  StringAssetsConstants.editVehicalInformation,
                              fontSize: 30.sp,
                              fontFamily: FontsFamilyAssetsConstants.extraBold),
                        ),
                      ),
                      SizedBox(
                        width: 55.w,
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        truckController.currentTruck.value!.images != null &&
                                truckController
                                    .currentTruck.value!.images!.isNotEmpty
                            ?SizedBox(
  height: 150.h,
  child: truckController.currentTruck.value!.images!.length == 1
      ? Center(
          child: ClipOval(
            child: Image.network(
              truckController.currentTruck.value!.images![0],
              width: 150.w,
              height: 150.h,
              fit: BoxFit.cover,
              loadingBuilder: (BuildContext context, Widget child,
                  ImageChunkEvent? loadingProgress) {
                if (loadingProgress == null) {
                  return child; // Once the image is loaded, return the image itself
                } else {
                  return Center(child: WaitAnimation()); // Show loading indicator while the image is loading
                }
              },
            ),
          ),
        )
      : ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: truckController.currentTruck.value!.images!.length,
          separatorBuilder: (_, __) => SizedBox(width: 10.w),
          itemBuilder: (context, index) {
            final imageUrl =
                truckController.currentTruck.value!.images![index];
            return ClipOval(
              child: Image.network(
                imageUrl,
                width: 150.w,
                height: 150.h,
                fit: BoxFit.cover,
                loadingBuilder: (BuildContext context, Widget child,
                    ImageChunkEvent? loadingProgress) {
                  if (loadingProgress == null) {
                    return child; // Once the image is loaded, return the image itself
                  } else {
                    return Center(child: WaitAnimation()); // Show loading indicator while the image is loading
                  }
                },
              ),
            );
          },
        ),
)

                            : BoomAnimation(
                                child: Center(
                                  child: Image.asset(
                                    ImagesConstants.carryingGmc,
                                    height: 200.h,
                                    width: 380.w,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                        SizedBox(height: 26.h),

                        // Orange Divider
                        FadedDivider(
                          color: MainColors.primaryColor,
                          thickness: 3,
                          width: 390.w,
                        ),
                        SizedBox(height: 16.h),

                        // First Row with Text
                        Row(
                          children: [
                            TypingText(
                              text: StringAssetsConstants.vehicalInformation,
                              style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w600,
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),

                        // First Row with Two Texts
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              StringAssetsConstants.type,
                              style: TextStyle(
                                  fontFamily: FontsFamilyAssetsConstants.bold,
                                  fontSize: 16.sp),
                            ),
                            SizedBox(
                              width: 40.w,
                            ),
                            Text(
                              truckController.currentTruck.value!.truckType!,
                              style: TextStyle(
                                  fontFamily: FontsFamilyAssetsConstants.bold,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        SizedBox(height: 4.h),

                        // Similar Rows
                        _buildDetailRow(StringAssetsConstants.vehicalModel,
                            truckController.currentTruck.value!.truckType!),
                        // _buildDetailRow(StringAssetsConstants.vehicalWeight, "2022"),
                        _buildDetailRow(StringAssetsConstants.vehicalNumber,
                            truckController.currentTruck.value!.serialNumber!),
                        SizedBox(height: 16.h),

                        // Section Header
                        Row(
                          children: [
                            TypingText(
                              text: StringAssetsConstants.photosAndPapers,
                              style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w600,
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),

                        // Feature Rows with Checkboxes
                        _buildFeatureRow(
                            0,
                            StringAssetsConstants.vehicalPhotos,
                            (userController.currentUser.value!.truck!.images !=
                                    null &&
                                userController.currentUser.value!.truck!.images!
                                    .isNotEmpty)),
                        _buildFeatureRow(
                            1,
                            StringAssetsConstants.greyCard,
                            userController.currentUser.value!.truck!.grayCard !=
                                null),
                        _buildFeatureRow(
                            2,
                            StringAssetsConstants.drivingLicense,
                            userController
                                    .currentUser.value!.truck!.drivingLicense !=
                                null),
                        _buildFeatureRow(
                            3,
                            StringAssetsConstants.insuranceCertificate,
                            userController.currentUser.value!.truck!
                                    .insuranceCertificate !=
                                null),
                        _buildFeatureRow(
                            4,
                            StringAssetsConstants.scannerCertificate,
                            userController.currentUser.value!.truck!
                                    .inspectionCertificate !=
                                null),
                        _buildFeatureRow(
                            5,
                            StringAssetsConstants.agencyDocuments,
                            userController
                                    .currentUser.value!.truck!.agencyDocument !=
                                null),
                        SizedBox(height: 36.h),

                        // Empty Container
                        PrimaryButton(
                            text: StringAssetsConstants.EDIT,
                            onPressed: () {
                              truckController.fetchcategories();
                              userController.updateTruckState.value = true;
                              print(
                                  "this is the step ${userController.currentStep.value}");
                              Get.to(SignInAsDriverView());
                            })
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }
      }),
    );
  }

  // Helper Method for Detail Rows
  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          width: 120.w,
          child: Text(
            label,
            style: TextStyle(
                fontFamily: FontsFamilyAssetsConstants.bold, fontSize: 16.sp),
          ),
        ),
        SizedBox(
          width: 16.w,
        ),
        Text(
          value,
          style: TextStyle(
              fontFamily: FontsFamilyAssetsConstants.bold,
              fontSize: 16.sp,
              fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  // Helper Method for Feature Rows with Checkboxes
  Widget _buildFeatureRow(int index, String feature, bool isSelected) {
    return Padding(
      padding: EdgeInsets.all(2.0.r),
      child: AnimationAllDirection(
        delay: index * 30 + 300,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              feature,
              style: TextStyle(
                fontSize: 16.sp,
                fontFamily: FontsFamilyAssetsConstants.bold,
              ),
            ),
            Container(
              height: 28.h,
              width: 28.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6.r),
                color: isSelected ? Colors.orange : Colors.transparent,
                border: Border.all(
                  color: isSelected ? Colors.orange : Colors.grey,
                  width: 1.5.w,
                ),
              ),
              child: isSelected
                  ? Icon(
                      Icons.check,
                      size: 16.w,
                      color: Colors.white,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
