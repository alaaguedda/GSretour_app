import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/payment_method_component.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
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
              text: 'baridy mob',
              svgPath: IconsConstatns.MyTrip,
              controller: controller,
            ),
            const SizedBox(height: 16),
            PaymentMethodComponent(
              index: 1,
              text: "البطاقة الذهبية",
              svgPath: IconsConstatns.MyTrip,
              controller: controller,
            ),
            const SizedBox(height: 16),
            PaymentMethodComponent(
              index: 2,
              text: "Apple Pay",
              svgPath: IconsConstatns.MyTrip,
              controller: controller,
            ),
          ],
        ),
      ),
    );
  }
}
