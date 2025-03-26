import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/models/notification_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/providers/notification_provider.dart';

class NotificationsController extends GetxController {
  ScrollController notificationsScrollController = ScrollController();

  RxBool onLoadingNotifications = false.obs;

  int currentPageNotifications = 1;

  Rx<PaginationModel<NotificationModel>?> fetchedNotiificationList =
      PaginationModel<NotificationModel>().obs;

  void refreshNotifications() {
    currentPageNotifications = 1;
    fetchedNotiificationList()?.data = null;
    fetchedNotiificationList.refresh();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    await NotificationProvider()
        .fetchNotifications(
      page: currentPageNotifications,
      onLoading: () => onLoadingNotifications(true),
      onFinal: () => onLoadingNotifications(false),
    )
        .then((notifications) {
      if (notifications != null) {
        // Sort notifications by createdAt
        notifications.data?.sort((a, b) {
          DateTime dateTimeA = DateTime.parse(a.createdAt ?? '');
          DateTime dateTimeB = DateTime.parse(b.createdAt ?? '');
          return dateTimeB.compareTo(dateTimeA);
        });

        if (currentPageNotifications == 1) {
          fetchedNotiificationList(notifications);
          fetchedNotiificationList.refresh();
          print("start notifications:");
          fetchedNotiificationList()?.data?.forEach((element) {
            print(element.toJson());
          });
        } else {
          // Append sorted notifications to existing data
          fetchedNotiificationList()?.data?.addAll(notifications.data ?? []);
          fetchedNotiificationList()?.meta?.currentPage = currentPageNotifications;
          fetchedNotiificationList()?.meta?.lastPage = notifications.meta?.lastPage;

          fetchedNotiificationList.refresh();

          print("notifications:");
          fetchedNotiificationList()?.data?.forEach((element) {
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
        if (!onLoadingNotifications()) {
          if (currentPageNotifications <
              (fetchedNotiificationList()?.meta?.lastPage ?? 0)) {
            currentPageNotifications++;

            fetchNotifications();
          }
        }
      }
    });
  }

  // void getAllNotification() {
  //   fetchedNotiificationList()?.data?.forEach((element) {
  //     print(element.createdAt);
  //   });
  // }
  Future<void> getAllNotification() async {
    List<NotificationModel> notifications = fetchedNotiificationList()?.data ?? [];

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
  }

  void deleteNotification(int notificationId) async {}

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
    super.onClose();
  }
}
