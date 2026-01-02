import 'package:domain/library.dart';
import 'dart:typed_data' as td;

abstract class ReceiptsRepo {
  Future<UIResult<List<GeneralModel>>> fetchMasterDataByType(
    MasterDataType type, {
    String? customerCode,
  });

  Future<UIResult<String>> generateNewReceipt(NewReceiptEntity receipt);

  Future<UIResult<List<ReceiptModel>>> fetchReceiptsPending();

  Future<UIResult<PageDataWrapper<List<ReceiptModel>>>> fetchReceiptListWithFilter(
    FilterParamsModel filterParams,
  );

  Future<UIResult<ReceiptDetailModel>> fetchReceiptDetailsById(String id);

  //Dashboard APIs
  Future<UIResult<List<SalesOverViewModel>>> fetchSalesOverviewByType(
    SaleDataType type,
  );

  Future<UIResult<String>> updateReceiptStatus(
    String receiptId,
    String statusId,
    List<String> files,
    String remarks,
  );

  Future<UIResult<ReceiptsCountModel>> fetchReceiptsCount();


  Future<td.Uint8List> loadImageFromUrl(String url);

  Future<UIResult<CurrencyTranslationModel>> translateCurrency(String amount, String currencyKey);

}
