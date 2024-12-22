import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ImagePickerComponent extends StatelessWidget {
  final String initialSvg;
  final String componentKey; // Add a key to uniquely identify each component

  ImagePickerComponent({Key? key, required this.initialSvg, required this.componentKey}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Use Get.put() with a unique key for each instance
    final ImagePickerController controller = Get.put(ImagePickerController(), tag: componentKey);

    return Obx(() {
      return GestureDetector(
        onTap: controller.pickImage,
        child: Container(
          height: 180.h,
          width: 390.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30.r),
            border: Border(
              top: _createDashedBorder(controller.borderColor.value),
              bottom: _createDashedBorder(controller.borderColor.value),
              left: _createDashedBorder(controller.borderColor.value),
              right: _createDashedBorder(controller.borderColor.value),
            ),
          ),
          child: Center(
            child: Container(
              height: 150.h,
              width: 150.w,
              child: Stack(
                children: [
                  // Show SVG or Image
                  Center(
                    child: controller.selectedImage.value == null
                        ? SvgPicture.asset(initialSvg, height: 80.h, width: 80.w)
                        : Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                  20.r), // Add border radius to the image
                            ),
                            height: 150.h,
                            width: 150.w,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(
                                  20.r), // Apply rounded corners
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
                      top: 8.h, // Position relative to the image
                      right: 8.w, // Position relative to the image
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
      );
    });
  }

  BorderSide _createDashedBorder(Color color) {
    return BorderSide(
      color: color,
      style: BorderStyle.solid,
      width: 1.r,
    );
  }
}

class ImagePickerController extends GetxController {
  final Rx<File?> selectedImage = Rx<File?>(null);
  final borderColor = Colors.grey.obs;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      selectedImage.value = File(pickedFile.path);
      borderColor.value =
          Colors.orange; // Change border color when an image is selected
    }
  }

  void removeImage() {
    selectedImage.value = null;
    borderColor.value = Colors.grey; // Reset border color
  }
}
