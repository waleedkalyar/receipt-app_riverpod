import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_injections/flutter_injections.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:receipt_voucher/src/services/sunmi_printer_service.dart';

class ReceiptDetailViewModel extends ChangeNotifier {
  final ReceiptsRepo _repo;
  final String receiptId;
  final SumniPrinterService _printerService;

  ReceiptDetailViewModel(this._repo, this.receiptId, this._printerService) {
    _fetch(); // auto-load on creation
  }

  UIResult<ReceiptDetailModel> receiptDetailResult = Loading();

  Future<void> _fetch() async {
    receiptDetailResult = Loading();
    notifyListeners();
    receiptDetailResult = await _repo.fetchReceiptDetailsById(receiptId);

    // if the result is success translate the currency and embed into the model to display.
    // if (receiptDetailResult is Success) {
    //   var receiptDetailModel =
    //       (receiptDetailResult as Success<ReceiptDetailModel>).data;
    //   var currencyTranslateResult = await _repo.translateCurrency(
    //     receiptDetailModel.amount ?? "0.0",
    //     receiptDetailModel.currency ?? "AED",
    //   );
    //
    //   if (currencyTranslateResult is Success) {
    //
    //     var translationModel =
    //         (currencyTranslateResult as Success<CurrencyTranslationModel>).data;
    //     print(translationModel.arabic);
    //     receiptDetailModel.copyWith(
    //       amountInEnglish: translationModel.english,
    //       amountInArabic: translationModel.arabic,
    //     );
    //     receiptDetailResult = Success(receiptDetailModel);
    //   }
    // }

    notifyListeners();
  }

  Future<void> refresh() => _fetch();

  // ⬇ Provider which accepts parameter
  static final provider = ChangeNotifierProvider.autoDispose
      .family<ReceiptDetailViewModel, String>((ref, receiptId) {
        final repo = FlutterInjections.get<ReceiptsRepo>();
        final SumniPrinterService printerService = SumniPrinterService.instance;
        printerService.initPrinter();
        return ReceiptDetailViewModel(repo, receiptId, printerService);
      });

  void printReceipt(ReceiptDetailModel receiptDetailModel) async {
    await _printerService.printReceiptVoucherStable(receiptDetailModel);
  }
}
