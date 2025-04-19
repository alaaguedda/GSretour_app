import 'dart:ffi';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:raynaa_app/app/core/components/others/add_shipment_success_sheet.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/models/order_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';

import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_view_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20renter/my%20shipment/views/renter_my_shipment_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/renter_main_page.dart';
import 'package:raynaa_app/app/providers/A%20driver/order_provider.dart';
import 'package:raynaa_app/app/providers/A%20renter/renter_shipment_provider.dart';
import 'package:raynaa_app/app/modules/A%20driver/main_page.dart';

class RenterShipmentController extends GetxController {
  GoogleMapViewController googleMapViewController =
      Get.find<GoogleMapViewController>();

  void updateShippingDate() {
    if (selectedDate.value != null) {
      DateTime fullDateTime = selectedDate.value!;
      shippingDate.value = DateFormat('yyyy-MM-dd').format(fullDateTime);
    } else {
      shippingDate.value = null; // Ensure it's null if any value is missing
    }
  }

  @override
  void onInit() {
    super.onInit();
    updateStartLocation();
    ShipmentScroll();
    myShipmentScroll();
    myShipmentNoTripScroll();
    TripShipmentsScroll();
    filteredShipmentScroll();

    updateShippingDate();
    ever(googleMapViewController.startSelectedLocation, (location) {
      if (location != null) {
        startingPointLatitude.value = location.latitude;
        startingPointLongitude.value = location.longitude;
      }
    });

    ever(googleMapViewController.endSelectedLocation, (location) {
      if (location != null) {
        arrivalPointLatitude.value = location.latitude;
        arrivalPointLongitude.value = location.longitude;
      }
    });

    ever(googleMapViewController.startWilayaCode, (code) {
      startingWilayaId.value = code;
    });

    ever(googleMapViewController.endWilayaCode, (code) {
      arrivalWilayaId.value = code;
    });

    ever(googleMapViewController.distance, (dist) {
      distance.value = dist;
    });
    ever(googleMapViewController.price, (prix) {
      price.value = prix;
    });
  }

  void updateStartLocation() {
    startingWilayaId.value =
        googleMapViewController.startWilayaCode.value; // Set the initial value
  }

////////////////// UPDATE SHIPMENT  ////////////////////
  RxBool onLoadingUpdateShipment = false.obs;

  Future<ShipmentUpdateResult> updateShipment(
      int shipmentId, String newStatus) async {
    onLoadingUpdateShipment.value = true;

    final result = await RenterShipmentProvider().driverUpdateShipment(
      shipmentId: shipmentId,
      newStatus: newStatus,
      onLoading: () => onLoadingUpdateShipment.value = true,
      onFinal: () => onLoadingUpdateShipment.value = false,
    );

    if (result == ShipmentUpdateResult.success) {
      currentPageShipment = 1;
      await Get.dialog(
        SubmitSuccessDialog(
          successText: StringAssetsConstants.shipmentUpdatedSuccessfully,
        ),
        barrierDismissible: false,
      );
      fetchShipmentDetail(shipmentId);
    }

    return result;
  }

  //////////////////// UPDATE SHIPMENT FROM SHEET /////////////////
  var shipmentToUpdateId = RxnInt();
  RxBool onLoadingUpdateShipmentFromSheet = false.obs;

  Future<ShipmentUpdateResult> updateShipmentFromSheet(
      int shipmentId, String newStatus) async {
    onLoadingUpdateShipmentFromSheet.value = true;

    final result = await RenterShipmentProvider().driverUpdateShipment(
      shipmentId: shipmentId,
      newStatus: newStatus,
      onLoading: () => onLoadingUpdateShipmentFromSheet.value = true,
      onFinal: () => onLoadingUpdateShipmentFromSheet.value = false,
    );

    if (result == ShipmentUpdateResult.success) {
      currentPageShipment = 1;

      // fetchShipmentDetail(shipmentId);
    }

    return result;
  }

//////////////////// FETCH SHIPMENT DETAIL /////////////////
  ///
  RxBool onLoadingShipmentDetail = false.obs;
  Rx<ShipmentModel?> currentShipmentDetail = Rx<ShipmentModel?>(null);

  Future<void> fetchShipmentDetail(int shipmentId) async {
    try {
      onLoadingShipmentDetail.value = true; // Start loading
      print('Fetching shipment Detail data...');

      final fetchedShipmentDetails =
          await RenterShipmentProvider().fetchShipmentDetails(
        shipmentId: shipmentId,
        onLoading: () {
          onLoadingShipmentDetail(true);
          print('shipment detail fetch in progress...');
        },
        onFinal: () {
          onLoadingShipmentDetail(false);
          print('shipment detail fetch process completed.');
        },
      );

      if (fetchedShipmentDetails != null) {
        print(
            '✅ shipment Detail fetched successfully: $fetchedShipmentDetails');

        currentShipmentDetail.value = fetchedShipmentDetails;
        print(
            '✅ Updated currentShipmentDetail: ${currentShipmentDetail.value}');
      } else {
        print('⚠️ No shipment data received from API.');
      }
    } catch (error, stackTrace) {
      print('❌ Error fetching shipment: $error');
      print('📌 Stack trace: $stackTrace');
    } finally {
      onLoadingShipmentDetail.value = false; // End loading
    }
  }

/////////////////////////////////////////////////////

  var selectedDuration = Rxn<Duration>();
  var selectedDate = Rxn<DateTime>();
  var shipmentId = RxnInt();
  var shipmentTypeId = RxnInt();
  var truckTypeId = RxnInt();
  var startingWilayaId = RxnInt();
  var arrivalWilayaId = RxnInt();
  var startingPointLongitude = RxnDouble();
  var startingPointLatitude = RxnDouble();
  var arrivalPointLongitude = RxnDouble();
  var arrivalPointLatitude = RxnDouble();
  var distance = RxnDouble();
  var shippingDate = RxnString();
  var price = RxnDouble();
  var waitingHours = RxnInt();
  var weight = RxnInt();
  RxBool onLoadingSubmitshipment = false.obs;

  Future<void> submitshipment(context) async {
    RenterShipmentProvider()
        .submitShipmentRenter(
      shipmentTypeId: shipmentTypeId.value,
      truckTypeId: truckTypeId.value,
      startingWilayaId: startingWilayaId.value,
      arrivalWilayaId: arrivalWilayaId.value,
      startingPointLongitude: startingPointLongitude.value,
      startingPointLatitude: startingPointLatitude.value,
      arrivalPointLongitude: arrivalPointLongitude.value,
      arrivalPointLatitude: arrivalPointLatitude.value,
      price: price.value,
      waitingHours: waitingHours.value,
      weight: weight.value,
      distance: distance.value,
      shippingDate: shippingDate.value,
      onLoading: () => onLoadingSubmitshipment(true),
      onFinal: () => onLoadingSubmitshipment(false),
    )
        .then((value) {
      if (value) {
        print('shipment Created Successfully');
        showAddShipmentSuccessSheet(
          context,
          onPressedConfirm: () {
            Get.offAll(RenterMainPage());
            Get.to(RenterMyShipmentView()); // Close the bottom sheet
          },
          onPressedCancel: () {
            Get.offAll(RenterMainPage()); // Close the bottom sheet
          },
        );
        selectedDuration.value = null;
        selectedDate.value = null;
        shipmentId.value = null;
        shipmentTypeId.value = null;
        truckTypeId.value = null;
        startingWilayaId.value = null;
        arrivalWilayaId.value = null;
        startingPointLongitude.value = null;
        startingPointLatitude.value = null;
        arrivalPointLongitude.value = null;
        arrivalPointLatitude.value = null;
        distance.value = null;
        shippingDate.value = null;
        price.value = null;
        waitingHours.value = null;
        weight.value = null;

        // here set them to null
      }
    });
  }

  var currentPageShipment = 1;
  RxBool onLoadingShipment = false.obs;
  ScrollController ShipmentScrollController = ScrollController();

  void ShipmentScroll() {
    ShipmentScrollController.addListener(() {
      double maxScroll = ShipmentScrollController.position.maxScrollExtent;
      if (ShipmentScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingShipment()) {
          if (currentPageShipment <
              (fetchedShipmentList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageShipment');
            print(
                'this is meta lastPage: ${fetchedShipmentList()?.meta?.lastPage}');
            currentPageShipment++;
            fetchShipments();
          }
        }
      }
    });
  }

  Rx<PaginationModel<ShipmentModel>?> fetchedShipmentList =
      PaginationModel<ShipmentModel>().obs;

  Future<void> fetchShipments() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading Shipments :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await RenterShipmentProvider()
        .fetchShipmentListRenter(
      page: currentPageShipment,
      onLoading: () => onLoadingShipment(true),
      onFinal: () => onLoadingShipment(false),
    )
        .then((Shipment) {
      if (Shipment != null) {
        if (currentPageShipment == 1) {
          fetchedShipmentList(Shipment);
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes  :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          fetchedShipmentList()?.data?.addAll(Shipment.data ?? []);
          fetchedShipmentList.refresh();
        }
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }

//////////////////// FILTERED SHIPMENT LOGIC //////////////
  var currentPageFilteredShipment = 1;
  RxBool onLoadingFilteredShipment = false.obs;
  ScrollController filteredShipmentScrollController = ScrollController();

  void filteredShipmentScroll() {
    filteredShipmentScrollController.addListener(() {
      double maxScroll =
          filteredShipmentScrollController.position.maxScrollExtent;
      if (filteredShipmentScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingFilteredShipment()) {
          if (currentPageFilteredShipment <
              (fetchedFilteredShipmentList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageFilteredShipment');
            print(
                'this is meta lastPage: ${fetchedFilteredShipmentList()?.meta?.lastPage}');
            currentPageFilteredShipment++;
            fetchFilteredShipments();
          }
        }
      }
    });
  }

  Rx<PaginationModel<ShipmentModel>?> fetchedFilteredShipmentList =
      PaginationModel<ShipmentModel>().obs;

  Future<void> fetchFilteredShipments() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading Filtered Shipments :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await RenterShipmentProvider()
        .fetchFilteredShipments(
      page: currentPageFilteredShipment,
      startingWilayaCode: startingWilayaId.value,
      arrivalWilayaCode: arrivalWilayaId.value,
      onLoading: () => onLoadingFilteredShipment(true),
      onFinal: () => onLoadingFilteredShipment(false),
    )
        .then((Shipment) {
      if (Shipment != null) {
        if (currentPageFilteredShipment == 1) {
          fetchedFilteredShipmentList(Shipment);
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          fetchedFilteredShipmentList()?.data?.addAll(Shipment.data ?? []);
          fetchedFilteredShipmentList.refresh();
        }
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }

  ///////////////  MY SHIPMENT LOGIC /////////////////////////////

  var currentPageMyShipment = 1;
  RxBool onLoadingMyShipment = false.obs;
  ScrollController myShipmentScrollController = ScrollController();

  void myShipmentScroll() {
    myShipmentScrollController.addListener(() {
      double maxScroll = myShipmentScrollController.position.maxScrollExtent;
      if (myShipmentScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingMyShipment()) {
          if (currentPageMyShipment <
              (fetchedMyShipmentList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageMyShipment');
            print(
                'this is meta lastPage: ${fetchedMyShipmentList()?.meta?.lastPage}');
            currentPageMyShipment++;
            fetchMyShipments();
          }
        }
      }
    });
  }

  Rx<PaginationModel<ShipmentModel>?> fetchedMyShipmentList =
      PaginationModel<ShipmentModel>().obs;

  Future<void> fetchMyShipments() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading MyShipments :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await RenterShipmentProvider()
        .fetchMyShipmentListRenter(
      page: currentPageMyShipment,
      onLoading: () => onLoadingMyShipment(true),
      onFinal: () => onLoadingMyShipment(false),
    )
        .then((myShipment) {
      if (myShipment != null) {
        print("Fetched My Shipments: ${fetchedMyShipmentList()?.data?.length}");

        if (currentPageMyShipment == 1) {
          fetchedMyShipmentList(myShipment);
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          fetchedMyShipmentList()?.data?.addAll(myShipment.data ?? []);
          fetchedMyShipmentList.refresh();
        }
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }

/////////////////  FETCH TRIP SHIPMENTS //////////////////////////
  ///
  var currentPageTripShipments = 1;
  RxBool onLoadingTripShipments = false.obs;
  ScrollController TripShipmentsScrollController = ScrollController();

  void TripShipmentsScroll() {
    TripShipmentsScrollController.addListener(() {
      double maxScroll = TripShipmentsScrollController.position.maxScrollExtent;
      if (TripShipmentsScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingTripShipments()) {
          if (currentPageTripShipments <
              (fetchedTripShipmentsList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageTripShipments');
            print(
                'this is meta lastPage: ${fetchedTripShipmentsList()?.meta?.lastPage}');
            currentPageTripShipments++;
            fetchTripShipments(tripId.value!);
          }
        }
      }
    });
  }

  var tripId = RxnInt();
  Rx<PaginationModel<ShipmentModel>?> fetchedTripShipmentsList =
      PaginationModel<ShipmentModel>().obs;

  Future<void> fetchTripShipments(int tripId) async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading TripShipments :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await RenterShipmentProvider()
        .driverFetchTripShipmentsList(
      tripId: tripId,
      page: currentPageTripShipments,
      onLoading: () => onLoadingTripShipments(true),
      onFinal: () => onLoadingTripShipments(false),
    )
        .then((TripShipments) {
      if (TripShipments != null) {
        if (currentPageTripShipments == 1) {
          fetchedTripShipmentsList(TripShipments);
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes  :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          fetchedTripShipmentsList()?.data?.addAll(TripShipments.data ?? []);
          fetchedTripShipmentsList.refresh();
        }
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }

  ///
///////////////// FETCH MY SHIPMENT NO TRIP LOGIC /////////////////

  var currentPageMyShipmentNoTrip = 1;
  RxBool onLoadingMyShipmentNoTrip = false.obs;
  ScrollController myShipmentNoTripScrollController = ScrollController();

  void myShipmentNoTripScroll() {
    myShipmentNoTripScrollController.addListener(() {
      double maxScroll =
          myShipmentNoTripScrollController.position.maxScrollExtent;
      if (myShipmentNoTripScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingMyShipmentNoTrip()) {
          if (currentPageMyShipmentNoTrip <
              (fetchedMyShipmentNoTripList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageMyShipmentNoTrip');
            print(
                'this is meta lastPage: ${fetchedMyShipmentNoTripList()?.meta?.lastPage}');
            currentPageMyShipmentNoTrip++;
            fetchMyShipmentNoTrips();
          }
        }
      }
    });
  }

  var tripIdToLinkWith = RxnInt();
  Rx<PaginationModel<ShipmentModel>?> fetchedMyShipmentNoTripList =
      PaginationModel<ShipmentModel>().obs;

  Future<void> fetchMyShipmentNoTrips() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading MyShipmentNoTrips :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await RenterShipmentProvider()
        .fetchMyShipmentNoTripListRenter(
      tripIdToLinkWith: tripIdToLinkWith.value,
      page: currentPageMyShipmentNoTrip,
      onLoading: () => onLoadingMyShipmentNoTrip(true),
      onFinal: () => onLoadingMyShipmentNoTrip(false),
    )
        .then((myShipmentNoTrip) {
      if (myShipmentNoTrip != null) {
        print(
            "Fetched My Shipments No Trip: ${fetchedMyShipmentNoTripList()?.data?.length}");
        if (currentPageMyShipmentNoTrip == 1) {
          fetchedMyShipmentNoTripList(myShipmentNoTrip);
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          fetchedMyShipmentNoTripList()
              ?.data
              ?.addAll(myShipmentNoTrip.data ?? []);
          fetchedMyShipmentNoTripList.refresh();
        }
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }
  ///////////////////////// FETCH SHIPPED SHIPMENTS ///////////////////

  var currentPageShippedShipments = 1;
  RxBool onLoadingShippedShipments = false.obs;
  ScrollController shippedShipmentsScrollController = ScrollController();

  void shippedShipmentsScroll() {
    shippedShipmentsScrollController.addListener(() {
      double maxScroll =
          shippedShipmentsScrollController.position.maxScrollExtent;
      if (shippedShipmentsScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingShippedShipments()) {
          if (currentPageShippedShipments <
              (fetchedShippedShipmentsList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageShippedShipments');
            print(
                'this is meta lastPage: ${fetchedShippedShipmentsList()?.meta?.lastPage}');
            currentPageShippedShipments++;
            fetchShippedShipments();
          }
        }
      }
    });
  }

  Rx<PaginationModel<ShipmentModel>?> fetchedShippedShipmentsList =
      PaginationModel<ShipmentModel>().obs;

  Future<void> fetchShippedShipments() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading ShippedShipments :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await RenterShipmentProvider()
        .fetchShippedShipments(
      page: currentPageShippedShipments,
      onLoading: () => onLoadingShippedShipments(true),
      onFinal: () => onLoadingShippedShipments(false),
    )
        .then((shippedShipments) {
      if (shippedShipments != null) {
        print(
            "Fetched Shipped Shipments: ${fetchedShippedShipmentsList()?.data?.length}");
        if (currentPageShippedShipments == 1) {
          fetchedShippedShipmentsList(shippedShipments);
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          fetchedShippedShipmentsList()
              ?.data
              ?.addAll(shippedShipments.data ?? []);
          fetchedShippedShipmentsList.refresh();
        }
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }

  //////////////////  FETCH SHIPMENT TYPE ///////////////////
  ///
  var currentPageShipmentType = 1;
  RxBool onLoadingShipmentType = false.obs;
  ScrollController shipmentTypeScrollController = ScrollController();

  void shipmentTypeScroll() {
    shipmentTypeScrollController.addListener(() {
      double maxScroll = shipmentTypeScrollController.position.maxScrollExtent;
      if (shipmentTypeScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingShipmentType()) {
          currentPageShipmentType++;
          fetchShipmentTypes();
        }
      }
    });
  }

  var chosenShipmentTypeName = RxnString();
  RxList<ShipmentTypeModel> fetchedShipmentTypeList = <ShipmentTypeModel>[].obs;

  Future<void> fetchShipmentTypes() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading ShipmentTypes :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await RenterShipmentProvider()
        .fetchShipmentType(
      page: currentPageShipmentType,
      onLoading: () => onLoadingShipmentType(true),
      onFinal: () => onLoadingShipmentType(false),
    )
        .then((shipmentTypes) {
      if (shipmentTypes != null) {
        if (currentPageShipmentType == 1) {
          // Reset the list on the first page
          fetchedShipmentTypeList.value = shipmentTypes;
        } else {
          // Append for pagination
          fetchedShipmentTypeList.addAll(shipmentTypes);
        }
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }

  ///////////////////// DRIVER BOOKMARKED SHIPMENT /////////////////////
  ///
  var currentPageBookmarkedShipment = 1;
  RxBool onLoadingBookmarkedShipment = false.obs;
  ScrollController BookmarkedShipmentScrollController = ScrollController();

  void BookmarkedShipmentScroll() {
    BookmarkedShipmentScrollController.addListener(() {
      double maxScroll =
          BookmarkedShipmentScrollController.position.maxScrollExtent;
      if (BookmarkedShipmentScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingBookmarkedShipment()) {
          if (currentPageBookmarkedShipment <
              (fetchedBookmarkedShipmentList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageBookmarkedShipment');
            print(
                'this is meta lastPage: ${fetchedBookmarkedShipmentList()?.meta?.lastPage}');
            currentPageBookmarkedShipment++;
            fetchBookmarkedShipments();
          }
        }
      }
    });
  }

  Rx<PaginationModel<ShipmentModel>?> fetchedBookmarkedShipmentList =
      PaginationModel<ShipmentModel>().obs;

  Future<void> fetchBookmarkedShipments() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading BookmarkedShipments :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await RenterShipmentProvider()
        .driverFetchBookmarkedShipmentList(
      page: currentPageBookmarkedShipment,
      onLoading: () => onLoadingBookmarkedShipment(true),
      onFinal: () => onLoadingBookmarkedShipment(false),
    )
        .then((BookmarkedShipment) {
      if (BookmarkedShipment != null) {
        if (currentPageBookmarkedShipment == 1) {
          fetchedBookmarkedShipmentList(BookmarkedShipment);
          print('api BookmarkedShipments are fetched');
        } else {
          fetchedBookmarkedShipmentList()
              ?.data
              ?.addAll(BookmarkedShipment.data ?? []);
          fetchedBookmarkedShipmentList.refresh();
        }
      } else {
        print('api no BookmarkedShipments found');
      }
    });
  }
}
