import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/models/user_model.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/balance_model.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/wallet_provider.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/wallet_transaction.dart';

class WalletController extends GetxController {
  Rx<File?> baridiMobReceipt = Rx(null);
  Future<void> pickBaridiMobReceipt() async {
    // (await _courseDetailsUseCase.pickFile()).fold(
    //   (failure) {
    //     // CustomToastification.error(failure.message);
    //   },
    //   (data) {
    //     baridiMobReceipt(data);
    //   },
    // );
  }
  Future<void> removeBaridiMobReceiptt() async {
    baridiMobReceipt.value = null;
  }

  var ballenceofthecard = 0.obs;

// RxBool payFromBaridiMobState=false.obs;
  TextEditingController reciverController = TextEditingController();
  TextEditingController AmountToThisAccount = TextEditingController();
  TextEditingController AmountFromAccount = TextEditingController();
  TextEditingController RechargeAmount = TextEditingController();
  Rx<RxStatus> payFromBaridiMobState = Rx(RxStatus.success());
  late final GlobalKey<FormState> paymentFromBaridiMobKey;
  RxBool isLoadingGetAllWalletTransaction = false.obs;
  RxBool isLoadingwalletDeposit = false.obs;
  Rx<WalletTransactionsListModel> walletTransactionsListModel =
      WalletTransactionsListModel().obs;
  RxString ccpAccountNumber = "".obs;
  Rx<BalanceModel> walletBalance = BalanceModel().obs;
  // Rxn<File> avatarFile = Rxn<File>();
  // void onSelectAvatarFile(File? avatar) {
  //   avatarFile(avatar);
  // }
  void copyToClipboard(String text) async {
    Clipboard.setData(ClipboardData(text: text));

    // await EasyLoadingManager.showToast(AppStrings.copy.tr);
  }



///////////////////////// FETCH WALLER BALANCE /////////////////////
  RxBool onLoadingWalletBalance = false.obs;
  Future<void> getAllWalletBalance() async {
    print("getAllWalletTransaction");
    WalletProvider()
        .getWalletBalance(
      onLoading: () => onLoadingWalletBalance(true),
      onFinal: () => onLoadingWalletBalance(false),
    )
        .then((value) {
      if (value != null) {
        walletBalance(value);
      } else {}
    });
    print("getAllWalletTransaction ::: is final");
  }



///////////////////// FETCH WALLET TRANSACRIONS ////////////////////////
  RxBool onLoadingWalletTransactions = false.obs;
  Future<void> getAllWalletTransaction() async {
    print("getAllWalletTransaction");
    WalletProvider()
        .getAllWalletTransactions(
      onLoading: () => onLoadingWalletTransactions(true),
      onFinal: () => onLoadingWalletTransactions(false),
    )
        .then((value) {
      if (value != null) {
        walletTransactionsListModel(value);
      } else {}
    });
    print("getAllWalletTransaction ::: is final");
  }

  RxBool onLoadingWalletdeposit = false.obs;
  void walletDeposit() async {
    if (paymentFromBaridiMobKey.currentState!.validate()) {
      if (baridiMobReceipt.value == null) {
        // CustomToastification.error(AppStrings.uploadReceipt.tr);
        return;
      }
      payFromBaridiMobState(RxStatus.loading());
      await WalletProvider()
          .walletDeposit(
        amount: RechargeAmount.text,
        paymentMethod: "poste",
        receipt: baridiMobReceipt.value!,
        account: AmountFromAccount.text,
        onLoading: () => onLoadingWalletdeposit(true),
        onFinal: () => onLoadingWalletdeposit(false),
      )
          .then((value) {
        payFromBaridiMobState(RxStatus.success());
        if (value.statusCode == true) {
          getAllWalletTransaction();
          Get.back();
          RechargeAmount.text = "";
// baridiMobReceipt.value!=null;
          AmountFromAccount.text = "";
          removeBaridiMobReceiptt();
          // CustomToastification.success("تم الشحن بنجاح");
        } else {
          Get.back();

          // CustomToastification.error("فشلت عملية الشخن حاول مجدد");
        }
      });
    }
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
    getAllWalletTransaction();
    getAllWalletBalance();
    getAccountNumber();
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
}
