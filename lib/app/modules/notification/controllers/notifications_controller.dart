import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/models/notification_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/providers/notification_provider.dart';


class NotificationsController extends GetxController {
  ScrollController notificationsScrollController = ScrollController();

  RxBool isLoadingGetNotifications = false.obs;

  int notificationsCurrentPage = 1;

  Rx<PaginationModel<NotificationModel>?> notificationsData =
      PaginationModel<NotificationModel>().obs;

  void refreshNotifications() {
    notificationsCurrentPage = 1;
    notificationsData()?.data = null;
    notificationsData.refresh();
    getNotifications();
  }

  // Future<void> getNotifications() async {
  //   await AutheProvider()
  //       .getNotifications(
  //     page: notificationsCurrentPage,
  //     onLoading: () => isLoadingGetNotifications(true),
  //     onFinal: () => isLoadingGetNotifications(false),
  //   )
  //       .then((notifications) {
  //     if (notifications != null) {
  //       if (notificationsCurrentPage == 1) {
  //         notificationsData(notifications);

  //         notificationsData.refresh();
  //         print("start notitis:");
  //         notificationsData()?.data?.forEach((element) {
  //           print(element.toJson());
  //         });
  //       } else {
  //         notificationsData()?.data?.addAll(notifications.data ?? []);

  //         notificationsData.refresh();

  //         print("notitis:");
  //         notificationsData()?.data?.forEach((element) {
  //           print(element.toJson());
  //         });
  //       }
  //     }
  //   });
  // }
  Future<void> getNotifications() async {
    await NotificationProvider()
        .getNotifications(
      page: notificationsCurrentPage,
      onLoading: () => isLoadingGetNotifications(true),
      onFinal: () => isLoadingGetNotifications(false),
    )
        .then((notifications) {
      if (notifications != null) {
        // Sort notifications by createdAt
        notifications.data?.sort((a, b) {
          DateTime dateTimeA = DateTime.parse(a.createdAt ?? '');
          DateTime dateTimeB = DateTime.parse(b.createdAt ?? '');
          return dateTimeB.compareTo(dateTimeA);
        });

        if (notificationsCurrentPage == 1) {
          notificationsData(notifications);
          notificationsData.refresh();
          print("start notifications:");
          notificationsData()?.data?.forEach((element) {
            print(element.toJson());
          });
        } else {
          // Append sorted notifications to existing data
          notificationsData()?.data?.addAll(notifications.data ?? []);
          notificationsData()?.meta?.currentPage = notificationsCurrentPage;
          notificationsData()?.meta?.lastPage = notifications.meta?.lastPage;

          notificationsData.refresh();

          print("notifications:");
          notificationsData()?.data?.forEach((element) {
            print(element.toJson());
          });
        }
      }
    });
  }

  RxBool isFreeScrollableSpace = true.obs;

  void navigateToUp() {
    notificationsScrollController.animateTo(0,
        duration: const Duration(milliseconds: 500), curve: Curves.bounceInOut);
  }

  void notificationsInfinityScrollEvent() {
    notificationsScrollController.addListener(() {
      if (notificationsScrollController.offset >= 410.h) {
        isFreeScrollableSpace(true);
      } else {
        isFreeScrollableSpace(true);
      }
      double maxScroll = notificationsScrollController.position.maxScrollExtent;
      if (notificationsScrollController.offset > maxScroll * 0.8) {
        if (!isLoadingGetNotifications()) {
          if (notificationsCurrentPage <
              (notificationsData()?.meta?.lastPage ?? 0)) {
            notificationsCurrentPage++;

            getNotifications();
          }
        }
      }
    });
  }

  // void getAllNotification() {
  //   notificationsData()?.data?.forEach((element) {
  //     print(element.createdAt);
  //   });
  // }
  Future<void> getAllNotification()async {
    List<NotificationModel> notifications = notificationsData()?.data ?? [];

    // يتم ترتيب العناصر بناءً على الوقت النسبي للتاريخ
    notifications.sort((a, b) {
      if (a.createdAt != null && b.createdAt != null) {
        final DateTime dateTimeA = DateTime.parse(a.createdAt!);
        final DateTime dateTimeB = DateTime.parse(b.createdAt!);
        return dateTimeB
            .compareTo(dateTimeA); // يتم ترتيب بناءً على الوقت الأحدث أولاً
      }
      return 0;
    });

    // يتم طباعة العناصر بعد الترتيب
    // notifications.forEach((element) {
    //   print(element.toJson());
    // });
    // notificationsData(notifications as PaginationModel<NotificationModel>?);
  }

  void deleteNotification(int notificationId) async {
    // print('deleteNotification');
    //
    // await NotificationsProvider()
    //     .deleteNotification(
    //   notificationId: notificationId,
    //   onLoading: () => isLoadingGetNotifications(true),
    //   onFinal: () => isLoadingGetNotifications(false),
    // )
    //     .then((value) {
    //   if (value != null) {
    //     notificationsData()?.data?.removeWhere((element) => element.id == notificationId);
    //   }
    // });
  }

  void onInit() {
    refreshNotifications();
    notificationsInfinityScrollEvent();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    // notificationsData()
    //     ?.data
    //     ?.where((element) => element.readAt == null)
    //     .forEach((element) async {
    //   await NotificationsProvider().readNotification(
    //     notificationId: element.id ?? 0,
    //     onLoading: () => isLoadingGetNotifications(true),
    //     onFinal: () => isLoadingGetNotifications(false),
    //   );
    // });
    super.onClose();
  }
}
