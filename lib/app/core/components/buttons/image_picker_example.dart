import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'dart:io';

import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class ImagePickerExample extends StatefulWidget {
  final Function(List<File>)? onImagesPicked; // Callback to send images back

  ImagePickerExample({Key? key, this.onImagesPicked}) : super(key: key);

  @override
  _ImagePickerExampleState createState() => _ImagePickerExampleState();
}

class _ImagePickerExampleState extends State<ImagePickerExample> {
  final ImagePicker _picker = ImagePicker();
  List<File> _selectedImages = [];

  Future<void> _pickImage() async {
    if (_selectedImages.length >= 4) {
      return; // Do nothing if there are already 4 images
    }
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImages.add(File(pickedFile.path));
      });
      widget.onImagesPicked?.call(_selectedImages); // Notify the parent
    }
  }

  void _removeImage(int index) {
    setState(() {
      _selectedImages.removeAt(index);
    });
    widget.onImagesPicked?.call(_selectedImages); // Notify the parent
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _selectedImages.length >= 1 ? 220.h : 150.h,
      child: Column(
        children: [
          GestureDetector(
            onTap: _pickImage,
            child: Container(
              decoration: BoxDecoration(color: Colors.white),
              height: 120.h,
              width: 345.w,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 20.h,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0).r,
                    child: Center(
                      child: ColorFiltered(
                        colorFilter: ColorFilter.mode(
                          _selectedImages.length >= 4
                              ? Colors.grey
                              : MainColors.primaryColor,
                          BlendMode.srcIn,
                        ),
                        child: SvgPicture.asset(
                          IconsConstatns.addFilled,
                        ),
                      ),
                    ),
                  ),
                  _selectedImages.length >= 4
                      ? placeHolderText(
                          text: StringAssetsConstants.cantAddFour,
                          fontSize: 15.sp,
                          fontFamily: FontsFamilyAssetsConstants.light)
                      : SizedBox(
                          height: 18.h,
                        )
                ],
              ),
            ),
          ),
          SizedBox(height: 20.h),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: _selectedImages.asMap().entries.map((entry) {
                int index = entry.key;
                File imageFile = entry.value;
                return Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.only(right: 10.w),
                      width: 80.w,
                      height: 80.h,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: FileImage(imageFile),
                          fit: BoxFit.cover,
                        ),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    Positioned(
                      top: 5.h,
                      left: 5.w,
                      child: GestureDetector(
                        onTap: () => _removeImage(index),
                        child: SvgPicture.asset(
                          IconsConstatns.removeFilled,
                          height: 20.h,
                        ),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
