import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/buttons/normal_button_component.dart';
import 'package:raynaa_app/app/core/components/items/order_state_component.dart';
import 'package:raynaa_app/app/core/components/others/Typing_text_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class OrderDetailsView extends StatelessWidget {
  const OrderDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      body: Column(
        children: [
          SizedBox(
            height: 50.h,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.arrow_back),
                placeHolderText(
                    text: 'تفاصيل الطلب ',
                    fontSize: 30.sp,
                    fontFamily: FontsFamilyAssetsConstants.extraBold),
                SizedBox(
                  width: 20.w,
                )
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: 0.h,
                  ),

                  SizedBox(
                    height: 20.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      placeHolderText(
                          text: 'معلومات مستاجر',
                          fontSize: 20.sp,
                          fontFamily: FontsFamilyAssetsConstants.bold),
                      Container(
                        width: 200.w,
                        child: Row(
                          children: [
                            placeHolderText(
                                text: 'قيد الانتظار',
                                fontSize: 20.sp,
                                fontFamily: FontsFamilyAssetsConstants.bold)
                          ],
                        ),
                      )
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0).r,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Container(
                          height: 80.h,
                          child: CircleAvatar(),
                        ),
                        Container(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  placeHolderText(
                                      text: 'username',
                                      fontSize: 20.sp,
                                      fontFamily:
                                          FontsFamilyAssetsConstants.bold)
                                ],
                              ),
                              Row(
                                children: [
                                  placeHolderText(
                                      text: 'renter',
                                      fontSize: 20.sp,
                                      fontFamily:
                                          FontsFamilyAssetsConstants.bold),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.star,
                                        color:
                                            Color.fromARGB(255, 255, 217, 82),
                                      ),
                                      Icon(
                                        Icons.star,
                                        color:
                                            Color.fromARGB(255, 255, 217, 82),
                                      ),
                                      Icon(
                                        Icons.star,
                                        color:
                                            Color.fromARGB(255, 255, 217, 82),
                                      ),
                                      Icon(
                                        Icons.star,
                                        color:
                                            Color.fromARGB(255, 255, 217, 82),
                                      ),
                                      Icon(
                                        Icons.star,
                                        color:
                                            Color.fromARGB(255, 255, 217, 82),
                                      ),
                                    ],
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                        Container(
                          width: 120.w,
                          child: NormalButton(
                            height: 50.h,
                            icon: Icons.call,
                            width: 200.w,
                            text: 'اتصال',
                            onPressed: () {},
                            color1: Color.fromARGB(210, 73, 106, 177),
                            color2: Color.fromARGB(255, 23, 68, 141),
                            shadowColor: Color.fromARGB(255, 16, 39, 87),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(
                    color: Colors.grey,
                    indent: 25.w,
                    endIndent: 25.w,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 30.w,
                      ),
                      placeHolderText(
                          text: 'خالة طلب',
                          fontSize: 20.sp,
                          fontFamily: FontsFamilyAssetsConstants.bold)
                    ],
                  ),
                  SizedBox(
                    height: 6.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(18.0).r,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AnimationAllDirection(
                          direction: Direction.right,
                          delay: 450,
                          child: OrderStateComponent(
                            text: 'مقبولة',
                            icon: Icons.check_circle,
                            circleColor: MainColors.primaryColor,
                          ),
                        ),
                        AnimationAllDirection(
                          direction: Direction.right,
                          delay: 400,
                          child: OrderStateComponent(
                            text: 'قيد التنفيذ',
                            icon: Icons.timelapse,
                            circleColor: Colors.orange,
                          ),
                        ),
                        AnimationAllDirection(
                          direction: Direction.right,
                          delay: 350,
                          child: OrderStateComponent(
                            text: 'ملغاة',
                            icon: Icons.cancel,
                            circleColor: Colors.red,
                          ),
                        ),
                        AnimationAllDirection(
                          direction: Direction.right,
                          delay: 300,
                          child: OrderStateComponent(
                            text: 'مكتملة',
                            icon: Icons.done_all,
                            circleColor: Colors.green,
                          ),
                        ),
                        NormalButton(
                          height: 50.h,
                          width: 140.w,
                          text: 'الغاء الرحلة',
                          onPressed: () {},
                          color1: Color.fromARGB(197, 244, 67, 54),
                          color2: const Color.fromARGB(255, 156, 38, 30),
                          shadowColor: const Color.fromARGB(255, 109, 23, 16),
                        ),
                      ],
                    ),
                  ),

                  Divider(
                    color: Colors.grey,
                    indent: 25.w,
                    endIndent: 25.w,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 30.w,
                      ),
                      placeHolderText(
                          text: 'المسار',
                          fontSize: 20.sp,
                          fontFamily: FontsFamilyAssetsConstants.extraBold)
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.all(18.0).r,
                    child: Container(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Start Location
                          Container(
                            padding: EdgeInsets.only(bottom: 0.0.h),
                            child: Row(
                              children: [
                                Container(
                                  width: 8.w,
                                  height: 8.w,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.black),
                                ),
                                SizedBox(width: 8.w),
                                Text('نيويورك سيتي',
                                    style: TextStyle(
                                        color: MainColors.blackColor,
                                        fontSize: 17.sp,
                                        fontFamily:
                                            FontsFamilyAssetsConstants.bold)),
                              ],
                            ),
                          ),
                          // Line
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 2.5.w),
                            child: Container(
                              width: 2.w,
                              height: 20.h,
                              color: Colors.black,
                            ),
                          ),
                          // End Location
                          Container(
                            padding: EdgeInsets.only(top: 0.0.h),
                            child: Row(
                              children: [
                                Container(
                                  width: 8.w,
                                  height: 8.w,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.black),
                                ),
                                SizedBox(width: 8.w),
                                Text('البياضة ، الوادي',
                                    style: TextStyle(
                                        color: MainColors.blackColor,
                                        fontSize: 17.sp,
                                        fontFamily:
                                            FontsFamilyAssetsConstants.bold)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: Colors.grey,
                    indent: 25.w,
                    endIndent: 25.w,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 30.w,
                      ),
                      placeHolderText(
                          text: 'المركبة المطلوبة',
                          fontSize: 20.sp,
                          fontFamily: FontsFamilyAssetsConstants.extraBold)
                    ],
                  ),
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(18.0).r,
                        child: Column(
                          children: [
                            placeHolderText(
                                text: 'المركبة ',
                                fontSize: 20.sp,
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold),
                            placeHolderText(
                                text: 'المركبة ',
                                fontSize: 20.sp,
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            placeHolderText(
                                text: 'المركبة ',
                                fontSize: 20.sp,
                                fontFamily: FontsFamilyAssetsConstants.bold),
                            placeHolderText(
                                text: 'المركبة ',
                                fontSize: 20.sp,
                                fontFamily: FontsFamilyAssetsConstants.bold),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Divider(
                    color: Colors.grey,
                    indent: 25.w,
                    endIndent: 25.w,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 30.w,
                      ),
                      placeHolderText(
                          text: 'تاريخ و وقت الرحلة ',
                          fontSize: 20.sp,
                          fontFamily: FontsFamilyAssetsConstants.extraBold),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.all(18.0).r,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Container(
                          child: Row(
                            children: [
                              placeHolderText(
                                  text: '  تاريخ الرحلة ',
                                  fontSize: 20.sp,
                                  fontFamily:
                                      FontsFamilyAssetsConstants.extraBold),
                             TypingText(
                                  text: ' 13/12/2024',
                                  style: TextStyle(
                                      fontFamily:
                                          FontsFamilyAssetsConstants.bold))
                            ],
                          ),
                        ),
                        Container(
                          child: Row(
                            children: [
                              placeHolderText(
                                  text: '  وقت الرحلة ',
                                  fontSize: 20.sp,
                                  fontFamily:
                                      FontsFamilyAssetsConstants.extraBold),
                              TypingText(
                                  text: ' ايام 3 ',
                                  style: TextStyle(
                                      fontFamily:
                                          FontsFamilyAssetsConstants.bold))
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(color: Colors.grey),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('المؤشر 4:',
                            style: TextStyle(
                                fontSize: 17.sp,
                                fontWeight: FontWeight.bold,
                                fontFamily: FontsFamilyAssetsConstants.bold)),
                        Text('25000دج',
                            style: TextStyle(
                                fontSize: 17.sp,
                                fontFamily: FontsFamilyAssetsConstants.bold)),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('المؤشر 4:',
                            style: TextStyle(
                                fontSize: 17.sp,
                                fontWeight: FontWeight.bold,
                                fontFamily: FontsFamilyAssetsConstants.bold)),
                        Text('2000دج',
                            style: TextStyle(
                                fontSize: 17.sp,
                                fontFamily: FontsFamilyAssetsConstants.bold)),
                      ],
                    ),
                  ),

                  // Fifth indicator row
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('المؤشر 5:',
                            style: TextStyle(
                                fontSize: 17.sp,
                                fontWeight: FontWeight.bold,
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold)),
                        Text('27000دج',
                            style: TextStyle(
                                color: MainColors.primaryColor,
                                fontSize: 19.sp,
                                fontFamily: FontsFamilyAssetsConstants.bold)),
                      ],
                    ),
                  ),
                  Divider(),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        placeHolderText(
                            text: ' تقييم اليائق ',
                            fontSize: 20.sp,
                            fontFamily: FontsFamilyAssetsConstants.bold),
                        Row(
                          children: [
                            Icon(Icons.star),
                            Icon(Icons.star),
                            Icon(Icons.star),
                            Icon(Icons.star),
                            Icon(Icons.star),
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 50.h,
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
