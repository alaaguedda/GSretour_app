// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:raynaa_app/app/core/components/buttons/normal_button_component.dart';
// import 'package:raynaa_app/app/core/components/items/trip_state_component.dart';
// import 'package:raynaa_app/app/core/components/others/Typing_text_component.dart';
// import 'package:raynaa_app/app/core/components/others/faded_divider.dart';
// import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
// import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
// import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
// import 'package:raynaa_app/app/core/constants/images_constants.dart';
// import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
// import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
// import 'package:raynaa_app/app/core/styles/colors.dart';

// class OrderDetailsView extends StatelessWidget {
//   final int orderState = 3;
//   OrderDetailsView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: MainColors.whiteColor,
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 20.w),
//         child: Column(
//           children: [
//             SizedBox(
//               height: 50.h,
//             ),
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 20.w),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   GestureDetector(
//                       onTap: () {
//                         Get.back();
//                       },
//                       child: Icon(Icons.arrow_back)),
//                   placeHolderText(
//                       text: StringAssetsConstants.orderDetails,
//                       fontSize: 28.sp,
//                       fontFamily: FontsFamilyAssetsConstants.extraBold),
//                   SizedBox(
//                     width: 20.w,
//                   )
//                 ],
//               ),
//             ),
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     SizedBox(
//                       height: 0.h,
//                     ),

//                     SizedBox(
//                       height: 20.h,
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         placeHolderText(
//                             text: StringAssetsConstants.renterINformation,
//                             fontSize: 22.sp,
//                             fontFamily: FontsFamilyAssetsConstants.bold),
//                         // Container(
//                         //   width: 200.w,
//                         //   child: Row(
//                         //     children: [
//                         //       placeHolderText(
//                         //           text: StringAssetsConstants.onWaiting,
//                         //           fontSize: 20.sp,
//                         //           fontFamily: FontsFamilyAssetsConstants.bold)
//                         //     ],
//                         //   ),
//                         // )
//                       ],
//                     ),
//                     SizedBox(
//                       height: 18.h,
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.all(8.0).r,
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceAround,
//                         children: [
//                           AnimationAllDirection(
//                             direction:Get.locale?.languageCode == 'ar'? Direction.right:Direction.left,
//                                   delay: 500,
//                             child: Container(
//                               height: 80.r,
//                               width: 80.r,
//                               child: Image.asset(
//                                 height: 80.h,
//                                 ImagesConstants.driverFace,
//                                 fit: BoxFit
//                                     .cover, // Ensure the image fits well within the CircleAvatar
//                               ),
//                             ),
//                           ),
//                           Container(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 AnimationAllDirection(
//                                   direction: Direction.right,
//                                   delay: 420,

//                                   child: Row(
//                                     children: [
//                                       placeHolderText(
//                                           text: 'علي عيسى',
//                                           fontSize: 22.sp,
//                                           fontFamily:
//                                               FontsFamilyAssetsConstants.extraBold)
//                                     ],
//                                   ),
//                                 ),
//                                 AnimationAllDirection(
//                                   direction: Direction.right,
//                                   delay: 440,
//                                   child: Row(
//                                     children: [
//                                       placeHolderText(
//                                           text: StringAssetsConstants.renter,
//                                           fontSize: 20.sp,
//                                           fontFamily:
//                                               FontsFamilyAssetsConstants.bold),
//                                     ],
//                                   ),
//                                 ),
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     AnimationAllDirection(
//                                       direction: Direction.left,
//                                       delay: 400,
//                                       child: Icon(
//                                         Icons.star,
//                                         color: MainColors.primaryColor,
//                                       ),
//                                     ),
//                                     AnimationAllDirection(
//                                       direction: Direction.left,
//                                       delay: 410,
//                                       child: Icon(
//                                         Icons.star,
//                                         color: MainColors.primaryColor,
//                                       ),
//                                     ),
//                                     AnimationAllDirection(
//                                       direction: Direction.left,
//                                       delay: 420,
//                                       child: Icon(
//                                         Icons.star,
//                                         color: MainColors.primaryColor,
//                                       ),
//                                     ),
//                                     AnimationAllDirection(
//                                       direction: Direction.left,
//                                       delay: 430,
//                                       child: Icon(
//                                         Icons.star,
//                                         color: MainColors.primaryColor,
//                                       ),
//                                     ),
//                                     AnimationAllDirection(
//                                       direction: Direction.left,
//                                       delay: 440,
//                                       child: Icon(
//                                         Icons.star,
//                                         color: MainColors.primaryColor,
//                                       ),
//                                     ),
//                                   ],
//                                 )
//                               ],
//                             ),
//                           ),
//                           AnimationAllDirection(
//                             delay: 500,
//                             direction: Get.locale?.languageCode == 'ar'? Direction.left:Direction.right,
//                             child: NormalButton(
//                               iconHeight: 26.h,
//                               height: 50.h,
//                               icon: IconsConstatns.phoneCalling,
//                               width: 140.w,
//                               text: StringAssetsConstants.call,
//                               onPressed: () {},
//                               color1: Color.fromARGB(210, 73, 106, 177),
//                               color2: Color.fromARGB(255, 23, 68, 141),
//                               shadowColor: Color.fromARGB(255, 16, 39, 87),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     SizedBox(
//                       height: 18.h,
//                     ),
//                     Padding(
//                       padding: EdgeInsets.all(12.0).r,
//                       child: FadedDivider(
//                         color: MainColors.dividerGrey,
//                         thickness: 1.2,
//                         width: 350.w,
//                       ),
//                     ),
//                     Row(
//                       children: [
//                         SizedBox(
//                           width: 30.w,
//                         ),
//                         placeHolderText(
//                             text: StringAssetsConstants.orderState,
//                             fontSize: 20.sp,
//                             fontFamily: FontsFamilyAssetsConstants.bold)
//                       ],
//                     ),
//                     SizedBox(
//                       height: 6.sp,
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.all(12.0).r,
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                         AnimationAllDirection(
//                           direction: Direction.right,
//                           delay: 450,
//                           child: TripStateComponent(
//                             state: orders,
//                             stateActivatable: orderState == 1,
//                             height: orderState == 1 ? 66.h : 50.h,
//                             width: orderState == 1 ? 66.w : 50.w,
//                             text: StringAssetsConstants.onWaiting,
//                             icon: IconsConstatns.clock,
//                             circleColor: orderState == 1
//                                 ? MainColors.primaryColor
//                                 : MainColors.grey,
//                           ),
//                         ),
//                         AnimationAllDirection(
//                           direction: Direction.right,
//                           delay: 400,
//                           child: TripStateComponent(
//                             stateActivatable: orderState == 2,
//                             height: orderState == 2 ? 66.h : 50.h,
//                             width: orderState == 2 ? 66.w : 50.w,
//                             text: StringAssetsConstants.accepted,
//                             icon: IconsConstatns.doubleAccepted,
//                             circleColor: orderState == 2
//                                 ? MainColors.primaryColor
//                                 : MainColors.grey,
//                           ),
//                         ),
//                         AnimationAllDirection(
//                           direction: Direction.right,
//                           delay: 350,
//                           child: TripStateComponent(
//                             stateActivatable: orderState == 3,
//                             height: orderState == 3 ? 66.h : 50.h,
//                             width: orderState == 3 ? 66.w : 50.w,
//                             text: StringAssetsConstants.onDoing,
//                             icon: IconsConstatns.onDoing,
//                             circleColor: orderState == 3
//                                 ? MainColors.primaryColor
//                                 : MainColors.grey,
//                           ),
//                         ),
//                         AnimationAllDirection(
//                           direction: Direction.right,
//                           delay: 300,
//                           child: TripStateComponent(
//                             stateActivatable: orderState == 4,
//                             height: orderState == 4 ? 66.h : 50.h,
//                             width: orderState == 4 ? 66.w : 50.w,
//                             text: StringAssetsConstants.completed,
//                             icon: IconsConstatns.tickSquar,
//                             circleColor: orderState == 4
//                                 ? MainColors.primaryColor
//                                 : MainColors.grey,
//                           ),
//                         ),
//                         ],
//                       ),
//                     ),
//                     SizedBox(height: 10.h,),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         NormalButton(
//                           height: 50.h,
//                           width: 150.w,
//                           text: StringAssetsConstants.cancelTrip,
//                           onPressed: () {},
//                           color1: Color.fromARGB(197, 244, 67, 54),
//                           color2: const Color.fromARGB(255, 156, 38, 30),
//                           shadowColor: const Color.fromARGB(255, 109, 23, 16),
//                         ),
//                       ],
//                     ),
//                     SizedBox(
//                       height: 10.h,
//                     ),

//                     Padding(
//                       padding: EdgeInsets.all(12.0).r,
//                       child: FadedDivider(
//                         color: MainColors.dividerGrey,
//                         thickness: 1.2,
//                         width: 350.w,
//                       ),
//                     ),
//                     Row(
//                       children: [
//                         SizedBox(
//                           width: 30.w,
//                         ),
//                         placeHolderText(
//                             text: StringAssetsConstants.theWay,
//                             fontSize: 20.sp,
//                             fontFamily: FontsFamilyAssetsConstants.extraBold)
//                       ],
//                     ),
//                     Padding(
//                       padding: EdgeInsets.all(18.0).r,
//                       child: Container(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Start Location
//                             Container(
//                               padding: EdgeInsets.only(bottom: 0.0.h),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     width: 8.w,
//                                     height: 8.w,
//                                     decoration: BoxDecoration(
//                                         shape: BoxShape.circle,
//                                         color: Colors.black),
//                                   ),
//                                   SizedBox(width: 8.w),
//                                   Text('نيويورك سيتي',
//                                       style: TextStyle(
//                                           color: MainColors.blackColor,
//                                           fontSize: 17.sp,
//                                           fontFamily:
//                                               FontsFamilyAssetsConstants.bold)),
//                                 ],
//                               ),
//                             ),
//                             // Line
//                             Padding(
//                               padding: EdgeInsets.symmetric(horizontal: 2.5.w),
//                               child: Container(
//                                 width: 2.w,
//                                 height: 20.h,
//                                 color: Colors.black,
//                               ),
//                             ),
//                             // End Location
//                             Container(
//                               padding: EdgeInsets.only(top: 0.0.h),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     width: 8.w,
//                                     height: 8.w,
//                                     decoration: BoxDecoration(
//                                         shape: BoxShape.circle,
//                                         color: Colors.black),
//                                   ),
//                                   SizedBox(width: 8.w),
//                                   Text('البياضة ، الوادي',
//                                       style: TextStyle(
//                                           color: MainColors.blackColor,
//                                           fontSize: 17.sp,
//                                           fontFamily:
//                                               FontsFamilyAssetsConstants.bold)),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.all(12.0).r,
//                       child: FadedDivider(
//                         color: MainColors.dividerGrey,
//                         thickness: 1.2,
//                         width: 350.w,
//                       ),
//                     ),
//                     Row(
//                       children: [
//                         SizedBox(
//                           width: 12.w,
//                         ),
//                         placeHolderText(
//                             text: StringAssetsConstants.theWantedVehical,
//                             fontSize: 20.sp,
//                             fontFamily: FontsFamilyAssetsConstants.extraBold)
//                       ],
//                     ),
//                     Row(
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.all(12.0).r,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               placeHolderText(
//                                   text: StringAssetsConstants.vehicalType,
//                                   fontSize: 20.sp,
//                                   fontFamily:
//                                       FontsFamilyAssetsConstants.extraBold),
//                               placeHolderText(
//                                   text: StringAssetsConstants.type,
//                                   fontSize: 20.sp,
//                                   fontFamily:
//                                       FontsFamilyAssetsConstants.extraBold),
//                             ],
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: Column(
//                             children: [
//                               placeHolderText(
//                                   text: 'المركبة ',
//                                   fontSize: 20.sp,
//                                   fontFamily: FontsFamilyAssetsConstants.bold),
//                               placeHolderText(
//                                   text: 'المركبة ',
//                                   fontSize: 20.sp,
//                                   fontFamily: FontsFamilyAssetsConstants.bold),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                     Padding(
//                       padding: EdgeInsets.all(12.0).r,
//                       child: FadedDivider(
//                         color: MainColors.dividerGrey,
//                         thickness: 1.2,
//                         width: 350.w,
//                       ),
//                     ),
//                     Row(
//                       children: [
//                         SizedBox(
//                           width: 12.w,
//                         ),
//                         placeHolderText(
//                             text: StringAssetsConstants.tripDateAndTime,
//                             fontSize: 20.sp,
//                             fontFamily: FontsFamilyAssetsConstants.extraBold),
//                       ],
//                     ),
//                     Padding(
//                       padding: EdgeInsets.all(8.0).r,
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         children: [
//                           Container(
//                             child: Row(
//                               children: [
//                                 placeHolderText(
//                                     text: StringAssetsConstants.tripDate,
//                                     fontSize: 22.sp,
//                                     fontFamily:
//                                         FontsFamilyAssetsConstants.extraBold),
//                                 TypingText(
//                                     text: ' 13/12/2024',
//                                     style: TextStyle(
//                                         fontFamily:
//                                             FontsFamilyAssetsConstants.bold))
//                               ],
//                             ),
//                           ),
//                           SizedBox(width: 18.w,),
//                           Container(
//                             child: Row(
//                               children: [
//                                 placeHolderText(
//                                     text: StringAssetsConstants.tripTime,
//                                     fontSize: 22.sp,
//                                     fontFamily:
//                                         FontsFamilyAssetsConstants.extraBold),
//                                 TypingText(
//                                     text: ' ايام 3 ',
//                                     style: TextStyle(
//                                         fontFamily:
//                                             FontsFamilyAssetsConstants.bold))
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.all(12.0).r,
//                       child: FadedDivider(
//                         color: MainColors.dividerGrey,
//                         thickness: 1.2,
//                         width: 350.w,
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(StringAssetsConstants.totalPrice,
//                               style: TextStyle(
//                                   fontSize: 17.sp,
//                                   fontWeight: FontWeight.bold,
//                                   fontFamily: FontsFamilyAssetsConstants.bold)),
//                           Text('25000دج',
//                               style: TextStyle(
//                                   fontSize: 17.sp,
//                                   fontFamily: FontsFamilyAssetsConstants.bold)),
//                         ],
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(StringAssetsConstants.adminstrationTax,
//                               style: TextStyle(
//                                   fontSize: 17.sp,
//                                   fontWeight: FontWeight.bold,
//                                   fontFamily: FontsFamilyAssetsConstants.bold)),
//                           Text('2000دج',
//                               style: TextStyle(
//                                   fontSize: 17.sp,
//                                   fontFamily: FontsFamilyAssetsConstants.bold)),
//                         ],
//                       ),
//                     ),

//                     // Fifth indicator row
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(StringAssetsConstants.yourBalanceInTheTrip,
//                               style: TextStyle(
//                                   fontSize: 17.sp,
//                                   fontWeight: FontWeight.bold,
//                                   fontFamily:
//                                       FontsFamilyAssetsConstants.extraBold)),
//                           Text('27000دج',
//                               style: TextStyle(
//                                   color: MainColors.primaryColor,
//                                   fontSize: 19.sp,
//                                   fontFamily: FontsFamilyAssetsConstants.bold)),
//                         ],
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.all(12.0).r,
//                       child: FadedDivider(
//                         color: MainColors.dividerGrey,
//                         thickness: 1.2,
//                         width: 350.w,
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           placeHolderText(
//                               text: StringAssetsConstants.rateTheDriver,
//                               fontSize: 20.sp,
//                               fontFamily: FontsFamilyAssetsConstants.bold),
//                            Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     AnimationAllDirection(
//                                       direction: Direction.left,
//                                       delay: 400,
//                                       child: Icon(
//                                         Icons.star,
//                                         color: MainColors.primaryColor,
//                                       ),
//                                     ),
//                                     AnimationAllDirection(
//                                       direction: Direction.left,
//                                       delay: 410,
//                                       child: Icon(
//                                         Icons.star,
//                                         color: MainColors.primaryColor,
//                                       ),
//                                     ),
//                                     AnimationAllDirection(
//                                       direction: Direction.left,
//                                       delay: 420,
//                                       child: Icon(
//                                         Icons.star,
//                                         color: MainColors.primaryColor,
//                                       ),
//                                     ),
//                                     AnimationAllDirection(
//                                       direction: Direction.left,
//                                       delay: 430,
//                                       child: Icon(
//                                         Icons.star,
//                                         color: MainColors.primaryColor,
//                                       ),
//                                     ),
//                                     AnimationAllDirection(
//                                       direction: Direction.left,
//                                       delay: 440,
//                                       child: Icon(
//                                         Icons.star,
//                                         color: MainColors.primaryColor,
//                                       ),
//                                     ),
//                                   ],
//                                 )
//                         ],
//                       ),
//                     ),
//                     SizedBox(
//                       height: 50.h,
//                     )
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
