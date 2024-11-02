
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';

class EmptyComponent extends StatelessWidget {
  const EmptyComponent({Key? key, this.title}) : super(key: key);

  final String? title;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 10.h),
          
          SizedBox(height: 15.h),
          Center(
            child: Text(
              title ?? 'empty message',
              
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 50.h),
        ],
      ),
    );
  }
}
