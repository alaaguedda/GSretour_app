import 'package:get/get.dart';
import 'package:raynaa_app/app/controllers/bookmark_controller.dart';
import 'package:raynaa_app/app/controllers/order_controller.dart';
import 'package:raynaa_app/app/core/services/location_tracker_service.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/notification/controllers/notifications_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/controllers/shipment_road_controller.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/truck_controller.dart';
import 'package:raynaa_app/app/controllers/user_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    // Use lazyPut for all controllers
    Get.put<UserController>(UserController()); // Immediate initialization
    Get.put<TruckController>(TruckController()); // Immediate initialization
    Get.put<OrderController>(OrderController());
    Get.put<BookmarkController>(BookmarkController());
    Get.put<TripController>(TripController());
    Get.put<LocationTracker>(LocationTracker());
    Get.put<NotificationsController>(NotificationsController());
    Get.put<RenterShipmentController>(RenterShipmentController());
    Get.put<shipmentRoadController>(shipmentRoadController());
    // Get.lazyPut<RenterShipmentController>(() => RenterShipmentController());
  }
}