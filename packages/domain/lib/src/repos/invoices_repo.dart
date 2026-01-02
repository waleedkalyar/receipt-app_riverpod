import 'package:domain/library.dart';
import 'package:domain/src/params/due_for_collection_params.dart';

abstract class InvoicesRepo {
  Future<UIResult<List<InvoiceModel>>> fetchInvoicesDueForCollection(DueForCollectionParams params);

  Future<UIResult<List<InvoiceDetailModel>>> fetchInvoiceDetailListByPayerCode(String payerCode);
}
