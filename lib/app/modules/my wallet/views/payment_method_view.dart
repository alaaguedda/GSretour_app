import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/payment_method_component.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class PaymentMethodsView extends StatelessWidget {
  final PaymentMethodController controller = Get.put(PaymentMethodController());

  PaymentMethodsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor
      ,
      appBar: AppBar(title: const Text('Choose Payment Method')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            PaymentMethodComponent(
              index: 0,
              text: StringAssetsConstants.baridymob,
              svgPath: IconsConstatns.baridymob,
              controller: controller,
            ),
            const SizedBox(height: 16),
            PaymentMethodComponent(
              index: 1,
              text: StringAssetsConstants.goldenCard,
              svgPath: IconsConstatns.goldenCard,
              controller: controller,
            ),
            const SizedBox(height: 16),
            PaymentMethodComponent(
              index: 2,
              text:StringAssetsConstants.postAlgeria,
              svgPath: IconsConstatns.postAlgeria,
              controller: controller,
            ),
          ],
        ),
      ),
    );
  }
}
