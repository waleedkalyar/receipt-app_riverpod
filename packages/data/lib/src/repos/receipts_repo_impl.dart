import 'dart:io';
import 'dart:typed_data' as td;

import 'package:data/src/consts/consts.dart';
import 'package:data/src/network/base_request_handler.dart';
import 'package:data/src/network/sealed/network_result.dart';
import 'package:data/src/requests/create_receipt_request.dart';
import 'package:data/src/responses/base/base_response.dart';
import 'package:data/src/responses/create_receipt_response.dart';
import 'package:data/src/responses/currency_translation_response.dart';
import 'package:data/src/responses/general_response.dart';
import 'package:data/src/responses/pagination_response.dart';
import 'package:data/src/responses/receipt_detail_response.dart';
import 'package:data/src/responses/receipt_response.dart';
import 'package:data/src/responses/receipts_count_response.dart';
import 'package:data/src/responses/sales_overview_response.dart';
import 'package:domain/library.dart';
import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;

class ReceiptsRepoImpl extends ReceiptsRepo with BaseRequestHandler {
  final PreferenceManager _preferenceManager;

  ReceiptsRepoImpl(this._preferenceManager);

  @override
  Future<UIResult<String>> generateNewReceipt(NewReceiptEntity receipt) async {
    var request = receipt.toRequest();

    var response = await handleApiFutureMultipart<CreateReceiptResponse>(
      endPoint: generateReceiptEndpoint,
      formData: request.toJson(),
      authorizationToken: _preferenceManager.getToken(),
      files: {},
    );

    switch (response) {
      case NetworkSuccess(data: final rawData):
        try {
          final resp = CreateReceiptResponse.fromJson(
            rawData as Map<String, dynamic>,
          );
          return Success(resp.receiptNumber.toString());
        } catch (e) {
          return Failure(e.toString());
        }

      case NetworkError(message: final msg):
        return Failure(msg);
      case NetworkLoading():
        return const Loading();
    }
  }

  @override
  Future<UIResult<List<ReceiptModel>>> fetchReceiptsPending() async {
    final response =
        await handleApiFuture<NetworkResult<List<ReceiptResponse>>>(
          endPoint: getVoucherReceiptEndpoint,
          methodFunction: http.get,
          formData: {"userId": _preferenceManager.getUser()?.userId},
          authorizationToken: _preferenceManager.getToken(),
        );

    switch (response) {
      case NetworkSuccess<NetworkResult<List<ReceiptResponse>>>():
        try {
          final rawList = response.data as List<dynamic>;

          final receipts =
              rawList
                  .map((e) => ReceiptResponse.fromJson(e))
                  .map((e) => e.toReceiptModel())
                  .toList();
          return Success(receipts);
        } catch (e) {
          return Failure("Mapping error: $e");
        }
      case NetworkError(message: final msg):
        return Failure(msg);
      case NetworkLoading():
        return const Loading();
    }
  }

  @override
  Future<UIResult<ReceiptDetailModel>> fetchReceiptDetailsById(
    String id,
  ) async {
    var response = await handleApiFuture<NetworkResult<ReceiptDetailResponse>>(
      endPoint: getVoucherDetailEndpoint,
      methodFunction: http.get,
      formData: {"id": id},
      authorizationToken: _preferenceManager.getToken(),
    );

    switch (response) {
      case NetworkSuccess<NetworkResult<ReceiptDetailResponse>>():
        final raw = response.data; // this is a Map
        final responseModel = ReceiptDetailResponse.fromJson(raw);
        return Success(responseModel.toReceiptDetailModel());
      case NetworkError(message: final msg):
        return Failure(msg);
      case NetworkLoading():
        return const Loading();
    }
  }

  @override
  Future<UIResult<List<GeneralModel>>> fetchMasterDataByType(
    MasterDataType type, {
    String? customerCode,
  }) async {
    var response = await handleApiFuture<NetworkResult<GeneralResponse>>(
      endPoint: getMasterDataEndpoint,
      methodFunction: http.get,
      formData: {"type": "${type.value}", "customerCode": "$customerCode"},
      authorizationToken: _preferenceManager.getToken(),
    );

    switch (response) {
      case NetworkSuccess<NetworkResult<GeneralResponse>>():
        final rawList = response.data as List<dynamic>;

        final generalList =
            rawList
                .map((e) => GeneralResponse.fromJson(e))
                .map((e) => e.toGeneralModel())
                .toList();
        return Success(generalList);
      case NetworkError(message: final msg):
        return Failure(msg);
      case NetworkLoading():
        return const Loading();
    }
  }

  @override
  Future<UIResult<PageDataWrapper<List<ReceiptModel>>>>
  fetchReceiptListWithFilter(FilterParamsModel filterParams) async {
    final response =
        await handleApiFutureWithBase<NetworkResult<List<ReceiptResponse>>>(
          endPoint: getVoucherReceiptWithFilterEndpoint,
          methodFunction: http.get,
          formData: filterParams.toParamRequest(),
          authorizationToken: _preferenceManager.getToken(),
        );

    switch (response) {
      case NetworkSuccess(data: final rawData):
        try {
          final baseResponse = rawData as BaseResponse<dynamic>;
          final rawList = baseResponse.data as List<dynamic>;

          final receipts =
              rawList
                  .map((e) => ReceiptResponse.fromJson(e))
                  .map((e) => e.toReceiptModel())
                  .toList();
          return Success(
            PageDataWrapper<List<ReceiptModel>>(
              data: receipts,
              page: baseResponse.pagination?.toPageModel(),
            ),
          );
        } catch (e) {
          return Failure("Mapping error: $e");
        }
      case NetworkError(message: final msg):
        return Failure(msg);
      case NetworkLoading():
        return const Loading();
    }
  }

  @override
  Future<UIResult<List<SalesOverViewModel>>> fetchSalesOverviewByType(
    SaleDataType type,
  ) async {
    final response =
        await handleApiFuture<NetworkResult<List<SalesOverviewResponse>>>(
          endPoint: dashboardSalesOverviewEndPoint,
          methodFunction: http.get,
          formData: {
            "type": type.value.toString(),
            "userId": _preferenceManager.getUser()?.userId,
          },
          authorizationToken: _preferenceManager.getToken(),
        );

    switch (response) {
      case NetworkSuccess<NetworkResult<List<SalesOverviewResponse>>>():
        try {
          final rawList = response.data as List<dynamic>;

          final receipts =
              rawList
                  .map((e) => SalesOverviewResponse.fromJson(e))
                  .map((e) => e.toSalesOverViewModel())
                  .toList();
          return Success(receipts);
        } catch (e) {
          return Failure("Mapping error: $e");
        }
      case NetworkError(message: final msg):
        return Failure(msg);
      case NetworkLoading():
        return const Loading();
    }
  }

  @override
  Future<UIResult<String>> updateReceiptStatus(
    String receiptId,
    String statusId,
    List<String> files,
    String remarks,
  ) async {
    final response = await handleApiFutureMultipartArrayFilesWithBase(
      endPoint: updateStatusEndPoint,
      formData: {"id": receiptId, "status": statusId, "remarks": remarks},
      files: {"attachments[]": files.map((path) => File(path)).toList()},
      authorizationToken: _preferenceManager.getToken(),
    );

    switch (response) {
      case NetworkSuccess(data: final rawData):
        try {
          final resp = rawData as BaseResponse;
          return Success(resp.message?.toString() ?? "");
        } catch (e) {
          return Failure(e.toString());
        }

      case NetworkError(message: final msg):
        return Failure(msg);
      case NetworkLoading():
        return const Loading();
    }
  }

  @override
  Future<UIResult<ReceiptsCountModel>> fetchReceiptsCount() async {
    final response =
        await handleApiFuture<NetworkResult<ReceiptsCountResponse>>(
          endPoint: dashboardReceiptsCountEndPoint,
          methodFunction: http.get,
          authorizationToken: _preferenceManager.getToken(),
        );

    switch (response) {
      case NetworkSuccess(data: final rawData):
        try {
          final countResponse = ReceiptsCountResponse.fromJson(rawData);
          return Success(countResponse.toCountModel());
        } catch (e) {
          return Failure("Mapping error: $e");
        }
      case NetworkError(message: final msg):
        return Failure(msg);
      case NetworkLoading():
        return const Loading();
    }
  }

  @override
  Future<td.Uint8List> loadImageFromUrl(String url) async {
    try {
      final uri = Uri.parse("$baseUrlWithProtocol/$url");
      final response = await http.get(uri);

      if (response.statusCode == 200 && response.bodyBytes.isNotEmpty) {
        final resizedBytes = await resizeForSunmiV2s(response.bodyBytes);
        return resizedBytes;
      }

      return td.Uint8List(0);
    } catch (e) {
      // Never crash printing flow
      return td.Uint8List(0);
    }
  }

  Future<td.Uint8List> resizeForSunmiV2s(
    td.Uint8List bytes, {
    int targetWidth = 384,
  }) async {
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return bytes;

    // Maintain aspect ratio
    final resized = img.copyResize(
      decoded,
      width: targetWidth,
      interpolation: img.Interpolation.linear,
    );

    // Optional but recommended: grayscale for thermal printers
    final mono = img.grayscale(resized);

    return td.Uint8List.fromList(img.encodePng(mono));
  }

  @override
  Future<UIResult<CurrencyTranslationModel>> translateCurrency(
    String amount,
    String currencyKey,
  ) async {
    //print("currency -> $currencyKey | amount -> $amount");
    final response =
        await handleApiFuture<NetworkResult<CurrencyTranslationResponse>>(
          endPoint: currencyTranslationEndPoint,
          methodFunction: http.get,
          authorizationToken: _preferenceManager.getToken(),
          formData: {"amount": amount, "currencyKey": currencyKey},
        );

    switch (response) {
      case NetworkSuccess(data: final rawData):
        try {
         // print("repo -> $rawData");
          final currenciesResponse = CurrencyTranslationResponse.fromJson(
            rawData,
          );

         // print("repo -> ${currenciesResponse.english}");
          return Success(currenciesResponse.toCurrencyTranslationModel());
        } catch (e) {
          return Failure("Mapping error: $e");
        }
      case NetworkError(message: final msg):
        return Failure(msg);
      case NetworkLoading():
        return const Loading();
    }
  }
}
