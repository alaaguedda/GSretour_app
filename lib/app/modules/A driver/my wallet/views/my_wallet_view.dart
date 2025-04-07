import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/items/bill_component.dart';
import 'package:raynaa_app/app/core/components/items/transaction_component.dart';
import 'package:raynaa_app/app/core/components/others/my_wallet_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/bill_details_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/payment_method_view.dart';
import 'package:raynaa_app/app/modules/wallet/models/invoice_model.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/wallet.controller.dart';
import 'package:raynaa_app/app/modules/wallet/models/wallet_transaction_model.dart';

class MyWalletView extends StatelessWidget {
  final WalletController walletController = Get.put(WalletController());

  MyWalletView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    walletController
        .fetchedInvoicesList(PaginationModel<InvoiceModel>(data: []));
    walletController.currentPageInvoices = 1;

    walletController.fetchInvoices();

    walletController.fetchedTransactionList(
        PaginationModel<WalletTransactionModel>(data: []));
    walletController.currentPageTransaction = 1;

    walletController.fetchTransactions();
    final ToggleController controller = Get.put(ToggleController());

    // Fetch wallet balance on view load
    walletController.fetchWalletBalance();

    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      body: Column(
        children: [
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
                        text: StringAssetsConstants.wallet,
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
          // Wallet Balance Section with Loading State
          Center(
            child: Obx(() {
              return MyWalletComponent(
                title1: StringAssetsConstants.yourCurrentBalance,
                price1: '${(walletController.walletData.value.balance ?? 0).toInt()}'
,
                title2: StringAssetsConstants.adminstrationTax,
                price2: '\$20.00', // You can also make this dynamic later
                buttonText: StringAssetsConstants.addFunds,
              );
            }),
          ),
          SizedBox(height: 16.h),
          // Toggle for Bills and Wallets
          Obx(
            () => Container(
              height: 60.h,
              width: 390.w,
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      controller.isBillsSelected.value = true;
                      walletController.fetchedInvoicesList(
                          PaginationModel<InvoiceModel>(data: []));
                      walletController.currentPageInvoices = 1;

                      walletController.fetchInvoices();
                    },
                    child: Container(
                      width: 185.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: controller.isBillsSelected.value
                            ? Colors.orange
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Center(
                        child: Text(
                          StringAssetsConstants.myBills,
                          style: TextStyle(
                            fontFamily: FontsFamilyAssetsConstants.extraBold,
                            fontSize: 18.sp,
                            color: controller.isBillsSelected.value
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                       walletController.fetchedTransactionList(
        PaginationModel<WalletTransactionModel>(data: []));
    walletController.currentPageTransaction = 1;

    walletController.fetchTransactions();
                      controller.isBillsSelected.value = false;
                    },
                    child: Container(
                      width: 185.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: !controller.isBillsSelected.value
                            ? Colors.orange
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Center(
                        child: Text(
                          StringAssetsConstants.myTransactions,
                          style: TextStyle(
                            fontFamily: FontsFamilyAssetsConstants.extraBold,
                            fontSize: 18.sp,
                            color: !controller.isBillsSelected.value
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16.h),
          // Scrollable list showing BillComponents or Transactions
          Obx(
            () => controller.isBillsSelected.value
                ? _buildBillsView()
                : _buildTransactionView(),
          ),
        ],
      ),
    );
  }

  Widget _buildBillsView() {
    return Expanded(
      child: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          walletController
              .fetchedInvoicesList(PaginationModel<InvoiceModel>(data: []));
          walletController.currentPageInvoices =
              1; // Reset to the first page if needed

          // Call the fetch function to load new data
          walletController.fetchInvoices();
        },
        child: SingleChildScrollView(
          controller: walletController.invoicesScrollController,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Obx(() {
                if (walletController.onLoadingInvoices.value &&
                    walletController.currentPageInvoices == 1) {
                  return Column(
                    children: [
                      SizedBox(height: 300.h),
                      Center(
                        child: WaitAnimation(),
                      ),
                    ],
                  );
                }

                // If no shipments are available, display a message
                if (walletController.fetchedInvoicesList()!.data!.isEmpty &&
                    !walletController.onLoadingInvoices.value) {
                  return Column(
                    children: [
                      SizedBox(height: 200.h),
                      Container(
                        height: 600.h,
                        width: 320.w,
                        child: Center(
                          child: Column(
                            children: [
                              SvgPicture.asset(
                                  height: 80.h, IconsConstatns.emptyInvoice),
                              SizedBox(
                                height: 16.h,
                              ),
                              placeHolderText(
                                  text: StringAssetsConstants
                                      .noInvoicesWerePublishedYet,
                                  fontSize: 28.sp,
                                  fontFamily:
                                      FontsFamilyAssetsConstants.extraBold)
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                }

                // Display the list of shipments once loaded
                return Column(
                  children: [
                    ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap:
                          true, // Prevents ListView from taking infinite space
                      physics:
                          NeverScrollableScrollPhysics(), // Disable ListView scrolling
                      itemCount:
                          walletController.fetchedInvoicesList()!.data!.length,
                      itemBuilder: (context, index) {
                        final invoicesData = walletController
                            .fetchedInvoicesList()!
                            .data![index];
                        return AnimationAllDirection(
                          delay: index * 20 + 200,
                          child: GestureDetector(
                            onTap: (){
                              Get.to(BillDetailsView(invoiceId: invoicesData.id));
                            },
                            child: BillComponent(
                              invoiceData: invoicesData,
                              onPressedPay: () {
                                walletController.amountToPay.value = invoicesData.taxAmount;
                                walletController.invoiceId.value = invoicesData.id;
                                walletController.wantToPayInvoice.value = true;
                                walletController.wantToDeposit.value = false;
                                Get.to(PaymentMethodsView());
                              },
                            ),
                          ),
                        );
                      },
                    ),

                    // Show loading spinner at the bottom when fetching more data
                    if (walletController.onLoadingInvoices.value &&
                        walletController.currentPageInvoices > 1)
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
    );
  }

  Widget _buildTransactionView() {
    return Expanded(
      child: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          walletController.fetchedTransactionList(
              PaginationModel<WalletTransactionModel>(data: []));
          walletController.currentPageTransaction =
              1; // Reset to the first page if needed

          // Call the fetch function to load new data
          walletController.fetchTransactions();
        },
        child: SingleChildScrollView(
          controller: walletController.transactionScrollController,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Obx(() {
                if (walletController.onLoadingTransaction.value &&
                    walletController.currentPageTransaction == 1) {
                  return Column(
                    children: [
                      SizedBox(height: 300.h),
                      Center(
                        child: WaitAnimation(),
                      ),
                    ],
                  );
                }

                // If no shipments are available, display a message
                if (walletController.fetchedTransactionList()!.data!.isEmpty &&
                    !walletController.onLoadingTransaction.value) {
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

                // Display the list of shipments once loaded
                return Column(
                  children: [
                    ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap:
                          true, // Prevents ListView from taking infinite space
                      physics:
                          NeverScrollableScrollPhysics(), // Disable ListView scrolling
                      itemCount: walletController
                          .fetchedTransactionList()!
                          .data!
                          .length,
                      itemBuilder: (context, index) {
                        final transactionData = walletController
                            .fetchedTransactionList()!
                            .data![index];
                        return AnimationAllDirection(
                          delay: index * 20 + 200,
                          child: TransactionComponent(
                            transactionData: transactionData,
                          ),
                        );
                      },
                    ),

                    // Show loading spinner at the bottom when fetching more data
                    if (walletController.onLoadingTransaction.value &&
                        walletController.currentPageTransaction > 1)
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
    );
  }
}

class ToggleController extends GetxController {
  var isBillsSelected = false.obs; // Initial selection is "Bills"
}
