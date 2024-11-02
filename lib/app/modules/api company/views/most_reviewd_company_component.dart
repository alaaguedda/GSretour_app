// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
// import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
// import 'package:raynaa_app/app/core/styles/colors.dart';
// import 'package:raynaa_app/app/modules/api%20company/model/api_company_model.dart';
// import 'package:raynaa_app/app/modules/api%20company/controllers/most_reviewed_controller.dart';
// import 'custom_network_image.dart';

// class MostReviewedCompanyComponent extends StatelessWidget {
//   final ApiCompanyModelFake company;

//   const MostReviewedCompanyComponent({
//     Key? key,
//     required this.company,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     // Initialize or get the MostReviewedController instance
//     final mostReviewedController = Get.find<MostReviewedController>();

//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: GestureDetector(
//         onTap: () {
//           print(company.imageUrl); // Handle tap event
//         },
//         child: Container(
//           height: 400.h,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(15.r),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.2),
//                 blurRadius: 5,
//                 offset: Offset(0, 3),
//               ),
//             ],
//           ),
//           child: Stack(
//             children: [
//               // Use CustomNetworkImage for image handling
//               ClipRRect(
//                 borderRadius: BorderRadius.vertical(top: Radius.circular(15.r)),
//                 child: CustomNetworkImage(
//                   imageUrl: company.imageUrl,
//                   height: 250.h,
//                   width: double.infinity,
//                 ),
//               ),
//               // Rating area and checkmark icon
//               Positioned(
//                 top: 10.h,
//                 left: 10.w,
//                 child: Container(
//                   height: 25.h,
//                   width: 55.w,
//                   decoration: BoxDecoration(
//                     boxShadow: [
//                       BoxShadow(
//                         blurRadius: 5,
//                         spreadRadius: 0.5,
//                         color: Color.fromARGB(86, 48, 48, 48),
//                         offset: Offset(0, 1),
//                       ),
//                     ],
//                     borderRadius: BorderRadius.circular(5.r),
//                     color: MainColors.whiteColor,
//                   ),
//                   child: Stack(
//                     children: [
//                       Positioned(
//                         left: 0,
//                         child: Container(
//                           width: 25.w,
//                           height: 25.h,
//                           color: mostReviewedController.getRatingColor(company.avgRating),
//                           child: Padding(
//                             padding: const EdgeInsets.all(1.0).r,
//                             child: Center(
//                               child: Container(
//                                 height: 20.h,
//                                 width: 20.w,
//                                 child: SvgPicture.asset(
//                                   IconsConstatns.star,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       Positioned(
//                         right: 4,
//                         top: 0,
//                         bottom: 0,
//                         child: Center(
//                           child: Text(
//                             company.avgRating.toString(),
//                             style: TextStyle(
//                               fontSize: 15.sp,
//                               fontFamily: FontsFamilyAssetsConstants.bold,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               // Verified tag and company details
//               Positioned(
//                 top: 15.h,
//                 right: 15.w,
//                 child: Row(
//                   textDirection: TextDirection.ltr,
//                   children: [
//                     Text(
//                       'موثق',
//                       style: TextStyle(
//                         fontSize: 17.sp,
//                         fontFamily: FontsFamilyAssetsConstants.light,
//                         color: MainColors.whiteColor,
//                       ),
//                     ),
//                     SizedBox(width: 7.w),
//                     SvgPicture.asset(
//                       IconsConstatns.verified,
//                       height: 25.h,
//                     ),
//                   ],
//                 ),
//               ),
//               Positioned(
//                 bottom: 0,
//                 child: Container(
//                   height: 120.h,
//                   width: double.infinity,
//                   padding: EdgeInsets.symmetric(horizontal: 12.w),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Expanded(
//                             child: Row(
//                               children: [
//                                 Container(
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(12.r),
//                                     gradient: LinearGradient(
//                                       colors: [
//                                         Color.fromARGB(255, 231, 131, 0),
//                                         Colors.yellow,
//                                       ],
//                                       begin: Alignment.centerRight,
//                                       end: Alignment.centerLeft,
//                                     ),
//                                   ),
//                                   height: 23.h,
//                                   width: 60.w,
//                                   child: Center(
//                                     child: Text(
//                                       'مميزة',
//                                       style: TextStyle(
//                                         color: MainColors.whiteColor,
//                                         fontFamily: FontsFamilyAssetsConstants.light,
//                                         fontSize: 13.sp,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 SizedBox(width: 5.w),
//                                 Expanded(
//                                   child: Text(
//                                     company.name,
//                                     overflow: TextOverflow.ellipsis,
//                                     style: TextStyle(
//                                       color: Colors.black,
//                                       fontSize: 16.sp,
//                                       fontFamily: FontsFamilyAssetsConstants.extraBold,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           SizedBox(width: 8.w),
//                           Row(
//                             children: [
//                               CircleAvatar(
//                                 backgroundColor: Colors.white,
//                                 radius: 10.r,
//                                 child: Icon(Icons.circle, color: Colors.black, size: 20.sp),
//                               ),
//                               SizedBox(width: 4.w),
//                               CircleAvatar(
//                                 backgroundColor: Colors.white,
//                                 radius: 10.r,
//                                 child: Icon(Icons.circle, color: Colors.black, size: 20.sp),
//                               ),
//                               SizedBox(width: 4.w),
//                               CircleAvatar(
//                                 backgroundColor: Colors.white,
//                                 radius: 10.r,
//                                 child: Icon(Icons.circle, color: Colors.black, size: 20.sp),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: 8.h),
//                       Row(
//                         children: [
//                           Text(
//                             company.address,
//                             style: TextStyle(
//                               fontFamily: FontsFamilyAssetsConstants.light,
//                               fontSize: 14.sp,
//                             ),
//                           ),
//                           SizedBox(width: 5.w),
//                           SvgPicture.asset(IconsConstatns.location),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
