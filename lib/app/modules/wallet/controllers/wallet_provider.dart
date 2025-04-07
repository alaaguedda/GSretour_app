import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/cupertino.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/styles/http_client_service.dart';
import 'package:raynaa_app/app/models/api_respoces.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/modules/wallet/models/finencial_activity_model.dart';
import 'package:raynaa_app/app/modules/wallet/models/invoice_model.dart';
import 'package:raynaa_app/app/modules/wallet/models/wallet_model.dart';
import 'package:raynaa_app/app/modules/wallet/models/deposit_model.dart';
import 'package:raynaa_app/app/modules/wallet/controllers/payment_account_info_response.dart';
import 'package:raynaa_app/app/modules/wallet/models/wallet_transaction_model.dart';

class WalletProvider {
  Future<bool> walletDeposit({
    String? amount,
    String? paymentMethod,
    File? receipt,
    String? account,
    required Function onLoading,
    required Function onFinal,
  }) async {
    // Prepare MultipartFile if receipt is present
    MultipartFile? imageFile;
    if (receipt != null) {
      imageFile = await MultipartFile.fromFile(
        receipt.path,
        filename: receipt.path.split('/').last,
      );
    }

    // Send the request using HttpClientService with conditional map
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/wallet/charge',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        if (amount != null && amount.isNotEmpty) "amount": amount,
        if (paymentMethod != null && paymentMethod.isNotEmpty)
          "payment_method": paymentMethod,
        if (account != null && account.isNotEmpty) "account": account,
        if (imageFile != null) "receipt": imageFile,
      }),
    );

    print('Wallet deposit response::: ${response?.body}');

    return response?.statusCode == 200 || response?.statusCode == 201;
  }

/////////////////////////// PAY INVOICE //////////////////////

  Future<bool> payInvoice({
    int? invoiceId,
    String? amount,
    String? paymentMethod,
    File? receipt,
    String? account,
    required Function onLoading,
    required Function onFinal,
  }) async {
    // Print the receipt path for debugging
    // print('Receipt path: ${receipt!.path}');

    // Convert the receipt file to a MultipartFile
    MultipartFile imageFile = await MultipartFile.fromFile(
      receipt!.path,
      filename: receipt.path.split('/').last,
    );

    // Prepare the form data

    // Send the request using HttpClientService
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/invoice/pay',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        "id":invoiceId,
        "amount": amount,
        "payment_method": paymentMethod,
        "receipt": imageFile,
        "account": account,
      }),
    );

    print('pay invoice response::: ${response?.body}');

    if (response?.statusCode == 200 || response?.statusCode == 201) {
      return true;
    } else {
      return false;
    }
  }


////////////////////// PAY INVOICE FROM WALLET ///////////////////////
Future<bool> payInvoiceFromWallet({
    int? invoiceId,
    String? paymentMethod,
    
    required Function onLoading,
    required Function onFinal,
  }) async {
    // Print the receipt path for debugging
    // print('Receipt path: ${receipt!.path}');

    // Convert the receipt file to a MultipartFile
   

    // Prepare the form data

    // Send the request using HttpClientService
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/invoice/pay',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
      data: dio.FormData.fromMap({
        "id":invoiceId,
        "payment_method": paymentMethod,
      }),
    );

    print('pay invoice response::: ${response?.body}');

    if (response?.statusCode == 200 || response?.statusCode == 201) {
      return true;
    } else {
      return false;
    }
  }
  ///////////////////////////////////////////////////////////
  Future<PaginationModel<InvoiceModel>?> fetchInvoices({
    int? page,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/invoice/get?page=$page',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
    );

    print('API Response: ${response?.body}');

    if (response != null && response.body['data'] != null) {
      print('Fetching invoice list...');
      return PaginationModel.fromJson(
          response.body['data'], InvoiceModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }

///////////////////////////////// FETCH WALLET TRANSACTIONS ////////////////
  Future<PaginationModel<FinancialActivityModel>?> fetchFinancialActivities({
    int? page,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/payment/get?page=$page',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
    );

    print('API Response: ${response?.body}');

    if (response != null && response.body['data'] != null) {
      print('Fetching trip list...');
      return PaginationModel.fromJson(
          response.body['data'], FinancialActivityModel.fromJson);
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }

  ////////////////////////////////////// FETCH WALLET TRANSACTION /////////////////////
  Future<PaginationModel<WalletTransactionModel>?> fetchTransactionList({
    int? page,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/transaction/get?page=$page',
      requestType: HttpRequestTypes.post,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
    );

    print('API Response printed: ${response?.body}');

    if (response == null || response.body == null) {
      print('API response is null.');
      return null;
    }
    if (response != null) {
      print('Fetching Transaction list...');
      return PaginationModel.fromJson(
        response.body['data'],
        (item) => WalletTransactionModel.fromJson(item),
      );
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }

  ///////////////////////////// FETCH INVOICE TRANSACTION LIST ///////////////////////////////

  Future<PaginationModel<WalletTransactionModel>?> fetchInvoiceTransactionList({
    int? page,
    required invoiceId,
    required Function onLoading,
    required Function onFinal,
  }) async {
    ApiResponse? response = await HttpClientService.sendRequest(
        endPoint: '/transaction/get?page=$page',
        requestType: HttpRequestTypes.post,
        onLoading: () => onLoading(),
        onFinal: () => onFinal(),
        data: dio.FormData.fromMap({'invoice_id': invoiceId}));

    print('API Response printed: ${response?.body}');

    if (response == null || response.body == null) {
      print('API response is null.');
      return null;
    }
    if (response != null) {
      print('Fetching Transaction list...');
      return PaginationModel.fromJson(
        response.body['data'],
        (item) => WalletTransactionModel.fromJson(item),
      );
    } else {
      print('API Response Message ::::::::::: ${response?.body['message']}');
      return null;
    }
  }

////////////////////////////////////////////////////////////////////

  @override
  Future<WalletModel?> getWalletBalance({
    required Function onLoading,
    required Function onFinal,
  }) async {
    // Show loading state
    onLoading();

    // Send the request using HttpClientService
    ApiResponse? response = await HttpClientService.sendRequest(
      endPoint: '/wallet/get',
      requestType: HttpRequestTypes.get,
      onLoading: () => onLoading(),
      onFinal: () => onFinal(),
    );

    // Print the response for debugging
    print('Wallet balance response::: ${response?.body}');

    // Handle the response
    if (response?.statusCode == 200 || response?.statusCode == 201) {
      // Parse the response data into a WalletModel instance
      return WalletModel.fromJson(response?.body);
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
