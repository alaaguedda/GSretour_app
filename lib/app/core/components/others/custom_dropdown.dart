import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';



class CustomDropdown extends StatelessWidget {
  final List<String> items;
  final String hintText;
  final CustomDropdownController controller =
      Get.put(CustomDropdownController());
  final GlobalKey buttonKey = GlobalKey();

  CustomDropdown({Key? key, required this.items, required this.hintText})
      : super(key: key) {
    controller.dropdownItems = items;
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return GestureDetector(
        onTap: () {
          controller.isDropdownOpen.value
              ? controller.closeDropdown()
              : controller.openDropdown(buttonKey, context);
        },
        child: Container(
          width: 380.w,
          key: buttonKey,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: BoxDecoration(
            border: Border.all(color: const Color.fromARGB(255, 188, 188, 188)),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                controller.selectedValue.value.isEmpty
                    ? hintText
                    : controller.selectedValue.value,
                style: TextStyle(color: Colors.black,fontFamily: FontsFamilyAssetsConstants.extraBold),
              ),
              AnimatedRotation(
                turns: controller.isDropdownOpen.value ? 0.5 : 0,
                duration: const Duration(milliseconds: 200),
                child: const Icon(Icons.arrow_drop_down),
              ),
            ],
          ),
        ),
      );
    });
  }
}

class CustomDropdownController extends GetxController {
  var selectedValue = ''.obs;
  var isDropdownOpen = false.obs;
  OverlayEntry? overlayEntry;

  void selectValue(String value) {
    selectedValue.value = value;
    closeDropdown();
  }

  void openDropdown(GlobalKey buttonKey, BuildContext context) {
    if (isDropdownOpen.value) return;

    isDropdownOpen.value = true;
    final overlay = Overlay.of(context)!;
    final renderBox = buttonKey.currentContext!.findRenderObject() as RenderBox;
    final position = renderBox.localToGlobal(Offset.zero);

    overlayEntry = OverlayEntry(
      builder: (_) {
        return Positioned(
          left: position.dx,
          top: position.dy + renderBox.size.height,
          width: renderBox.size.width,
          child: Material(
            color: Colors.transparent,
            child: Obx(() {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                transform: Matrix4.translationValues(
                    0, isDropdownOpen.value ? 0 : -10, 0),
                child: AnimatedOpacity(
                  opacity: isDropdownOpen.value ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 4,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: dropdownItems.length,
                      itemBuilder: (context, index) {
                        final item = dropdownItems[index];
                        return Obx(() {
                          return GestureDetector(
                            onTap: () {
                              selectValue(item);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: selectedValue.value == item
                                      ? Colors.orange.withOpacity(0.9)
                                      : Colors.transparent,
                                ),
                                color: selectedValue.value == item
                                    ? Colors.orange.withOpacity(0.2)
                                    : Colors.transparent,
                              ),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 16),
                              child: Center(
                                child: Text(
                                  item,
                                  style: TextStyle(
                                    fontFamily: FontsFamilyAssetsConstants.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          );
                        });
                      },
                    ),
                  ),
                ),
              );
            }),
          ),
        );
      },
    );

    overlay.insert(overlayEntry!);

    // Auto-remove overlay if back navigation occurs or page changes
    ever(isDropdownOpen, (bool open) {
      if (!open) {
        removeOverlay();
      }
    });

    // Listen for navigation changes to dismiss dropdown
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (ModalRoute.of(context)?.isCurrent != true) {
        closeDropdown();
      }
    });
  }

  void closeDropdown() {
    isDropdownOpen.value = false;
  }

  void removeOverlay() {
    overlayEntry?.remove();
    overlayEntry = null;
  }

  @override
  void onClose() {
    removeOverlay();
    super.onClose();
  }

  List<String> dropdownItems = [];
}
