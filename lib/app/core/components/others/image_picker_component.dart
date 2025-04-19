import 'dart:io';
import 'dart:ui';
import 'package:image/image.dart' as img;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/others/photo_or_camera_sheet.dart';

class ImagePickerComponent extends StatelessWidget {
  final String initialSvg;
  final String componentKey;
  final void Function(File?) onImagePicked; // Callback function

  ImagePickerComponent({
    Key? key,
    required this.initialSvg,
    required this.componentKey,
    required this.onImagePicked, // Required parameter
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ImagePickerController controller =
        Get.put(ImagePickerController(onImagePicked), tag: componentKey);

    return Obx(() {
      return GestureDetector(
        onTap: controller.pickImage,
        child: CustomPaint(
          painter: DashedBorderPainter(
            color: controller.borderColor.value,
            strokeWidth: 1.8.r,
            gap: 7.0,
          ),
          child: Container(
            height: 180.h,
            width: 390.w,
            child: Center(
              child: Container(
                height: 150.h,
                width: 150.w,
                child: Stack(
                  children: [
                    // Show SVG or Image
                    Center(
                      child: controller.selectedImage.value == null
                          ? SvgPicture.asset(
                              initialSvg,
                              height: 110.h,
                              width: 110.w,
                            )
                          : Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              height: 150.h,
                              width: 150.w,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20.r),
                                child: Image.file(
                                  controller.selectedImage.value!,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                    ),

                    // Trash icon to delete the image
                    if (controller.selectedImage.value != null)
                      Positioned(
                        top: 8.h,
                        right: 8.w,
                        child: GestureDetector(
                          onTap: controller.removeImage,
                          child: Container(
                            padding: EdgeInsets.all(4.sp),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.red.withOpacity(0.7),
                            ),
                            child: Icon(
                              Icons.delete,
                              size: 20.sp,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}

class ImagePickerController extends GetxController {
  final Rx<File?> selectedImage = Rx<File?>(null);
  final borderColor = Colors.grey.obs;
  final ImagePicker _picker = ImagePicker();
  final void Function(File?) onImagePicked; // Store callback

  ImagePickerController(this.onImagePicked); // Constructor

  Future<void> pickImage() async {
  showModalBottomSheet(
    context: Get.context!,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(25.r)),
    ),
    builder: (_) {
      return PickImageSourceSheet(
        onPickFromGallery: () async {
          Get.back();
          final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
          _handlePickedFile(pickedFile);
        },
        onTakePhoto: () async {
          Get.back();
          final pickedFile = await _picker.pickImage(source: ImageSource.camera);
          _handlePickedFile(pickedFile);
        },
      );
    },
  );
}

Future<void> _handlePickedFile(XFile? pickedFile) async {
  if (pickedFile != null) {
    File originalFile = File(pickedFile.path);
    File compressedFile = await _compressImage(originalFile);
    selectedImage.value = compressedFile;
    borderColor.value = Colors.orange;
    onImagePicked(compressedFile);
  }
}


// Function to compress and resize the image
Future<File> _compressImage(File file) async {
  final bytes = await file.readAsBytes();
  img.Image? image = img.decodeImage(bytes);

  if (image == null) return file; // Return original if decoding fails

  // Resize the image to max 800px width (adjust as needed)
  img.Image resized = img.copyResize(image, width: 800);

  // Encode to JPEG with 70% quality
  final compressedBytes = img.encodeJpg(resized, quality: 70);

  // Save the compressed image
  File compressedFile = File(file.path)..writeAsBytesSync(compressedBytes);

  return compressedFile;
}

  void removeImage() {
    selectedImage.value = null;
    borderColor.value = Colors.grey;

    onImagePicked(null); // Notify that the image is removed
  }
}


// Custom painter for dashed border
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

