import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/components/others/success_sheet.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/models/order_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_view_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';
import 'package:raynaa_app/app/providers/A%20driver/order_provider.dart';
import 'package:raynaa_app/app/providers/A%20driver/trip_provider.dart';
import 'package:raynaa_app/app/modules/A%20driver/main_page.dart';
import 'package:flutter/services.dart';

class OrderController extends GetxController {
  final TripController tripController = Get.find<TripController>();
  final RenterShipmentController shipmentController =
      Get.find<RenterShipmentController>();
  var tripId = RxnInt();
  var shipmentId = RxnInt();
  var selectedTripId = RxnInt(); // Track the selected trip ID
  var selectedShipmentId = RxnInt(); // Track the selected trip ID
  var selectedOrderId = RxnInt(); // Track the selected trip ID

  @override
  void onInit() {
    super.onInit();
    tripAcceptedOrderScroll();
    tripPendingIncomingOrderScroll();
    tripPendingOutgoingOrderScroll();
    shipmentPendingIncomingOrderScroll();
  }

  /////////////////// My trip Fetch ///////////////////////////
  ///

  var currentPageTripPendingIncomingOrder = 1;
  RxBool onLoadingTripPendingIncomingOrder = false.obs;
  ScrollController tripPendingIncomingOrderScrollController =
      ScrollController();

  void tripPendingIncomingOrderScroll() {
    tripPendingIncomingOrderScrollController.addListener(() {
      double maxScroll =
          tripPendingIncomingOrderScrollController.position.maxScrollExtent;
      if (tripPendingIncomingOrderScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingTripPendingIncomingOrder()) {
          if (currentPageTripPendingIncomingOrder <
              (fetchedTripPendingIncomingOrderList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageTripPendingIncomingOrder');
            print(
                'this is meta lastPage: ${fetchedTripPendingIncomingOrderList()?.meta?.lastPage}');
            currentPageTripPendingIncomingOrder++;
            fetchTripPendingIncomingOrder(tripId.value!);
          }
        }
      }
    });
  }

  Rx<PaginationModel<OrderModel>?> fetchedTripPendingIncomingOrderList =
      PaginationModel<OrderModel>().obs;

  Future<void> fetchTripPendingIncomingOrder(int tripId) async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading trips :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await OrderProvider()
        .fetchTripPendingIncomingOrderList(
      tripId: tripId,
      page: currentPageTripPendingIncomingOrder,
      onLoading: () => onLoadingTripPendingIncomingOrder(true),
      onFinal: () => onLoadingTripPendingIncomingOrder(false),
    )
        .then((shipment) {
      if (shipment != null) {
        if (currentPageTripPendingIncomingOrder == 1) {
          fetchedTripPendingIncomingOrderList(shipment);
          print('api Trips are fetched');
        } else {
          fetchedTripPendingIncomingOrderList()
              ?.data
              ?.addAll(shipment.data ?? []);
          fetchedTripPendingIncomingOrderList.refresh();
        }
      } else {
        print('api no trips found');
      }
    });
  }

////////////////////// FETCH PENDING OUTGOING ORDERS /////////////////////
  ///
  var currentPageTripPendingOutgoingOrder = 1;
  RxBool onLoadingTripPendingOutgoingOrder = false.obs;
  ScrollController tripPendingOutgoingOrderScrollController =
      ScrollController();

  void tripPendingOutgoingOrderScroll() {
    tripPendingOutgoingOrderScrollController.addListener(() {
      double maxScroll =
          tripPendingOutgoingOrderScrollController.position.maxScrollExtent;
      if (tripPendingOutgoingOrderScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingTripPendingOutgoingOrder()) {
          if (currentPageTripPendingOutgoingOrder <
              (fetchedTripPendingOutgoingOrderList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageTripPendingOutgoingOrder');
            print(
                'this is meta lastPage: ${fetchedTripPendingOutgoingOrderList()?.meta?.lastPage}');
            currentPageTripPendingOutgoingOrder++;
            fetchTripPendingOutgoingOrder(tripId.value!);
          }
        }
      }
    });
  }

  Rx<PaginationModel<OrderModel>?> fetchedTripPendingOutgoingOrderList =
      PaginationModel<OrderModel>().obs;

  Future<void> fetchTripPendingOutgoingOrder(int tripId) async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading trips :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await OrderProvider()
        .fetchTripPendingOutgoingOrderList(
      tripId: tripId,
      page: currentPageTripPendingOutgoingOrder,
      onLoading: () => onLoadingTripPendingOutgoingOrder(true),
      onFinal: () => onLoadingTripPendingOutgoingOrder(false),
    )
        .then((shipment) {
      if (shipment != null) {
        if (currentPageTripPendingOutgoingOrder == 1) {
          fetchedTripPendingOutgoingOrderList(shipment);
          print('api Trips are fetched');
        } else {
          fetchedTripPendingOutgoingOrderList()
              ?.data
              ?.addAll(shipment.data ?? []);
          fetchedTripPendingOutgoingOrderList.refresh();
        }
      } else {
        print('api no trips found');
      }
    });
  }

  ////////////////// FETCH ACCEPTED ORDER //////////////////////////

  var currentPageTripAcceptedOrder = 1;
  RxBool onLoadingTripAcceptedOrder = false.obs;
  ScrollController tripAcceptedOrderScrollController = ScrollController();

  void tripAcceptedOrderScroll() {
    tripAcceptedOrderScrollController.addListener(() {
      double maxScroll =
          tripAcceptedOrderScrollController.position.maxScrollExtent;
      if (tripAcceptedOrderScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingTripAcceptedOrder()) {
          if (currentPageTripAcceptedOrder <
              (fetchedTripAcceptedOrderList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageTripAcceptedOrder');
            print(
                'this is meta lastPage: ${fetchedTripAcceptedOrderList()?.meta?.lastPage}');
            currentPageTripAcceptedOrder++;
            fetchTripAcceptedOrder(tripId.value!);
          }
        }
      }
    });
  }

  Rx<PaginationModel<ShipmentModel>?> fetchedTripAcceptedOrderList =
      PaginationModel<ShipmentModel>().obs;

  Future<void> fetchTripAcceptedOrder(int tripId) async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading accepted trips :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await OrderProvider()
        .fetchTripAcceptedOrderList(
      tripId: tripId,
      page: currentPageTripAcceptedOrder,
      onLoading: () => onLoadingTripAcceptedOrder(true),
      onFinal: () => onLoadingTripAcceptedOrder(false),
    )
        .then((shipment) {
      if (shipment != null) {
        if (currentPageTripAcceptedOrder == 1) {
          fetchedTripAcceptedOrderList(shipment);
          print('api Accepted Trips are fetched');
        } else {
          fetchedTripAcceptedOrderList()?.data?.addAll(shipment.data ?? []);
          fetchedTripAcceptedOrderList.refresh();
        }
      } else {
        print('api no accepted trips found');
      }
    });
  }

////////////////////// Order Submit //////////////////////////

  RxBool onLoadingSubmitOrder = false.obs;

  Future<void> submitOrder(BuildContext context) async {
    onLoadingSubmitOrder(true);

    OrderProvider()
        .submitOrder(
      shipmentId: shipmentId.value,
      tripId: tripId.value,
      onLoading: () => onLoadingSubmitOrder(true),
      onFinal: () => onLoadingSubmitOrder(false),
    )
        .then((value) async {
      if (value) {
        print('order Created Successfully');
        // var role = await LocalStorageService.loadData(
        //     key: StorageKeysConstants.userRole, type: DataTypes.string);
        SuccessSheet.show(context);

        Future.delayed(Duration(milliseconds: 1500), () async {
          await tripController.fetchMyTrips();
          await shipmentController.fetchShipments();
          await shipmentController.fetchMyShipmentNoTrips();
          await tripController.fetchtrips();
        });
      } else {
        SnackBarCustom(
            title: StringAssetsConstants.error,
            message: StringAssetsConstants.notAvailable);
      }
    });
  }

//////////////////// DELETE ORDER //////////////////////////

  RxBool onLoadingDeleteOrder = false.obs;

  Future<bool> deleteOrder(BuildContext context, int orderId) async {
    onLoadingDeleteOrder(true);

    bool result = await OrderProvider().deleteOrder(
      orderId: orderId,
      onLoading: () => onLoadingDeleteOrder(true),
      onFinal: () => onLoadingDeleteOrder(false),
    );

    onLoadingSubmitOrder(false);

    if (result) {
      print('Order deleted Successfully');
      SuccessSheet.show(context);
      
      return true;
    } else {
      // Optional: show error sheet here
      return false;
    }
  }

  ////////////////////// UPDATE ORDER //////////////////////////

  RxBool onLoadingUpdateOrder = false.obs;

  Future<void> updateOrder(
      BuildContext context, int orderId, String status) async {
    onLoadingUpdateOrder(true);

    OrderProvider()
        .UpdateOrder(
      orderId: orderId,
      status: status,
      onLoading: () => onLoadingUpdateOrder(true),
      onFinal: () => onLoadingUpdateOrder(false),
    )
        .then((value) {
      if (value) {
        print('Order Updated Successfully');
        Get.back();

        SuccessSheet.show(context);
        Future.delayed(const Duration(milliseconds: 1500), () {
          tripController
              .fetchedMyTripList(PaginationModel<TripModel>(data: []));
          tripController.currentPageMyTrip = 1;
          tripController.fetchMyTrips();
        });
      }
    });
  }

  /////////////////// SHIPMENT ORDER LOGIC /////////////////////////////////

  var currentPageShipmentPendingIncomingOrder = 1;
  RxBool onLoadingShipmentPendingIncomingOrder = false.obs;
  ScrollController shipmentPendingIncomingOrderScrollController =
      ScrollController();

  void shipmentPendingIncomingOrderScroll() {
    shipmentPendingIncomingOrderScrollController.addListener(() {
      double maxScroll =
          shipmentPendingIncomingOrderScrollController.position.maxScrollExtent;
      if (shipmentPendingIncomingOrderScrollController.offset >
          maxScroll * 0.99) {
        if (!onLoadingShipmentPendingIncomingOrder()) {
          if (currentPageShipmentPendingIncomingOrder <
              (fetchedShipmentPendingIncomingOrderList()?.meta?.lastPage ??
                  0)) {
            print(
                'this is current page: $currentPageShipmentPendingIncomingOrder');
            print(
                'this is meta lastPage: ${fetchedShipmentPendingIncomingOrderList()?.meta?.lastPage}');
            currentPageShipmentPendingIncomingOrder++;
            fetchShipmentPendingIncomingOrder(shipmentId.value!);
          }
        }
      }
    });
  }

  Rx<PaginationModel<OrderModel>?> fetchedShipmentPendingIncomingOrderList =
      PaginationModel<OrderModel>().obs;

  Future<void> fetchShipmentPendingIncomingOrder(int shipmentId) async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading shipments :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await OrderProvider()
        .fetchShipmentPendingIncomingOrderList(
      shipmentId: shipmentId,
      page: currentPageShipmentPendingIncomingOrder,
      onLoading: () => onLoadingShipmentPendingIncomingOrder(true),
      onFinal: () => onLoadingShipmentPendingIncomingOrder(false),
    )
        .then((shipment) {
      if (shipment != null) {
        if (currentPageShipmentPendingIncomingOrder == 1) {
          fetchedShipmentPendingIncomingOrderList(shipment);
          print('api Shipments are fetched');
        } else {
          fetchedShipmentPendingIncomingOrderList()
              ?.data
              ?.addAll(shipment.data ?? []);
          fetchedShipmentPendingIncomingOrderList.refresh();
        }
      } else {
        print('api no shipments found');
      }
    });
  }

  //////////////////////// SHIPMENT PENFING OUTGOING ORDERS /////////////////////
  var currentPageShipmentPendingOutgoingOrder = 1;
  RxBool onLoadingShipmentPendingOutgoingOrder = false.obs;
  ScrollController shipmentPendingOutgoingOrderScrollController =
      ScrollController();

  void shipmentPendingOutgoingOrderScroll() {
    shipmentPendingOutgoingOrderScrollController.addListener(() {
      double maxScroll =
          shipmentPendingOutgoingOrderScrollController.position.maxScrollExtent;
      if (shipmentPendingOutgoingOrderScrollController.offset >
          maxScroll * 0.99) {
        if (!onLoadingShipmentPendingOutgoingOrder()) {
          if (currentPageShipmentPendingOutgoingOrder <
              (fetchedShipmentPendingOutgoingOrderList()?.meta?.lastPage ??
                  0)) {
            print(
                'this is current page: $currentPageShipmentPendingOutgoingOrder');
            print(
                'this is meta lastPage: ${fetchedShipmentPendingOutgoingOrderList()?.meta?.lastPage}');
            currentPageShipmentPendingOutgoingOrder++;
            fetchShipmentPendingOutgoingOrder(shipmentId.value!);
          }
        }
      }
    });
  }

  Rx<PaginationModel<OrderModel>?> fetchedShipmentPendingOutgoingOrderList =
      PaginationModel<OrderModel>().obs;

  Future<void> fetchShipmentPendingOutgoingOrder(int shipmentId) async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading shipments :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await OrderProvider()
        .fetchShipmentPendingOutgoingOrderList(
      shipmentId: shipmentId,
      page: currentPageShipmentPendingOutgoingOrder,
      onLoading: () => onLoadingShipmentPendingOutgoingOrder(true),
      onFinal: () => onLoadingShipmentPendingOutgoingOrder(false),
    )
        .then((shipment) {
      if (shipment != null) {
        if (currentPageShipmentPendingOutgoingOrder == 1) {
          fetchedShipmentPendingOutgoingOrderList(shipment);
          print('api Shipments are fetched');
        } else {
          fetchedShipmentPendingOutgoingOrderList()
              ?.data
              ?.addAll(shipment.data ?? []);
          fetchedShipmentPendingOutgoingOrderList.refresh();
        }
      } else {
        print('api no shipments found');
      }
    });
  }
}
