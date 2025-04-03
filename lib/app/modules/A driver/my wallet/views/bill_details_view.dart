import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/items/bill_detail_component.dart';
import 'package:raynaa_app/app/core/components/items/my_trip_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/shimmer_component.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/views/trip_accepted_order_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/views/trip_pending_order_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/views/trip_detail_view.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/wallet.controller.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/wallet_transaction_model.dart';

class BillDetailsView extends StatelessWidget {
  final WalletController walletController = Get.put(WalletController());
final int invoiceId;
  BillDetailsView({Key? key,
  required this.invoiceId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    walletController.fetchedInvoiceTransactionList(PaginationModel<WalletTransactionModel>(data: []));
    walletController.currentPageInvoiceTransaction = 1;
    walletController.fetchInvoiceTransactions(invoiceId);
    return Scaffold(
      backgroundColor: Colors.white,
      body: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          walletController
              .fetchedInvoiceTransactionList(PaginationModel<WalletTransactionModel>(data: []));
          walletController.currentPageInvoiceTransaction =
              1; // Reset to the first page if needed

          // Call the fetch function to load new data
          walletController.fetchInvoiceTransactions(invoiceId);
        },
        child: Column(
          children: [
           
            // Fixed Row acting as an AppBar
            SizedBox(
                height: 40.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 14.h),
                width: double.infinity,
                color: MainColors.whiteColor,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Container(
                      child: IconButton(
                          onPressed: () {
                            Get.back();
                          },
                          icon: Icon(Icons.arrow_back_ios)),
                    ),
                    Container(
                      width: 250.w,
                      child: Center(
                        child: placeHolderText(
                            text: StringAssetsConstants.myTrips,
                            fontSize: 32.sp,
                            fontFamily: FontsFamilyAssetsConstants.extraBold),
                      ),
                    ),
                    SizedBox(
                      width: 55.w,
                    )
                  ],
                ),
              ),

            // Main Content
             Expanded(
  child: RefreshIndicator(
    color: MainColors.primaryColor,
    backgroundColor: MainColors.whiteColor,
    onRefresh: () async {
      walletController.fetchedInvoiceTransactionList(
          PaginationModel<WalletTransactionModel>(data: []));
      walletController.currentPageInvoiceTransaction =
          1; // Reset to the first page if needed

      // Call the fetch function to load new data
      walletController.fetchInvoiceTransactions(invoiceId);
    },
    child: SingleChildScrollView(
      controller: walletController.invoiceTransactionScrollController,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Obx(() {
            if (walletController.onLoadingInvoiceTransaction.value &&
                walletController.currentPageInvoiceTransaction == 1) {
              return Column(
                children: [
                  SizedBox(height: 300.h),
                  Center(
                    child: WaitAnimation(),
                  ),
                ],
              );
            }

            // If no invoice transactions are available, display a message
            if (walletController.fetchedInvoiceTransactionList()!.data!.isEmpty &&
                !walletController.onLoadingInvoiceTransaction.value) {
              return Column(
                children: [
                  SizedBox(height: 200.h),
                  Container(
                    height: 600.h,
                    width: 320.w,
                    child: Center(
                      child: RobotLottieCompoenet(
                        text: StringAssetsConstants.notAvailable,
                        fontsize: 21.sp,
                      ),
                    ),
                  ),
                ],
              );
            }

            // Display the list of invoice transactions once loaded
            return Column(
              children: [
                ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: walletController
                      .fetchedInvoiceTransactionList()!
                      .data!
                      .length,
                  itemBuilder: (context, index) {
                    final invoiceTransactionData = walletController
                        .fetchedInvoiceTransactionList()!
                        .data![index];
                    return AnimationAllDirection(
                      delay: index * 20 + 200,
                      child: BillDetailComponent(
                        transactionData: invoiceTransactionData,
                      ),
                    );
                  },
                ),

                // Show loading spinner at the bottom when fetching more data
                if (walletController.onLoadingInvoiceTransaction.value &&
                    walletController.currentPageInvoiceTransaction > 1)
                  Padding(
                    padding: EdgeInsets.only(top: 16.h),
                    child: Center(child: WaitAnimation()),
                  ),
              ],
            );
          }),
        ],
      ),
    ),
  ),
),
          ],
        ),
      ),
    );
  }
}
