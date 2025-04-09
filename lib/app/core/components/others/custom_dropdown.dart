import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';

class CustomDropdown<T> extends StatelessWidget {
  final List<T> items;
  final bool unClickable;
  final bool emptyValue; // New attribute
  final String hintText;
  final String Function(T) getName;
  final int Function(T) getId;
  final Function(T) onChanged;
  final String dropdownKey;
  final String? resetKey;

  final CustomDropdownController<T> controller;
  final GlobalKey buttonKey = GlobalKey();

  CustomDropdown({
    Key? key,
    required this.items,
    required this.unClickable,
    required this.hintText,
    required this.getName,
    required this.getId,
    required this.onChanged,
    required this.dropdownKey,
    this.resetKey,
    this.emptyValue = false, // Default is false
  })  : controller = Get.put(CustomDropdownController<T>(), tag: dropdownKey),
        super(key: key) {
    controller.dropdownItems = items;
    controller.unClickable.value = unClickable;
    controller.onChanged = onChanged;
    controller.getId = getId;
    controller.dropdownKey = dropdownKey;
    controller.emptyValue = emptyValue; // Assign emptyValue

    // Register globally
    CustomDropdownController.globalControllers[dropdownKey] = controller;

    // Clear value if emptyValue is true
    if (emptyValue) {
      controller.reset();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return GestureDetector(
        onTap: () {
          if (items.isEmpty) {
            SnackBarCustom(title: 'error', message: 'empty').show();
          } else if (controller.isDropdownOpen.value) {
            controller.closeDropdown();
          } else if (!controller.unClickable.value) {
            controller.openDropdown(buttonKey, context, getName, resetKey);
          } else {
            print("wait for the data");
          }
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
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: FontsFamilyAssetsConstants.extraBold,
                ),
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

class CustomDropdownController<T> extends GetxController {
  var selectedValue = ''.obs;
  var selectedId = 0.obs;
  var isDropdownOpen = false.obs;
  var unClickable = false.obs;
  var emptyValue = false;

  static Map<String, CustomDropdownController> globalControllers = {};

  OverlayEntry? overlayEntry;
  List<T> dropdownItems = [];
  Function(T)? onChanged;
  int Function(T)? getId;
  String dropdownKey = '';

  void selectValue(T item, String Function(T) getName, String? resetKey) {
    if (overlayEntry != null) {
      overlayEntry?.remove();
      overlayEntry = null;
    }

    selectedValue.value = getName(item);
    selectedId.value = getId!(item);

    if (onChanged != null) {
      onChanged!(item);
    }

    closeDropdown();

    // Reset the dropdown specified by `resetKey`
    if (resetKey != null && globalControllers.containsKey(resetKey)) {
      globalControllers[resetKey]?.reset();
    }
  }

  void openDropdown(GlobalKey buttonKey, BuildContext context,
      String Function(T) getName, String? resetKey) {
    if (isDropdownOpen.value) return;

    closeDropdown();

    isDropdownOpen.value = true;
    final overlay = Overlay.of(context)!;
    final renderBox = buttonKey.currentContext!.findRenderObject() as RenderBox;
    final position = renderBox.localToGlobal(Offset.zero);

    overlayEntry = OverlayEntry(
      builder: (_) {
        return Stack(
          children: [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: closeDropdown,
              child: Container(color: Colors.transparent),
            ),
            Positioned(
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
                        height: dropdownItems.length < 5
                            ? 55.h * dropdownItems.length
                            : 250.h,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: const [
                            BoxShadow(
                                color: Colors.black26,
                                blurRadius: 4,
                                spreadRadius: 1),
                          ],
                        ),
                        child: Scrollbar(
                          thumbVisibility: true,
                          child: ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            itemCount: dropdownItems.length,
                            itemBuilder: (context, index) {
                              final item = dropdownItems[index];
                              return Obx(() {
                                return GestureDetector(
                                  onTap: () => selectValue(item, getName,
                                      resetKey), // Pass resetKey here
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color:
                                            selectedValue.value == getName(item)
                                                ? Colors.orange.withOpacity(0.9)
                                                : Colors.transparent,
                                      ),
                                      color:
                                          selectedValue.value == getName(item)
                                              ? Colors.orange.withOpacity(0.2)
                                              : Colors.transparent,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 10, horizontal: 16),
                                    child: Center(
                                      child: Text(
                                        getName(item),
                                        style: TextStyle(
                                          fontFamily:
                                              FontsFamilyAssetsConstants.bold,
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
                    ),
                  );
                }),
              ),
            ),
          ],
        );
      },
    );

    overlay.insert(overlayEntry!);
  }

  void reset() {
    selectedValue.value = '';
    selectedId.value = 0;
  }

  void closeDropdown() {
    if (isDropdownOpen.value) {
      isDropdownOpen.value = false;
      overlayEntry?.remove();
      overlayEntry = null;
    }
  }

  @override
  void onClose() {
    closeDropdown();
    super.onClose();
  }
}
