import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/modules/A%20renter/add%20trip/views/renter_vehical_type_view.dart';
import 'package:raynaa_app/app/modules/add%20trip/views/vehical_type_view.dart';

class TransportationTypeComponent extends StatelessWidget {
  final String svgAsset;
  final double height;
  final double width;

  const TransportationTypeComponent({
    Key? key,
    required this.svgAsset,
    this.height = 180,
    this.width = 340,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius:
          BorderRadius.circular(30.r), // Ensure the border radius is applied
      child: GestureDetector(
        onTap: () {
          Get.to(RenterVehicalTypeView());
        },
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(30.r)),
          height: height,
          width: width,
          child: Image.asset(
            svgAsset,
            fit: BoxFit.cover, // Adjust fit for better appearance
          ),
        ),
      ),
    );
  }
}
