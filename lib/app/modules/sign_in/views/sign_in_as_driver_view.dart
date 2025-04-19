import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/items/date_picker_widget.dart';
import 'package:raynaa_app/app/core/components/others/custom_dropdown.dart';
import 'package:raynaa_app/app/core/components/others/custom_text_field.dart';
import 'package:raynaa_app/app/core/components/others/image_picker_component.dart';
import 'package:raynaa_app/app/core/components/others/input_page_shimmer.dart';
import 'package:raynaa_app/app/core/components/others/multi_image_picker.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/text_field_shimmer.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/endpoint_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/models/truck_model.dart';
import 'package:raynaa_app/app/modules/policy/controllers/privacy_controller.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/signin_as_driver_controller.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/truck_controller.dart';
import 'package:raynaa_app/app/settings/app_setting_controller.dart';
import 'package:raynaa_app/app/controllers/user_controller.dart';

class SignInAsDriverView extends StatelessWidget {
  // Instantiate the controller

  final TruckController truckController = Get.find<TruckController>();
  final PrivacyController privacyController = Get.put(PrivacyController());
  final UserController controller = Get.put(UserController());
  final AppSettingController appSettingController =
      Get.put(AppSettingController());
  @override
  Widget build(BuildContext context) {
    appSettingController.fetchAppSettings();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerRight,
              end: Alignment.centerLeft,
              colors: [
                MainColors.primaryColor, // Orange color
                MainColors.shadeColor, // Light orange color
              ],
            ),
          ),
        ),
        title: Text(
          StringAssetsConstants.signInSteps,
          style: TextStyle(
            fontFamily: FontsFamilyAssetsConstants.extraBold,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: controller.previousStep,
          color: Colors.white,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Step Circles
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(6, (index) {
                return Obx(
                  () => Container(
                    margin: EdgeInsets.symmetric(horizontal: 10.w),
                    decoration: BoxDecoration(
                      color: controller.currentStep.value == index
                          ? MainColors.primaryColor // Orange when active
                          : controller.currentStep.value > index
                              ? MainColors
                                  .primaryColor // Orange for completed steps
                              : Colors.grey[350],
                      shape: BoxShape.circle,
                    ),
                    width: controller.currentStep.value == index
                        ? 60.w // Larger size for the current step
                        : 40.w, // Normal size for others
                    height: controller.currentStep.value == index ? 60.h : 40.h,
                    child: Center(
                      child: controller.currentStep.value == index
                          ? Text(
                              (index + 1).toString(),
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            )
                          : controller.currentStep.value > index
                              ? Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 24.sp,
                                )
                              : SizedBox.shrink(),
                    ),
                  ),
                );
              }),
            ),
            SizedBox(height: 20.h),

            // Stepper Content (Different Widgets for each step)
            Expanded(
              child: Obx(
                () {
                  // Based on current step, show the respective content
                  if (appSettingController.onLoadingAppSettings.value) {
                    return Column(
                      children: [
                        Container(child: InputPageShimmer()),
                      ],
                    );
                  } else if (controller.currentStep.value == 0) {
                    return _buildStep1();
                  } else if (controller.currentStep.value == 1) {
                    return _buildStep2();
                  } else if (controller.currentStep.value == 2) {
                    return _buildStep3();
                  } else if (controller.currentStep.value == 3) {
                    return _buildStep4();
                  } else if (controller.currentStep.value == 4) {
                    return _buildStep5();
                  } else if (controller.currentStep.value == 5) {
                    return _buildStep6();
                  } else {
                    return SizedBox.shrink();
                  }
                },
              ),
            ),

            Obx(() {
              if (controller.onLoadingUpdateUser.value || truckController.onLoadingSubmitTruck.value || truckController.onLoadingUpdateTruck.value) {
                return WaitAnimation();
              } else {
                return PrimaryButton(
                  text: StringAssetsConstants.next,
                  width: double.infinity,
                  height: 60.h,
                  onPressed: controller.nextStep,
                );
              }
            }),
          ],
        ),
      ),
    );
  }

  // Step 1: Text Fields
  Widget _buildStep1() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 10.h,
            ),
            Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: CustomTextField(
                      onChanged: (value) {
                        controller.fullName.value = value;
                      },
                      labelText: StringAssetsConstants.fullName),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: CustomTextField(
                      maxLength: 10,
                      keyboardType: TextInputType.number,
                      onChanged: (value) {
                        controller.phoneNumber.value = value;
                      },
                      labelText: StringAssetsConstants.phoneNumber),
                ),
                Obx(() {
  return controller.isSignInWithPhoneNumber.value
      ? Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: CustomTextField(
                onChanged: (value) {
                  controller.password.value = value;
                },
                labelText: StringAssetsConstants.password,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: CustomTextField(
                onChanged: (value) {
                  controller.confirmPassword.value = value;
                },
                labelText: StringAssetsConstants.confirmPassword,
              ),
            ),
          ],
        )
      : Container(); // Or SizedBox.shrink() for zero-size
}),

              ],
            ),
            SizedBox(
              height: 16.h,
            ),
            Row(
              children: [
                SizedBox(
                  width: 26.w,
                ),
                placeHolderText(
                    color: MainColors.greyColor,
                    text: StringAssetsConstants.addIdCard,
                    fontSize: 20.sp,
                    fontFamily: FontsFamilyAssetsConstants.bold)
              ],
            ),
            SizedBox(
              height: 12.h,
            ),
            ImagePickerComponent(
              initialSvg: ImagesConstants.idCard,
              componentKey: 'idcard',
              onImagePicked: (File? image) {
                if (image != null) {
                  controller.IdCard.value = image;
                }
              },
            ),
            SizedBox(
              height: 20.h,
            ),
            Row(
              children: [
                SizedBox(
                  width: 26.w,
                ),
                placeHolderText(
                    color: MainColors.greyColor,
                    text: StringAssetsConstants.selfieWithIdCard,
                    fontSize: 20.sp,
                    fontFamily: FontsFamilyAssetsConstants.bold)
              ],
            ),
            SizedBox(
              height: 12.h,
            ),
            ImagePickerComponent(
              initialSvg: ImagesConstants.selfieWithCard,
              componentKey: 'selfie',

              ////
              onImagePicked: (File? image) {
                if (image != null) {
                  controller.selfieIdCard.value = image;
                }
              },
            ),
            SizedBox(
              height: 60.h,
            )
          ],
        ),
      ),
    );
  }

  // Step 2: Radio Buttons
  Widget _buildStep2() {
    // final List<CategoryModel> staticCategories = List.generate(
    //   20, // Change this number to make the list longer
    //   (index) => CategoryModel(id: index + 1, name: "Category ${index + 1}"),
    // );
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // TODO  : categories from endpoint
            // choose category and send it to endpoint in category variable
            Obx(() {
              return truckController.onLoadingcategories.value
                  ? TextFieldShimmer()
                  : CustomDropdown<CategoryModel>(
                      unClickable: truckController.onLoadingcategories.value,
                      dropdownKey: "category",
                      hintText: StringAssetsConstants.selectCategory,
                      resetKey: "subCategory",
                      items:
                          truckController.fetchedCategoryList.value?.data ?? [],
                      getName: (category) => category.name,
                      getId: (category) => category.id,
                      onChanged: (selectedCategory) {
                        truckController.clearSubcategoryValue.value = true;
                        truckController.cleartruckTypeValue.value = true;
                        truckController.subcategoryId.value = null;
                        truckController.truckTypeId.value = null;
                        truckController.categoryId.value = selectedCategory.id;
                        truckController.chosenCategoryName.value =
                            selectedCategory.name;

                        print(
                            'this is the selected category id ${truckController.categoryId.value}');
                        truckController.fetchSubcategories(selectedCategory.id);
                      },
                    );
            }),

            SizedBox(
              height: 32.h,
            ),

            Obx(() {
              return truckController.onLoadingSubcategories.value
                  ? TextFieldShimmer()
                  : CustomDropdown<SubcategoryModel>(
                      unClickable: truckController.onLoadingSubcategories.value,
                      dropdownKey: "subcategory",
                      hintText: truckController.onLoadingSubcategories.value
                          ? "......"
                          : StringAssetsConstants.selectSubCategory,
                      items:
                          truckController.fetchedsubcategoryList.value?.data ??
                              [],
                      getName: (Subcategory) => Subcategory.name,
                      getId: (Subcategory) => Subcategory.id,
                      onChanged: (selectedSubcategory) {
                        truckController.cleartruckTypeValue.value = true;
                        truckController.truckTypeId.value = null;
                        truckController.subcategoryId.value =
                            selectedSubcategory.id;
                        truckController.chosenSubCategoryName.value =
                            selectedSubcategory.name;
                        print(
                            'this is the selected Subcategory id ${truckController.subcategoryId.value}');
                        truckController.fetchTruckTypes(selectedSubcategory.id);
                      },
                      emptyValue: truckController.clearSubcategoryValue.value,
                    );
            }),
            SizedBox(
              height: 32.h,
            ),

            // TODO choose from dropdown   after sending the category and subcategory
            Obx(() {
              return truckController.onLoadingTruckType.value
                  ? TextFieldShimmer()
                  : CustomDropdown<TruckTypeModel>(
                      unClickable: truckController.onLoadingTruckType.value,
                      dropdownKey: "trucktype",
                      hintText: StringAssetsConstants.SelectTruckType,
                      items: truckController.fetchedTruckTypeList.value?.data ??
                          [],
                      getName: (TruckType) => TruckType.name,
                      getId: (TruckType) => TruckType.id,
                      onChanged: (selectedTruckType) {
                        truckController.truckTypeId.value =
                            selectedTruckType.id;
                        truckController.chosenTruckTypeName.value =
                            selectedTruckType.name;
                        print(
                            'this is the selected truck type id ${truckController.truckTypeId.value}');
                      },
                      emptyValue: truckController.cleartruckTypeValue.value,
                    );
            }),
            SizedBox(
              height: 32.h,
            ),
            CustomTextField(
                onChanged: (value) {
                  truckController.vehicalWeight.value = value;
                },
                labelText: StringAssetsConstants.vehicalWeight),
          ],
        ),
      ),
    );
  }

  Widget _buildStep3() {
    return Expanded(
      child: SingleChildScrollView(
        child: Obx(() {
          return Column(
            children: [
              SizedBox(
                height: 20.h,
              ),
              appSettingController.serialNumberSettings.value !=
                      EndpointConstants.missing
                  ? CustomTextField(
                      isRequired:
                          appSettingController.serialNumberSettings.value ==
                              EndpointConstants.required,
                      keyboardType: TextInputType.number,
                      onChanged: (value) {
                        truckController.serialNumber.value = value;
                      },
                      labelText: StringAssetsConstants.serialNumber)
                  : SizedBox(),
              SizedBox(
                height: 32.h,
              ),
              Row(
                children: [
                  SizedBox(
                    width: 26.w,
                  ),
                  placeHolderText(
                    color: MainColors.greyColor,
                    text: '${StringAssetsConstants.greyCard}'
                        '${appSettingController.grayCardSettings.value == EndpointConstants.required ? ' (*)' : ''}',
                    fontSize: 20.sp,
                    fontFamily: FontsFamilyAssetsConstants.bold,
                  )
                ],
              ),
              SizedBox(
                height: 12.h,
              ),
              appSettingController.grayCardSettings.value !=
                      EndpointConstants.missing
                  ? ImagePickerComponent(
                      initialSvg: ImagesConstants.document,
                      componentKey: 'greycard',
                      onImagePicked: (File? image) {
                        if (image != null) {
                          truckController.grayCard.value = image;
                        }
                      },
                    )
                  : Container(),
              SizedBox(
                height: 32.h,
              ),
              Row(
                children: [
                  SizedBox(
                    width: 26.w,
                  ),
                  placeHolderText(
                      color: MainColors.greyColor,
                      text: '${StringAssetsConstants.drivingLicense}'
                          '${appSettingController.drivingLicenseSettings.value == EndpointConstants.required ? ' (*)' : ''}',
                      fontSize: 20.sp,
                      fontFamily: FontsFamilyAssetsConstants.bold)
                ],
              ),
              SizedBox(
                height: 12.h,
              ),
              appSettingController.drivingLicenseSettings.value !=
                      EndpointConstants.missing
                  ? ImagePickerComponent(
                      initialSvg: ImagesConstants.idCard,
                      componentKey: 'drivelicense',
                      onImagePicked: (File? image) {
                        if (image != null) {
                          truckController.drivingLicense.value = image;
                        }
                      })
                  : Container(),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildStep4() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 12.h,
            ),
            Row(
              children: [
                SizedBox(
                  width: 26.w,
                ),
                Row(
                  children: [
                    placeHolderText(
                        color: MainColors.greyColor,
                        text: '${StringAssetsConstants.insuranceCertificate}'
                            '${appSettingController.insuranceCertificateSettings.value == EndpointConstants.required ? ' (*)' : ''}',
                        fontSize: 20.sp,
                        fontFamily: FontsFamilyAssetsConstants.bold)
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 12.h,
            ),
            appSettingController.insuranceCertificateSettings.value !=
                    EndpointConstants.missing
                ? ImagePickerComponent(
                    initialSvg: ImagesConstants.document,
                    componentKey: 'insuranceCertificate',
                    onImagePicked: (File? image) {
                      if (image != null) {
                        truckController.insuranceCertificate.value = image;
                      }
                    })
                : Container(),
            SizedBox(
              height: 32.h,
            ),
            appSettingController.insuranceExpiryDateSettings.value !=
                    EndpointConstants.missing
                ? DatePickerWidget(
                    initialDateText: StringAssetsConstants.insuranceEndDate,
                    height: 70.h,
                    width: 400.w,
                    borderColor: Colors.grey,
                    iconColor: Colors.black,
                  )
                : Container(),
            SizedBox(
              height: 50.h,
            ),
            Row(
              children: [
                SizedBox(
                  width: 26.w,
                ),
                placeHolderText(
                    color: MainColors.greyColor,
                    text:
                        '${StringAssetsConstants.PeriodicMonitoringCertificate}'
                        '${appSettingController.inspectionCertificateSettings.value == EndpointConstants.required ? ' (*)' : ''}',
                    fontSize: 20.sp,
                    fontFamily: FontsFamilyAssetsConstants.bold)
              ],
            ),
            SizedBox(
              height: 12.h,
            ),
            appSettingController.inspectionCertificateSettings.value !=
                    EndpointConstants.missing
                ? ImagePickerComponent(
                    initialSvg: ImagesConstants.document,
                    componentKey: 'periodicMonitoring',
                    onImagePicked: (File? image) {
                      if (image != null) {
                        truckController.inspectionCertificate.value = image;
                      }
                    })
                : Container(),
            SizedBox(
              height: 32.h,
            ),
            appSettingController.nextInspectionDateSettings.value !=
                    EndpointConstants.missing
                ? DatePickerWidget(
                    initialDateText:
                        StringAssetsConstants.dateOfNextPeriodicMonitoring,
                    height: 70.h,
                    width: 400.w,
                    borderColor: Colors.grey,
                    iconColor: Colors.black,
                  )
                : Container(),
            SizedBox(
              height: 50.h,
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStep5() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 12.h,
            ),
            Row(
              children: [
                SizedBox(
                  width: 26.w,
                ),
                placeHolderText(
                    color: MainColors.greyColor,
                    text: StringAssetsConstants.vehicalPhotos,
                    fontSize: 20.sp,
                    fontFamily: FontsFamilyAssetsConstants.bold),
              ],
            ),
            SizedBox(
              height: 6.h,
            ),
            MultiImagePickerComponent(
              initialSvg: ImagesConstants.carPhotos,
              componentKey: 'vihecalphotos',
              onImagesPicked: (List<File> images) {
                truckController.truckImages.value = images;
              },
            ),
            SizedBox(
              height: 20.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  StringAssetsConstants.isTheVehicalRelatedToACertainAgency,
                  style: TextStyle(
                      fontSize: 16.sp,
                      fontFamily: FontsFamilyAssetsConstants.bold),
                ),
                SizedBox(width: 10.w),
                Obx(() => GestureDetector(
                      onTap: () {
                        truckController.affiliatedWithAgency.value == 1
                            ? truckController.affiliatedWithAgency.value = 0
                            : truckController.agencyDocument.value = null;
                        truckController.affiliatedWithAgency.value = 1;
                      },
                      child: Container(
                        width: 30.w,
                        height: 30.w,
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromARGB(255, 0, 0, 0),
                              width: 2.w),
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        child: truckController.affiliatedWithAgency.value == 1
                            ? Center(
                                child: Container(
                                  width: 20.w,
                                  height: 20.w,
                                  color: Colors.orange,
                                ),
                              )
                            : null,
                      ),
                    )),
              ],
            ),
            SizedBox(
              height: 60.h,
            ),
            appSettingController.affiliatedWithAgencySettings.value !=
                        EndpointConstants.missing &&
                    truckController.affiliatedWithAgency.value == 1
                ? Column(
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            width: 26.w,
                          ),
                          placeHolderText(
                              color: MainColors.greyColor,
text: '${StringAssetsConstants.agencyDocuments}'
    '${appSettingController.affiliatedWithAgencySettings.value == EndpointConstants.required ? ' (*)' : ''}',
                              fontSize: 20.sp,
                              fontFamily: FontsFamilyAssetsConstants.bold),
                        ],
                      ),
                      SizedBox(
                        height: 6.h,
                      ),
                      ImagePickerComponent(
                          initialSvg: ImagesConstants.document,
                          componentKey: 'agencyDocument',
                          onImagePicked: (File? image) {
                            if (image != null) {
                              truckController.agencyDocument.value = image;
                            }
                          }),
                    ],
                  )
                // ? MultiImagePickerComponent(
                //     initialSvg: ImagesConstants.idCard,
                //     componentKey: 'agencyDocument',
                //     onImagesPicked: (List<File> images) {
                //       truckController.agencyDocument.value = images;
                //     },
                //   )
                : Container(),
          ],
        ),
      ),
    );
  }

  // Step 3: Large Text and Radio Button
  Widget _buildStep6() {
    // Initialize the controller

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top Text
        placeHolderText(
            text: StringAssetsConstants.termsOfCondition,
            fontSize: 20.sp,
            fontFamily: FontsFamilyAssetsConstants.bold),
        SizedBox(height: 20.h),

        // Scrollable Container
        Container(
          width: 0.9.sw,
          height: 0.5.sh, // 70% of screen height
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Obx(() {
              if (privacyController.isLoadingtermsOfUseHtml.value) {
                return WaitAnimation();
              } else {
                return Html(
                  data: privacyController.termsOfUseHtml.value,
                  style: {
                    "body": Style(
                      fontFamily: FontsFamilyAssetsConstants.bold,
                      fontSize: FontSize(18.sp),
                      color: Colors
                          .black, // Ensure content is visible on the background
                    ),
                  },
                );
              }
            }),
          ),
        ),
        SizedBox(height: 20.h),

        // Outlined Box with Clickable Toggle
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              StringAssetsConstants.iReadAndAgreeToTheTerms,
              style: TextStyle(
                  fontSize: 16.sp, fontFamily: FontsFamilyAssetsConstants.bold),
            ),
            SizedBox(width: 10.w),
            Obx(() => GestureDetector(
                  onTap: () {
                    controller.confirmation.value =
                        !controller.confirmation.value;
                  },
                  child: Container(
                    width: 30.w,
                    height: 30.w,
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: const Color.fromARGB(255, 0, 0, 0),
                          width: 2.w),
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: controller.confirmation.value
                        ? Center(
                            child: Container(
                              width: 20.w,
                              height: 20.w,
                              color: Colors.orange,
                            ),
                          )
                        : null,
                  ),
                )),
          ],
        ),
      ],
    );
  }
}
