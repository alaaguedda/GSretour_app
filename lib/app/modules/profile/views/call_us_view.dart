import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/url_launching_service.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/notification_compoenet.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/home_page_controller.dart';
import 'package:raynaa_app/app/modules/home_page/views/home_page_view.dart';
import 'package:raynaa_app/app/routes/app_pages.dart';

class CallUsView extends GetView<HomeController> {
  CallUsView({Key? key}) : super(key: key);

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
              SizedBox(height: 70.h),
              Container(
                height: 62.h,
                color: Colors
                    .transparent, // You can add a background color if needed
                child: Padding(
                  padding: const EdgeInsets.all(8.0).r,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // SizedBox(width: 68.w,),
                      Container(
                          width: 35.w,
                          child: IconButton(
                            onPressed: () {
                              Get.back();
                            },
                            icon: Icon(
                              Icons.arrow_back,
                              size: 40.h,
                            ),
                          )),
                      Container(
                        width: 100.w,
                        child: Text(
                          'call us',
                          style: TextStyle(
                            fontSize: 30.sp,
                            fontFamily: FontsFamilyAssetsConstants.extraBold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Container(
                        width: 35.w,
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(18.0).r,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    ImagesConstants.raynaaWriting,
                                    height: 50.h,
                                  )
                                ],
                              ),
                            ),
                            placeHolderText(
                                text:
                                    'حن هنا لخدمتك دائمًا! إذا كنت بحاجة إلى أي مساعدة  أو خدماتنا، لا تتردد في التواصل معنا في أي وقت. نحن نقدر وقتك واهتمامك، ونسعى جاهدين لتقديم أفضل دعم ممكن لضمان تلبية جميع احتياجاتك. نحن نفهم أن الحصول على تجربة سلسة ومريحة هو أمر بالغ الأهمية، ولهذا نحرص على تقديم دعم سريع وفعال. فريق خدمة العملاء لدينا مدرب بشكل احترافي للرد على جميع استفساراتك في أسرع وقت ممكن، سواء كان لديك سؤال حول منتج معين، أو كنت بحاجة إلى المساعدة في عملية الشراء، أو لديك ملاحظات ترغب في مشاركتها معنا. نحن نقدم لك عدة طرق للتواصل معنا لضمان راحتك، بغض النظر عن الطريقة التي تفضلها. يمكنك الاتصال بنا مباشرة عبر الهاتف، أو إرسال بريد إلكتروني، أو حتى التواصل معنا من خلال منصات التواصل الاجتماعي. نحن هنا للاستماع إليك وتقديم الدعم اللازم على الفور. فريقنا متاح يوميًا من الساعة 9 صباحًا حتى 9 مساءً  رضاك هو أولويتنا القصوى، ',
                                fontSize: 23.sp,
                                fontFamily: FontsFamilyAssetsConstants.bold),
                            SizedBox(
                              height: 50.h,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(10.0).r,
                                  child: Container(
                                    height: 60.h,
                                    width: 180.w,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20).r,
                                      gradient: LinearGradient(
                                        colors: [
                                          Color.fromARGB(255, 15, 57,
                                              104), // Dark Blue (left)
                                          Color.fromARGB(255, 90, 130,
                                              208), // Facebook Blue (right)
                                        ],
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Color.fromARGB(82, 79, 83, 88)
                                              .withOpacity(
                                                  0.3), // Shadow color with opacity
                                          spreadRadius:
                                              1, // How far the shadow spreads
                                          blurRadius:
                                              15, // How blurry the shadow is
                                          offset: Offset(4,
                                              7), // Horizontal and vertical shadow offset
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        placeHolderText(
                                            color: MainColors.whiteColor,
                                            text: 'فايسبوك',
                                            fontSize: 27.sp,
                                            fontFamily:
                                                FontsFamilyAssetsConstants
                                                    .extraBold),
                                        SizedBox(
                                          width: 10.w,
                                        ),
                                        Image.asset(
                                          height: 33.h,
                                          IconsConstatns.Facebook,
                                          color: MainColors.whiteColor,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(10.0).r,
                                  child: GestureDetector(
                                    onTap: () {
                                       // Test number for US
                                    },
                                    child: Container(
                                      height: 60.h,
                                      width: 180.w,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(20).r,
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(
                                                0xFF064E3B), // Dark Green (left)
                                            Color(
                                                0xFF25D366), // WhatsApp Green (right)
                                          ],
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Color.fromARGB(
                                                    82, 81, 88, 79)
                                                .withOpacity(
                                                    0.3), // Shadow color with opacity
                                            spreadRadius:
                                                1, // How far the shadow spreads
                                            blurRadius:
                                                15, // How blurry the shadow is
                                            offset: Offset(4,
                                                7), // Horizontal and vertical shadow offset
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          placeHolderText(
                                              color: MainColors.whiteColor,
                                              text: 'واتساب',
                                              fontSize: 27.sp,
                                              fontFamily:
                                                  FontsFamilyAssetsConstants
                                                      .extraBold),
                                          SizedBox(
                                            width: 10.w,
                                          ),
                                          Image.asset(
                                            height: 33.h,
                                            IconsConstatns.whatsappLogo,
                                            color: MainColors.whiteColor,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                        SizedBox(
                          height: 100.h,
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
