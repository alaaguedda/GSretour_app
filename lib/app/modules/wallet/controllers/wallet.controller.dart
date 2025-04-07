import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/components/others/success_sheet.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/user_model.dart';
import 'package:raynaa_app/app/modules/wallet/models/finencial_activity_model.dart';
import 'package:raynaa_app/app/modules/wallet/models/invoice_model.dart';
import 'package:raynaa_app/app/modules/wallet/models/wallet_model.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/wallet_provider.dart';
import 'package:raynaa_app/app/modules/wallet/models/wallet_transaction_model.dart';

class WalletController extends GetxController {
  var wantToDeposit = RxnBool();
  var wantToPayInvoice = RxnBool();

  Future<void> removeBaridiMobReceipt() async {
    baridiMobReceipt.value = null;
  }

  var ballenceofthecard = 0.obs;

// RxBool payFromBaridiMobState=false.obs;
  TextEditingController reciverController = TextEditingController();
  TextEditingController AmountToThisAccount = TextEditingController();
  Rx<RxStatus> payFromBaridiMobState = Rx(RxStatus.success());
  late final GlobalKey<FormState> paymentFromBaridiMobKey;
  RxBool isLoadingGetAllWalletTransaction = false.obs;
  RxBool isLoadingwalletDeposit = false.obs;

  RxString ccpAccountNumber = "".obs;

  // Rxn<File> avatarFile = Rxn<File>();
  // void onSelectAvatarFile(File? avatar) {
  //   avatarFile(avatar);
  // }
  void copyToClipboard(String text) async {
    Clipboard.setData(ClipboardData(text: text));

    // await EasyLoadingManager.showToast(AppStrings.copy.tr);
  }

  ///////////////////////// FETCH INVOICES ///////////////////

////////////////////// FETCH INVOICES /////////////////////
  var currentPageInvoices = 1;
  RxBool onLoadingInvoices = false.obs;
  ScrollController invoicesScrollController = ScrollController();

  void invoicesScrollListener() {
    invoicesScrollController.addListener(() {
      double maxScroll = invoicesScrollController.position.maxScrollExtent;
      if (invoicesScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingInvoices()) {
          if (currentPageInvoices <
              (fetchedInvoicesList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageInvoices');
            print(
                'this is meta lastPage: ${fetchedInvoicesList()?.meta?.lastPage}');
            currentPageInvoices++;
            fetchInvoices();
          }
        }
      }
    });
  }

  Rx<PaginationModel<InvoiceModel>?> fetchedInvoicesList =
      PaginationModel<InvoiceModel>().obs;

  Future<void> fetchInvoices() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading Invoices :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await WalletProvider()
        .fetchInvoices(
      page: currentPageInvoices,
      onLoading: () => onLoadingInvoices(true),
      onFinal: () => onLoadingInvoices(false),
    )
        .then((invoice) {
      if (invoice != null) {
        if (currentPageInvoices == 1) {
          fetchedInvoicesList(invoice);
          print('api Invoices fetched');
        } else {
          fetchedInvoicesList()?.data?.addAll(invoice.data ?? []);
          fetchedInvoicesList.refresh();
        }
      } else {
        print('api no Invoices found');
      }
    });
  }

///////////////////////// FETCH WALLER BALANCE /////////////////////
  Rx<WalletModel> walletData = WalletModel().obs;
  RxBool onLoadingWalletBalance = false.obs;
  Future<void> fetchWalletBalance() async {
    WalletProvider()
        .getWalletBalance(
      onLoading: () => onLoadingWalletBalance(true),
      onFinal: () => onLoadingWalletBalance(false),
    )
        .then((value) {
      if (value != null) {
        walletData(value);
      } else {}
    });
    print("getAllWalletTransaction ::: is final");
  }

///////////////////// FETCH WALLET TRANSACTIONS ////////////////////////

////////////////////// FETCH TRANSACTIONS /////////////////////
  var currentPageTransaction = 1;
  RxBool onLoadingTransaction = false.obs;
  ScrollController transactionScrollController = ScrollController();

  void transactionScroll() {
    transactionScrollController.addListener(() {
      double maxScroll = transactionScrollController.position.maxScrollExtent;
      if (transactionScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingTransaction()) {
          if (currentPageTransaction <
              (fetchedTransactionList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageTransaction');
            print(
                'this is meta lastPage: ${fetchedTransactionList()?.meta?.lastPage}');
            currentPageTransaction++;
            fetchTransactions();
          }
        }
      }
    });
  }

  Rx<PaginationModel<WalletTransactionModel>?> fetchedTransactionList =
      PaginationModel<WalletTransactionModel>().obs;

  Future<void> fetchTransactions() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading Transactions :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await WalletProvider()
        .fetchTransactionList(
      page: currentPageTransaction,
      onLoading: () => onLoadingTransaction(true),
      onFinal: () => onLoadingTransaction(false),
    )
        .then((transaction) {
      if (transaction != null) {
        if (currentPageTransaction == 1) {
          fetchedTransactionList(transaction);
          print('api Transactions are fetched');
        } else {
          fetchedTransactionList()?.data?.addAll(transaction.data ?? []);
          fetchedTransactionList.refresh();
        }
      } else {
        print('api no Transactions found');
      }
    });
  }

/////////////////////////// FETCH FINANCIAL ACTIVITIES ///////////////////////

  var currentPageFinancialActivities = 1;
  RxBool onLoadingFinancialActivities = false.obs;
  ScrollController financialActivitiesScrollController = ScrollController();

  void financialActivitiesScroll() {
    financialActivitiesScrollController.addListener(() {
      double maxScroll =
          financialActivitiesScrollController.position.maxScrollExtent;
      if (financialActivitiesScrollController.offset > maxScroll * 0.95) {
        if (!onLoadingFinancialActivities()) {
          if (currentPageFinancialActivities <
              (fetchedFinancialActivitiesList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageFinancialActivities');
            print(
                'this is meta lastPage: ${fetchedFinancialActivitiesList()?.meta?.lastPage}');
            currentPageFinancialActivities++;
            fetchFinancialActivities();
          }
        }
      }
    });
  }

  Rx<PaginationModel<FinancialActivityModel>?> fetchedFinancialActivitiesList =
      PaginationModel<FinancialActivityModel>().obs;

  Future<void> fetchFinancialActivities() async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading Financial Activities :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await WalletProvider()
        .fetchFinancialActivities(
      page: currentPageFinancialActivities,
      onLoading: () => onLoadingFinancialActivities(true),
      onFinal: () => onLoadingFinancialActivities(false),
    )
        .then((financialActivities) {
      if (financialActivities != null) {
        if (currentPageFinancialActivities == 1) {
          fetchedFinancialActivitiesList(financialActivities);
          print('api Financial Activities are fetched');
        } else {
          fetchedFinancialActivitiesList()
              ?.data
              ?.addAll(financialActivities.data ?? []);
          fetchedFinancialActivitiesList.refresh();
        }
      } else {
        print('api no Financial Activities found');
      }
    });
  }

///////////////////////////// FETCH INVOICE TRANSACTION ////////////////////////////////////

  var currentPageInvoiceTransaction = 1;
  RxBool onLoadingInvoiceTransaction = false.obs;
  ScrollController invoiceTransactionScrollController = ScrollController();

  void invoiceTransactionScroll() {
    invoiceTransactionScrollController.addListener(() {
      double maxScroll =
          invoiceTransactionScrollController.position.maxScrollExtent;
      if (invoiceTransactionScrollController.offset > maxScroll * 0.99) {
        if (!onLoadingInvoiceTransaction()) {
          if (currentPageInvoiceTransaction <
              (fetchedInvoiceTransactionList()?.meta?.lastPage ?? 0)) {
            print('this is current page: $currentPageInvoiceTransaction');
            print(
                'this is meta lastPage: ${fetchedInvoiceTransactionList()?.meta?.lastPage}');
            currentPageInvoiceTransaction++;
            fetchInvoiceTransactions(invoiceId.value!);
          }
        }
      }
    });
  }

  Rx<PaginationModel<WalletTransactionModel>?> fetchedInvoiceTransactionList =
      PaginationModel<WalletTransactionModel>().obs;

  Future<void> fetchInvoiceTransactions(int invoiceId) async {
    print(
        'api ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::: on loading InvoiceTransactions :::::::::::::::::::::::::::::::::::::::::::::::::::::::');

    await WalletProvider()
        .fetchInvoiceTransactionList(
      invoiceId: invoiceId,
      page: currentPageInvoiceTransaction,
      onLoading: () => onLoadingInvoiceTransaction(true),
      onFinal: () => onLoadingInvoiceTransaction(false),
    )
        .then((invoiceTransaction) {
      if (invoiceTransaction != null) {
        if (currentPageInvoiceTransaction == 1) {
          fetchedInvoiceTransactionList(invoiceTransaction);
          print('api InvoiceTransactions are fetched');
        } else {
          fetchedInvoiceTransactionList()
              ?.data
              ?.addAll(invoiceTransaction.data ?? []);
          fetchedInvoiceTransactionList.refresh();
        }
      } else {
        print('api no InvoiceTransactions found');
      }
    });
  }

  ///
////////////////////////////  WALLET DEPOSIT ///////////////////////////////////
  var paymentMethod = RxnString();
  var RechargeAmount = RxnString();
  var AmountFromAccount = RxnString();
  Rx<File?> baridiMobReceipt = Rx(null);
  Rx<File?> CIBreceipt = Rx(null);
  RxBool onLoadingWalletdeposit = false.obs;
  Future<void> walletDeposit(BuildContext context) async {
    payFromBaridiMobState(RxStatus.loading());
    await WalletProvider()
        .walletDeposit(
      amount: RechargeAmount.value,
      paymentMethod: paymentMethod.value,
      receipt: (paymentMethod.value == "ccp" || paymentMethod.value == "golden_card") ?CIBreceipt.value : baridiMobReceipt.value,
      account: AmountFromAccount.value,
      onLoading: () => onLoadingWalletdeposit(true),
      onFinal: () => onLoadingWalletdeposit(false),
    )
        .then((value) {
      if (value) {
        SuccessSheet.show(context);
        RechargeAmount.value = null;
        paymentMethod.value = null;
        AmountFromAccount.value = null;
        Future.delayed(Duration(milliseconds: 1600), () {
          Get.back(); // Closes the bottom sheet
        });
        // here we close the
      } else {
        Get.back();
      }
    });
  }

////////////////////////////// PAY INVOICE /////////////////////////
  var amountToPay = RxnDouble();
  RxBool onLoadingPayInvoice = false.obs;
  var invoiceId = RxnInt();
  Future<void> payInvoice(BuildContext context) async {
    payFromBaridiMobState(RxStatus.loading());
    await WalletProvider()
        .payInvoice(
      invoiceId: invoiceId.value,
      paymentMethod: paymentMethod.value!,
      receipt: baridiMobReceipt.value!,
      account: AmountFromAccount.value!,
      onLoading: () => onLoadingPayInvoice(true),
      onFinal: () => onLoadingPayInvoice(false),
    )
        .then((value) {
      if (value) {
        SuccessSheet.show(context);
         Future.delayed(Duration(milliseconds: 1600), () {
          fetchInvoices();
          Get.back();
        });
        RechargeAmount.value = null;
        paymentMethod.value = null;
        AmountFromAccount.value = null;
      } else {
        Get.back();
      }
    });
  }

  ///////////////// PAY INVOICE FROM WALLET /////////////////

  Future<void> payInvoiceFromWallet(BuildContext context) async {
    payFromBaridiMobState(RxStatus.loading());
    await WalletProvider()
        .payInvoiceFromWallet(
      invoiceId: invoiceId.value,
      paymentMethod: paymentMethod.value!,
      onLoading: () => onLoadingPayInvoice(true),
      onFinal: () => onLoadingPayInvoice(false),
    )
        .then((value) {
      if (value) {
        SuccessSheet.show(context);
        Future.delayed(Duration(milliseconds: 1600), () {
          fetchInvoices();
          Get.back();
        });

        RechargeAmount.value = null;
        paymentMethod.value = null;
        AmountFromAccount.value = null;
      } else {
        Get.back();
      }
    });
  }

///////////////////// FETCH ACCOUNT NUMBER ////////////////////////

  RxBool onLoadingFetchAccountNumber = false.obs;

  Future<void> getAccountNumber() async {
    WalletProvider()
        .getPaymentAccountInfo(
          onLoading: () => onLoadingFetchAccountNumber(true),
          onFinal: () => onLoadingFetchAccountNumber(false),
        )
        .then((value) => {
              if (value != null) ccpAccountNumber.value = value.baridiMob!,
              AmountToThisAccount.text = value!.baridiMob!,
              print(
                  "::::::::::::::::   print(value.baridiMob), :::::::::::::::::"),
              print(value.baridiMob),
            });
    //
  }

  @override
  void onInit() {
    financialActivitiesScroll();
    transactionScroll();
    // getAllWalletTransaction();
    // fetchWalletBalance();
    // getAccountNumber();
    paymentFromBaridiMobKey = GlobalKey<FormState>();
    super.onInit();
  }

  @override
  void onClose() {
    super.onClose();
  }

  @override
  void onReady() {
    super.onReady();
  }

  void depositCheck(BuildContext context) {
    // Validate each field and return early if any are null or empty
    if (paymentMethod.value == null || paymentMethod.value!.isEmpty) {
      SnackBarCustom(
              title: StringAssetsConstants.inputError,
              message: StringAssetsConstants.pleaseSelectAPaymentMethod)
          .show();
      return;
    }

    if ((AmountFromAccount.value == null || AmountFromAccount.value!.isEmpty)) {
      SnackBarCustom(
              title: StringAssetsConstants.inputError,
              message: StringAssetsConstants.pleaseEnterAccount)
          .show();
      return;
    }
    if (paymentMethod.value == "baridi" && baridiMobReceipt.value == null) {
      SnackBarCustom(
              title: StringAssetsConstants.inputError,
              message: StringAssetsConstants.pleaseSelectAReciept)
          .show();
      return;
    }
     if ((paymentMethod.value == "ccp" || paymentMethod.value == "golden_card" ) && CIBreceipt.value == null) {
      SnackBarCustom(
              title: StringAssetsConstants.inputError,
              message: StringAssetsConstants.pleaseSelectAReciept)
          .show();
      return;
    }
    if ((RechargeAmount.value == null || RechargeAmount.value!.isEmpty)) {
      SnackBarCustom(
              title: StringAssetsConstants.inputError,
              message: StringAssetsConstants.pleaseAddMoneyAmount)
          .show();
      return;
    }
    if (paymentMethod.value == "chargily" && CIBreceipt.value == null) {
      SnackBarCustom(
              title: StringAssetsConstants.inputError,
              message: StringAssetsConstants.pleaseSelectAReciept)
          .show();
      return;
    }
    walletDeposit(context);
  }

  void payInvoiceCheck(BuildContext context) {
    if (paymentMethod.value == "wallet") {
      // Check if walletData.value and balance are not null
      if (walletData.value != null &&
          walletData.value.balance != null &&
          amountToPay.value != null) {
        // If the balance is less than the amount to pay, show error
        if (amountToPay.value! >= walletData.value.balance!.toDouble()) {
          SnackBarCustom(
            title: StringAssetsConstants.error,
            message: StringAssetsConstants.walletBalanceNotEnough,
          ).show();
          return;
        }
        // Proceed with payment if conditions are met
        payInvoiceFromWallet(context);
        return;
      } else {
        // Handle the case where walletData or balance is null
        SnackBarCustom(
          title: StringAssetsConstants.error,
          message: StringAssetsConstants.walletDataNotAvailable,
        ).show();
        return;
      }
    }

    // Validate each field and return early if any are null or empty
    if (paymentMethod.value == null || paymentMethod.value!.isEmpty) {
      SnackBarCustom(
              title: StringAssetsConstants.inputError,
              message: StringAssetsConstants.pleaseSelectAPaymentMethod)
          .show();
      return;
    }

    if ((AmountFromAccount.value == null || AmountFromAccount.value!.isEmpty)) {
      SnackBarCustom(
              title: StringAssetsConstants.inputError,
              message: StringAssetsConstants.pleaseEnterAccount)
          .show();
      return;
    }
    if (paymentMethod.value == "baridi" && baridiMobReceipt.value == null) {
      SnackBarCustom(
              title: StringAssetsConstants.inputError,
              message: StringAssetsConstants.pleaseSelectAReciept)
          .show();
      return;
    }
    if ((paymentMethod.value == "ccp" || paymentMethod.value == "golden_card" ) && CIBreceipt.value == null) {
      SnackBarCustom(
              title: StringAssetsConstants.inputError,
              message: StringAssetsConstants.pleaseSelectAReciept)
          .show();
      return;
    }

    if (paymentMethod.value == "chargily" && CIBreceipt.value == null) {
      SnackBarCustom(
              title: StringAssetsConstants.inputError,
              message: StringAssetsConstants.pleaseSelectAReciept)
          .show();
      return;
    }

    payInvoice(context);
  }
}
