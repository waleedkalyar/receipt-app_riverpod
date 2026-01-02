import 'package:data/src/consts/consts.dart';
import 'package:data/src/network/base_request_handler.dart';
import 'package:data/src/network/sealed/network_result.dart';
import 'package:data/src/responses/invoice_detail_response.dart';
import 'package:data/src/responses/invoices_response.dart';
import 'package:domain/library.dart';
import 'package:http/http.dart' as http;

class InvoicesRepoImpl extends InvoicesRepo with BaseRequestHandler {
  final PreferenceManager _preferenceManager;

  InvoicesRepoImpl(PreferenceManager preferenceManager)
    : _preferenceManager = preferenceManager;

  @override
  Future<UIResult<List<InvoiceModel>>> fetchInvoicesDueForCollection(
    DueForCollectionParams params,
  ) async {
    final response =
        await handleApiFuture<NetworkResult<List<InvoicesResponse>>>(
          endPoint: duesForCollectionInvoicesEndPoint,
          methodFunction: http.get,
          authorizationToken: _preferenceManager.getToken(),
          formData: params.toParamsRequest(),
        );

    switch (response) {
      case NetworkSuccess<NetworkResult<List<InvoicesResponse>>>():
        try {
          final rawList = response.data as List<dynamic>;

          final invoiceList =
              rawList
                  .map((e) => InvoicesResponse.fromJson(e))
                  .map((e) => e.toInvoiceModel())
                  .toList();
          return Success(invoiceList);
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
  Future<UIResult<List<InvoiceDetailModel>>> fetchInvoiceDetailListByPayerCode(
    String payerCode,
  ) async {
    final response =
        await handleApiFuture<NetworkResult<List<InvoiceDetailResponse>>>(
          endPoint: invoiceDetailByCustomerEndPoint,
          methodFunction: http.get,
          authorizationToken: _preferenceManager.getToken(),
          formData: {
            "customerCode" : payerCode
          }
        );

    switch (response) {
      case NetworkSuccess<NetworkResult<List<InvoiceDetailResponse>>>():
        try {
          final rawList = response.data as List<dynamic>;

          final invoiceList =
              rawList
                  .map((e) => InvoiceDetailResponse.fromJson(e))
                  .map((e) => e.toInvoiceDetailModel())
                  .toList();
          return Success(invoiceList);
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
