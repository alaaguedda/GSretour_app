import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/items/bill_component.dart';
import 'package:raynaa_app/app/core/components/items/bill_detail_component.dart';
import 'package:raynaa_app/app/core/components/items/transaction_component.dart';
import 'package:raynaa_app/app/core/components/others/my_wallet_component.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class BillDetailsView extends StatelessWidget {
  const BillDetailsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'فاتورة شهر نوقمبر',
          style: TextStyle(fontSize: 25.sp,fontFamily: FontsFamilyAssetsConstants.extraBold),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          BillDetailComponent(),
          BillDetailComponent(),
        ],
      ),
    );
  }
}
