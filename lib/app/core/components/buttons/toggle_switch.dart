import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/location_tracker_service.dart';

class ToggleSwitch extends StatelessWidget {
  final toggleController = Get.put(ToggleController());

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            StringAssetsConstants.activateLocationTracking,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            width: 16.w,
          ),
          Obx(() {
            return GestureDetector(
              onTap: () {
                if (toggleController.isToggled.value) {
                  toggleController.onToggleOff();
                } else {
                  toggleController.onToggleOn();
                }
                toggleController.isToggled.toggle();
              },
              child: AnimatedContainer(
                duration: Duration(milliseconds: 300),
                width: 60,
                height: 30,
                padding: EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: toggleController.isToggled.value
                          ? Colors.orange
                          : Colors.white,
                      width: 2),
                ),
                child: Stack(
                  children: [
                    AnimatedAlign(
                      duration: Duration(milliseconds: 300),
                      alignment: toggleController.isToggled.value
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                      child: Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: toggleController.isToggled.value
                              ? Colors.orange
                              : Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: toggleController.isToggled.value
                            ? Icon(Icons.check, size: 16, color: Colors.white)
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class ToggleController extends GetxController {
  var isToggled = false.obs;
  final LocationTracker _locationTracker = Get.find<LocationTracker>();

  void onToggleOn() async {
    print("Switched ON");

    await _locationTracker.initializeUserRoleAndDriverId();
    _locationTracker.startTracking();
  }

  void onToggleOff() {
    print("Switched OFF");

    _locationTracker.stopTracking();
  }
}

