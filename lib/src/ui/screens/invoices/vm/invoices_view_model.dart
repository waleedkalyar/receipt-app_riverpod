import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_injections/flutter_injections.dart';
import 'package:flutter_riverpod/legacy.dart';

class InvoicesViewModel extends ChangeNotifier {
  final InvoicesRepo _invoicesRepo;

  UIResult<List<InvoiceDetailModel>>? invoicesResult;

  InvoicesViewModel(this._invoicesRepo);




  void loadInvoices(String payerCode) async {
    invoicesResult = Loading();
    notifyListeners();
    final result = await _invoicesRepo.fetchInvoiceDetailListByPayerCode(
      "ZTBLN00279",
    );
    invoicesResult = result;
    notifyListeners();
  }

  void fetchInvoices() {
    loadInvoices("ZTBLN00279");
  }

  /// -------------------------------
  /// PROVIDER
  /// -------------------------------
  static final provider = ChangeNotifierProvider.autoDispose<InvoicesViewModel>(
    (ref) {
      final invoicesRepo = FlutterInjections.get<InvoicesRepo>();
      final vm = InvoicesViewModel(invoicesRepo);
      vm.fetchInvoices();
      return vm;
    },
  );


}
