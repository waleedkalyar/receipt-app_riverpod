import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_injections/flutter_injections.dart';
import 'package:flutter_riverpod/legacy.dart';

class UpdateStateViewModel extends ChangeNotifier {
  final ReceiptsRepo _receiptsRepo;

  List<GeneralModel> receiptStatuses = [];

  List<String> docPaths = [];

  TextEditingController feedbackController = TextEditingController();

  GeneralModel? selectedStatus;
  String? statusError;

  UIResult<String>? updateStatusResult;

  UpdateStateViewModel(this._receiptsRepo);

  void init() async {
    final result = await _receiptsRepo.fetchMasterDataByType(
      MasterDataType.statusTypes,
    );
    result.when(
      success: (data) {
        receiptStatuses = data;
        notifyListeners();
      },
      failure: (e) {},
      loading: () {},
    );
  }

  void updateDocuments(List<String> docPaths) {
    this.docPaths = docPaths;
  }

  void updateStatus(String receiptId) async {
    if (selectedStatus == null) {
      statusError = "Please select a status";
      notifyListeners();
    } else {
      statusError = null;
      updateStatusResult = Loading();
      notifyListeners();
      var result = await _receiptsRepo.updateReceiptStatus(
        receiptId,
        selectedStatus!.id.toString(),
        docPaths,
        feedbackController.text,
      );

      updateStatusResult = result;
      notifyListeners();

      // result.when(
      //   success: (String data) {
      //
      //   },
      //   failure: (String message) {
      //
      //   },
      //   loading: () {
      //
      //   },
      // );
    }
  }

  // ⬇ Provider which accepts parameter
  static final provider =
      ChangeNotifierProvider.autoDispose<UpdateStateViewModel>((ref) {
        final repo = FlutterInjections.get<ReceiptsRepo>();
        var vm = UpdateStateViewModel(repo);
        vm.init();
        return vm;
      });
}
