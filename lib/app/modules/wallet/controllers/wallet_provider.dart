import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/cupertino.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/styles/http_client_service.dart';
import 'package:raynaa_app/app/models/api_respoces.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/balance_model.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/deposit_model.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/payment_account_info_response.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/wallet_transaction.dart';

class WalletProvider {
  @override
  Future<depositModel> walletDeposit({
    required String amount,
    required String paymentMethod,
    required File receipt,
    required String account,
    required Function onLoading,
    required Function onFinal,
  }) async {
    // Print the receipt path for debugging
    print('Receipt path: ${receipt.path}');

    // Convert the receipt file to a MultipartFile
    MultipartFile imageFile = await MultipartFile.fromFile(
      receipt.path,
      filename: receipt.path.split('/').last,
    );

    // Prepare the form data
    FormData formData = FormData.fromMap({
      "amount": amount,
      "payment_method": paymentMethod,
      "receipt": imageFile,
      "account": account,
    });

    // Send the request using HttpClientService
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: 'deposit/create::::::::::::::::::::::::::::',
      requestType: HttpRequestTypes.post,
      data: formData,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
    );

    // Print the response for debugging
    print('Wallet deposit response::: ${response?.body}');

    // Handle the response
    if (response?.statusCode == 200 || response?.statusCode == 201) {
      // Parse the response data into a depositModel instance
      return depositModel.fromJson(response!.body);
    } else {
      String errorMessage = response?.message ?? 'An unexpected error occurred';

      SnackBarCustom(
        title: 'Deposit Error',
        message: errorMessage,
      ).show();

      throw Exception(errorMessage);
    }
  }

  @override
  Future<WalletTransactionsListModel?> getAllWalletTransactions({
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '',
      requestType: HttpRequestTypes.post,
      onLoading: onLoading(),
      onFinal: onFinal(),
    );

    // Print the response for debugging
    print('Wallet transactions response::: ${response?.body}');

    // Handle the response
    if (response?.statusCode == 200 || response?.statusCode == 201) {
      return WalletTransactionsListModel.fromJson(response?.body);
    } else {
      // Handle error cases
      String errorMessage = response?.message ?? 'An unexpected error occurred';

      // Show an error message using a custom SnackBar
      SnackBarCustom(
        title: 'Transactions Error',
        message: errorMessage,
      ).show();

      // Return null to indicate failure
      return null;
    }
  }

  @override
  Future<WalletTransactionsListModel?> fetchWalletTransactions({
    required Function onLoading,
    required Function onFinal,
  }) async {
    // Show loading state
    onLoading();

    // Send the request using HttpClientService
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: ' Api.walletTransactions',
      requestType: HttpRequestTypes.get, // Use GET request type
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
    );

    // Print the response for debugging
    print('Wallet transactions response::: ${response?.body}');

    // Handle the response
    if (response?.statusCode == 200 || response?.statusCode == 201) {
      // Parse the response data into a WalletTransactionsListModel instance
      return WalletTransactionsListModel.fromJson(response?.body);
    } else {
      // Handle error cases
      String errorMessage = response?.message ?? 'An unexpected error occurred';

      // Show an error message using a custom SnackBar
      SnackBarCustom(
        title: 'Transactions Error',
        message: errorMessage,
      ).show();

      // Return null to indicate failure
      return null;
    }
  }

  @override
  Future<BalanceModel?> getWalletBalance({
    required Function onLoading,
    required Function onFinal,
  }) async {
    // Show loading state
    onLoading();

    // Send the request using HttpClientService
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: ' Api.walletBalance',
      requestType: HttpRequestTypes.get, // Use GET request type
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
    );

    // Print the response for debugging
    print('Wallet balance response::: ${response?.body}');

    // Handle the response
    if (response?.statusCode == 200 || response?.statusCode == 201) {
      // Parse the response data into a BalanceModel instance
      return BalanceModel.fromJson(response?.body);
    } else {
      // Handle error cases
      String errorMessage = response?.message ?? 'An unexpected error occurred';

      // Show an error message using a custom SnackBar
      SnackBarCustom(
        title: 'Balance Error',
        message: errorMessage,
      ).show();

      // Return null to indicate failure
      return null;
    }
  }

  @override
  Future<PaymentAccountInfoResponse?> getPaymentAccountInfo({
    required Function onLoading,
    required Function onFinal,
  }) async {
    // Show loading state
    onLoading();

    // Send the request using HttpClientService
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: 'Api.getPaymentAccountInfo',
      requestType: HttpRequestTypes.get, // Use GET request type
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
    );

    // Print the response for debugging
    print('Payment account info response::: ${response?.body}');

    // Handle the response
    if (response?.statusCode == 200 || response?.statusCode == 201) {
      // Parse the response data into a PaymentAccountInfoResponse instance
      return PaymentAccountInfoResponse.fromJson(response?.body);
    } else {
      // Handle error cases
      String errorMessage = response?.message ?? 'An unexpected error occurred';

      // Show an error message using a custom SnackBar
      SnackBarCustom(
        title: 'Payment Account Info Error',
        message: errorMessage,
      ).show();

      // Return null to indicate failure
      return null;
    }
  }
}
