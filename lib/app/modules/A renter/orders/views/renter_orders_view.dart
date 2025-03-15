// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:raynaa_app/app/core/components/items/shipment_pending_order_component.dart';
// import 'package:raynaa_app/app/core/components/items/my_trip_compoenet.dart';
// import 'package:raynaa_app/app/core/components/items/renter_order_component.dart';
// import 'package:raynaa_app/app/core/components/items/transportation_type_compoenet.dart';
// import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
// import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
// import 'package:raynaa_app/app/core/components/others/raynaa_wait_animation.dart';
// import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
// import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
// import 'package:raynaa_app/app/core/constants/images_constants.dart';
// import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
// import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
// import 'package:raynaa_app/app/core/styles/colors.dart';
// import 'package:raynaa_app/app/models/pagination_model.dart';

// import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/home_page_controller.dart';
// import 'package:raynaa_app/app/modules/A%20driver/orders/views/order_details_view.dart';

// class RenterOrdersView extends GetView<HomeController> {
//   RenterOrdersView({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: MainColors.whiteColor,
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//           centerTitle: true,
//           backgroundColor: MainColors.whiteColor,
//           title: placeHolderText(
//               text: StringAssetsConstants.Myshipments,
//               fontSize: 30.sp,
//               fontFamily: FontsFamilyAssetsConstants.extraBold)),
//       body: Padding(
//         padding: EdgeInsets.all(0.0.r),
//         child: SingleChildScrollView(
//           child: Align(
//             // Center the content horizontally
//             alignment: Alignment.center,
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center, // Center vertically
//               mainAxisSize: MainAxisSize.min, // Fit the size of children
//               children: List.generate(6, (index) {
//                 return Column(
//                   children: [
//                     AnimationAllDirection(
//                         direction: Get.locale?.languageCode == 'ar'
//                             ? Direction.right
//                             : Direction.left,
//                         delay: index * 30 + 300,
//                         child: GestureDetector(
//                             onTap: () {
                              
//                             },
//                             child: RentershipmentPendingOrderComponent())),
//                     SizedBox(height: 16.h), // Add spacing between components
//                   ],
//                 );
//               }),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
