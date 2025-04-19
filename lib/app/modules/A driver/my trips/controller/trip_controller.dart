import 'dart:io';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:raynaa_app/app/core/components/others/add_shipment_success_sheet.dart';
import 'package:raynaa_app/app/core/components/others/add_trip_success_sheet.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:intl/intl.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_view_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/views/my_trip_view.dart';
import 'package:raynaa_app/app/providers/A%20driver/trip_provider.dart';
import 'package:raynaa_app/app/modules/A%20driver/main_page.dart';

class TripController extends GetxController {
  Rx<LatLng?> seekHelpLocation = Rx<LatLng?>(null);

  var selectedTime = Rxn<DateTime>();
  GoogleMapViewController googleMapViewController =
      Get.put(GoogleMapViewController());

  // Local variables to store values
  var selectedDate = Rxn<DateTime>();
  var tripId = RxnInt();
  var startingWilayaId = RxnInt();
  var arrivalWilayaId = RxnInt();
  var startingPointLongitude = RxnDouble();
  var startingPointLatitude = RxnDouble();
  var arrivalPointLongitude = RxnDouble();
  var arrivalPointLatitude = RxnDouble();
  var distance = RxnDouble();
  var startsAt = RxnString();

  void updateStartsAt() {
    if (selectedDate.value != null && selectedTime.value != null) {
      DateTime fullDateTime = DateTime(
        selectedDate.value!.year,
        selectedDate.value!.month,
        selectedDate.value!.day,
        selectedTime.value!.hour,
        selectedTime.value!.minute,
        0, // Ensure seconds are always zero
      );

      startsAt.value = DateFormat('yyyy-MM-dd HH:mm:ss').format(fullDateTime);
    } else {
      startsAt.value = null;
    }
  }

  @override
  void onInit() {
    super.onInit();
    MyTripScroll();
    tripScroll();
    BookmarkedTripScroll();
    updateStartsAt();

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
  }

  ////////////////////// SEEK HELP TRIP //////////////////

  var currentPageSeekHelpTrip = 1;
  RxBool onLoadingSeekHelpTrip = false.obs;
  ScrollController seekHelpTripScrollController = ScrollController();

  void seekHelpTripScroll() {
    seekHelpTripScrollController.addListener(() {
      double maxScroll = seekHelpTripScrollController.position.maxScrollExtent;
      if (seekHelpTripScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingSeekHelpTrip()) {
          if (currentPageSeekHelpTrip <
              (fetchedSeekHelpTripList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageSeekHelpTrip');
            print(
                'this is meta lastPage: ${fetchedSeekHelpTripList()?.meta?.lastPage}');
            currentPageSeekHelpTrip++;
            fetchSeekHelpTrips();
          }
        }
      }
    });
  }

  Rx<PaginationModel<TripModel>?> fetchedSeekHelpTripList =
      PaginationModel<TripModel>().obs;

  Future<void> fetchSeekHelpTrips() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading Seek Help Trips :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await TripProvider()
        .fetchSeekHelpTrip(
      locationLat: seekHelpLocation.value!.latitude,
      locationLang: seekHelpLocation.value!.longitude,
      page: currentPageSeekHelpTrip,
      onLoading: () => onLoadingSeekHelpTrip(true),
      onFinal: () => onLoadingSeekHelpTrip(false),
    )
        .then((trip) {
      if (trip != null) {
        if (currentPageSeekHelpTrip == 1) {
          fetchedSeekHelpTripList(trip);
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          fetchedSeekHelpTripList()?.data?.addAll(trip.data ?? []);
          fetchedSeekHelpTripList.refresh();
        }
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }

//////////////////// FILTERED TRIP LOGIC //////////////
  var currentPageFilteredTrip = 1;
  RxBool onLoadingFilteredTrip = false.obs;
  ScrollController filteredTripScrollController = ScrollController();

  void filteredTripScroll() {
    filteredTripScrollController.addListener(() {
      double maxScroll = filteredTripScrollController.position.maxScrollExtent;
      if (filteredTripScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingFilteredTrip()) {
          if (currentPageFilteredTrip <
              (fetchedFilteredTripList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageFilteredTrip');
            print(
                'this is meta lastPage: ${fetchedFilteredTripList()?.meta?.lastPage}');
            currentPageFilteredTrip++;
            fetchFilteredTrips();
          }
        }
      }
    });
  }

  Rx<PaginationModel<TripModel>?> fetchedFilteredTripList =
      PaginationModel<TripModel>().obs;

  Future<void> fetchFilteredTrips() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading Filtered Trips :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await TripProvider()
        .fetchFilteredTrips(
      page: currentPageFilteredTrip,
      startingWilayaCode: startingWilayaId.value,
      arrivalWilayaCode: arrivalWilayaId.value,
      onLoading: () => onLoadingFilteredTrip(true),
      onFinal: () => onLoadingFilteredTrip(false),
    )
        .then((trip) {
      if (trip != null) {
        if (currentPageFilteredTrip == 1) {
          fetchedFilteredTripList(trip);
          print(
              'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data Yes :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
        } else {
          fetchedFilteredTripList()?.data?.addAll(trip.data ?? []);
          fetchedFilteredTripList.refresh();
        }
      } else {
        print(
            'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: data No :::::::::::::::::::::::::::::::::::::::::::::::::::::::');
      }
    });
  }

////////////////// FETCH TRIP DETAILS /////////////////
  RxBool onLoadingTripDetail = false.obs;
  Rx<TripModel?> currentTripDetail = Rx<TripModel?>(null);

  Future<void> fetchTripDetail(int tripId) async {
    try {
      onLoadingTripDetail.value = true; // Start loading
      print('Fetching trip Detail data...');

      final fetchedTripDetails = await TripProvider().fetchTripDetails(
        tripId: tripId,
        onLoading: () {
          onLoadingTripDetail(true);
          print('trip detail fetch in progress...');
        },
        onFinal: () {
          onLoadingTripDetail(false);
          print('trip detail fetch process completed.');
        },
      );

      if (fetchedTripDetails != null) {
        print('✅ trip Detail fetched successfully: $fetchedTripDetails');

        // Print some trip data
        print('Trip ID: ${fetchedTripDetails.tripId}');
        print('Starting Wilaya: ${fetchedTripDetails.startingWilaya}');
        print('Arrival Wilaya: ${fetchedTripDetails.arrivalWilaya}');
        print('Status: ${fetchedTripDetails.status}');
        print('Distance: ${fetchedTripDetails.distance}');
        print('Starts At: ${fetchedTripDetails.startsAt}');
        print('Created At: ${fetchedTripDetails.createdAt}');

        // ✅ Ensure role updates before navigation logic
        currentTripDetail.value = fetchedTripDetails;
        print('✅ Updated currentTripDetail: ${currentTripDetail.value}');
      } else {
        print('⚠️ No trip data received from API.');
      }
    } catch (error, stackTrace) {
      print('❌ Error fetching trip: $error');
      print('📌 Stack trace: $stackTrace');
    } finally {
      onLoadingTripDetail.value = false; // End loading
    }
  }

  var currentPageMyTrip = 1;
  RxBool onLoadingMyTrip = false.obs;
  ScrollController MyTripScrollController = ScrollController();

  void MyTripScroll() {
    MyTripScrollController.addListener(() {
      double maxScroll = MyTripScrollController.position.maxScrollExtent;
      if (MyTripScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingMyTrip()) {
          if (currentPageMyTrip < (fetchedMyTripList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageMyTrip');
            print(
                'this is meta lastPage: ${fetchedMyTripList()?.meta?.lastPage}');
            currentPageMyTrip++;
            fetchMyTrips();
          }
        }
      }
    });
  }

  var shipmentIdToOrder = RxnInt();
  Rx<PaginationModel<TripModel>?> fetchedMyTripList =
      PaginationModel<TripModel>().obs;

  Future<void> fetchMyTrips() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading MyTrips :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await TripProvider()
        .fetchMyTripList(
      shipmentId: shipmentIdToOrder.value,
      page: currentPageMyTrip,
      onLoading: () => onLoadingMyTrip(true),
      onFinal: () => onLoadingMyTrip(false),
    )
        .then((MyTrip) {
      if (MyTrip != null) {
        if (currentPageMyTrip == 1) {
          fetchedMyTripList(MyTrip);
          print('api MyTrips are fetched');
        } else {
          fetchedMyTripList()?.data?.addAll(MyTrip.data ?? []);
          fetchedMyTripList.refresh();
        }
      } else {
        print('api no MyTrips found');
      }
    });
  }

  /////////////////// My trip Fetch ///////////////////////////
  ///

  var currentPagetrip = 1;
  RxBool onLoadingtrip = false.obs;
  ScrollController tripScrollController = ScrollController();

  void tripScroll() {
    tripScrollController.addListener(() {
      double maxScroll = tripScrollController.position.maxScrollExtent;
      if (tripScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingtrip()) {
          if (currentPagetrip < (fetchedtripList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPagetrip');
            print(
                'this is meta lastPage: ${fetchedtripList()?.meta?.lastPage}');
            currentPagetrip++;
            fetchtrips();
          }
        }
      }
    });
  }

  Rx<PaginationModel<TripModel>?> fetchedtripList =
      PaginationModel<TripModel>().obs;

  Future<void> fetchtrips() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading trips :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await TripProvider()
        .fetchTripList(
      page: currentPagetrip,
      onLoading: () => onLoadingtrip(true),
      onFinal: () => onLoadingtrip(false),
    )
        .then((trip) {
      if (trip != null) {
        if (currentPagetrip == 1) {
          fetchedtripList(trip);
          print('api Trips are fetched');
        } else {
          fetchedtripList()?.data?.addAll(trip.data ?? []);
          fetchedtripList.refresh();
        }
      } else {
        print('api no trips found');
      }
    });
  }

////////////////////// Trip Submit //////////////////////////

  RxBool onLoadingSubmitTrip = false.obs;

  Future<void> submitTrip(context) async {
    if (startsAt.value != null) {
      DateTime startDateTime =
          DateFormat('yyyy-MM-dd HH:mm:ss').parse(startsAt.value!);
      if (startDateTime.isBefore(DateTime.now())) {
        SnackBarCustom(
                title: StringAssetsConstants.inputError,
                message: StringAssetsConstants.tripMustStartAfterTheCurrentTime)
            .show();
        return;
      }
    } else {
      SnackBarCustom(
              title: StringAssetsConstants.inputError,
              message: StringAssetsConstants.tripTimeIsNotSet)
          .show();
      return;
    }

    onLoadingSubmitTrip(true);

    print('Starting Wilaya ID: ${startingWilayaId.value}');
    print('Arrival Wilaya ID: ${arrivalWilayaId.value}');
    print('Starting Point Longitude: ${startingPointLongitude.value}');
    print('Starting Point Latitude: ${startingPointLatitude.value}');
    print('Arrival Point Longitude: ${arrivalPointLongitude.value}');
    print('Arrival Point Latitude: ${arrivalPointLatitude.value}');
    print('Distance: ${distance.value}');
    print('Starts At: ${startsAt.value}');

    // await Future.delayed(Duration(seconds: 2)); // Simulate delay

    // onLoadingSubmitTrip(false);

    // print('Trip Created Successfully');
    // Get.dialog(
    //   SubmitSuccessDialog(
    //     successText: 'trip created successfully',
    //   ),
    //   barrierDismissible: false,
    // ).then((_) {
    //   Get.offAll(MainPage());
    // });

    // Commented out the provider function

    TripProvider()
        .submitTrip(
      startingWilayaId: startingWilayaId.value,
      arrivalWilayaId: arrivalWilayaId.value,
      startingPointLongitude: startingPointLongitude.value,
      startingPointLatitude: startingPointLatitude.value,
      arrivalPointLongitude: arrivalPointLongitude.value,
      arrivalPointLatitude: arrivalPointLatitude.value,
      distance: distance.value,
      startsAt: startsAt.value,
      onLoading: () => onLoadingSubmitTrip(true),
      onFinal: () => onLoadingSubmitTrip(false),
    )
        .then((value) {
      if (value) {
        print('trip Created Successfully');
        currentPagetrip = 1;
        fetchtrips();
        showAddTripSuccessSheet(
          context,
          onPressedConfirm: () {
            Get.offAll(MainPage());
            Get.to(MyTripView()); // Close the bottom sheet
          },
          onPressedCancel: () {
            Get.offAll(MainPage()); // Close the bottom sheet
          },
        );
      }
    });
  }
////////////////////// Trip update //////////////////////////

  RxBool onLoadingUpdateTrip = false.obs;

  Future<TriptUpdateResult> updateTrip(
  int tripId,
  String newStatus, {
  VoidCallback? onFinish,
}) async {
  onLoadingUpdateTrip(true);

  try {
    TriptUpdateResult result = await TripProvider().updateTrip(
      tripId: tripId,
      newStatus: newStatus,
      onLoading: () => onLoadingUpdateTrip(true),
      onFinal: () => onLoadingUpdateTrip(false),
    );

    if (result == TriptUpdateResult.success) {
      print('Trip updated successfully');
      currentPagetrip = 1;

      await Get.dialog(
        SubmitSuccessDialog(
          successText: StringAssetsConstants.tripUpdatedSeccessfully,
        ),
        barrierDismissible: false,
      );

      // ✅ Call onFinish if provided
      onFinish?.call();

      fetchTripDetail(tripId);
      fetchedMyTripList(PaginationModel<TripModel>(data: []));
      currentPageMyTrip = 1;
      fetchMyTrips();

      return TriptUpdateResult.success;
    } else if (result == TriptUpdateResult.stillShipmentsToDeliver) {
      return TriptUpdateResult.stillShipmentsToDeliver;
    } else {
      return TriptUpdateResult.failure;
    }
  } catch (e) {
    print('Error updating trip: $e');
    return TriptUpdateResult.failure;
  } finally {
    onLoadingUpdateTrip(false);
  }
}


  ////////////////////// FETCH BOOKMARKED TRIPS /////////////////////
  var currentPageBookmarkedTrip = 1;
  RxBool onLoadingBookmarkedTrip = false.obs;
  ScrollController BookmarkedTripScrollController = ScrollController();

  void BookmarkedTripScroll() {
    BookmarkedTripScrollController.addListener(() {
      double maxScroll =
          BookmarkedTripScrollController.position.maxScrollExtent;
      if (BookmarkedTripScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingBookmarkedTrip()) {
          if (currentPageBookmarkedTrip <
              (fetchedBookmarkedTripList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageBookmarkedTrip');
            print(
                'this is meta lastPage: ${fetchedBookmarkedTripList()?.meta?.lastPage}');
            currentPageBookmarkedTrip++;
            fetchBookmarkedTrips();
          }
        }
      }
    });
  }

  Rx<PaginationModel<TripModel>?> fetchedBookmarkedTripList =
      PaginationModel<TripModel>().obs;

  Future<void> fetchBookmarkedTrips() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading BookmarkedTrips :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await TripProvider()
        .renterFetchBookmarkedTripList(
      page: currentPageBookmarkedTrip,
      onLoading: () => onLoadingBookmarkedTrip(true),
      onFinal: () => onLoadingBookmarkedTrip(false),
    )
        .then((BookmarkedTrip) {
      if (BookmarkedTrip != null) {
        if (currentPageBookmarkedTrip == 1) {
          fetchedBookmarkedTripList(BookmarkedTrip);
          print('api BookmarkedTrips are fetched');
        } else {
          fetchedBookmarkedTripList()?.data?.addAll(BookmarkedTrip.data ?? []);
          fetchedBookmarkedTripList.refresh();
        }
      } else {
        print('api no BookmarkedTrips found');
      }
    });
  }

  @override
  void onClose() {
    shipmentIdToOrder.value = null; // Reset value when closing
    super.onClose();
  }

  ///
}
