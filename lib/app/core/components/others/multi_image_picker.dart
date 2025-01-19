import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class MultiImagePickerComponent extends StatelessWidget {
  final String initialSvg;
  final String componentKey; // Add a key to uniquely identify each component

  MultiImagePickerComponent({
    Key? key,
    required this.initialSvg,
    required this.componentKey,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Use Get.put() with a unique tag for each instance
    final MultiImagePickerController controller =
        Get.put(MultiImagePickerController(), tag: componentKey);

    return Obx(() {
      return GestureDetector(
        onTap: controller.pickImage,
        child: CustomPaint(
          painter: DashedBorderPainter(
              color: controller.borderColor.value,
              strokeWidth: 1.8.r,
              gap: 7.0),
          child: Container(
            height: 180.h,
            width: 390.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30.r),
            ),
            child: Center(
              child: controller.selectedImages.isEmpty
                  ? SvgPicture.asset(initialSvg, height: 80.h, width: 80.w)
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(3, (index) {
                        return Stack(
                          children: [
                            Container(
                              height: 100.h,
                              width: 100.w,
                              margin: EdgeInsets.symmetric(horizontal: 8.w),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15.r),
                                color: Colors.grey[200],
                              ),
                              child: controller.selectedImages.length > index
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(15.r),
                                      child: Image.file(
                                        controller.selectedImages[index],
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  : Icon(Icons.add,
                                      size: 40.sp, color: Colors.grey),
                            ),
                            if (controller.selectedImages.length > index)
                              Positioned(
                                top: 5.h,
                                right: 5.w,
                                child: GestureDetector(
                                  onTap: () => controller.removeImage(index),
                                  child: Container(
                                    padding: EdgeInsets.all(4.sp),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.red.withOpacity(0.7),
                                    ),
                                    child: Icon(
                                      Icons.delete,
                                      size: 18.sp,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        );
                      }),
                    ),
            ),
          ),
        ),
      );
    });
  }
}

class DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double gap;

  DashedBorderPainter({
    required this.color,
    required this.strokeWidth,
    required this.gap,
  });

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    Path path = Path();
    path.addRRect(RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(30),
    ));

    Path dashPath = Path();
    double distance = 0.0;
    for (PathMetric pathMetric in path.computeMetrics()) {
      while (distance < pathMetric.length) {
        dashPath.addPath(
          pathMetric.extractPath(distance, distance + 7.w),
          Offset.zero,
        );
        distance += 5 + gap;
      }
    }

    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.gap != gap;
  }
}

class MultiImagePickerController extends GetxController {
  final RxList<File> selectedImages = <File>[].obs;
  final borderColor = Colors.grey.obs;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    if (selectedImages.length >= 3) return; // Limit to 3 images

    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      selectedImages.add(File(pickedFile.path));
      borderColor.value =
          Colors.orange; // Change border color when an image is added
    }
  }

  void removeImage(int index) {
    if (index < selectedImages.length) {
      selectedImages.removeAt(index);
      if (selectedImages.isEmpty) {
        borderColor.value =
            Colors.grey; // Reset border color if no images remain
      }
    }
  }
}
