import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_injections/flutter_injections.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/reports/vm/applied_filter_notifier.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class FiltersViewModel extends ChangeNotifier {
  final ReceiptsRepo _receiptsRepo;
  final PreferenceManager _prefs;

  List<GeneralModel> paymentModes = [];
  List<GeneralModel> companies = [];
  List<GeneralModel> locations = [];

  GeneralModel? selectedCompany;
  GeneralModel? selectedLocation;
  GeneralModel? selectedPaymentMode;
  DateTime? selectedDate;

  FiltersViewModel(this._receiptsRepo, this._prefs);

  /// 🔥 Call this after provider creates the instance
  Future<void> init() async {
    await Future.wait([
      loadMasterData(MasterDataType.companies),
      loadMasterData(MasterDataType.locations),
      loadMasterData(MasterDataType.paymentModes),
    ]);
    notifyListeners(); // all data filters are ready
  }

  Future<void> loadMasterData(MasterDataType type) async {
    final result = await _receiptsRepo.fetchMasterDataByType(type);
    result.when(
      loading: () {},
      success: (data) {
        switch (type) {
          case MasterDataType.companies:
            companies = data;
            break;

          case MasterDataType.locations:
            locations = data;
            break;

          case MasterDataType.paymentModes:
            paymentModes = data;
            break;
          default:
            break;
        }

        notifyListeners();
      },

      failure: (err) {
        debugPrint("MasterData load failed: $err");
        // no error UI - as requested
      },
    );
  }

  static final provider = ChangeNotifierProvider<FiltersViewModel>((ref) {
    final repo = FlutterInjections.get<ReceiptsRepo>();
    final prefs = FlutterInjections.get<PreferenceManager>();
    var vm = FiltersViewModel(repo, prefs);
    return vm..init();
  });

  void setCompany(List<GeneralModel?> company) {
    selectedCompany = company.first;
    notifyListeners();
  }

  void setLocation(List<GeneralModel?> location) {
    selectedLocation = location.first;
    notifyListeners();
  }

  void setPaymentMode(List<GeneralModel?> paymentMode) {
    selectedPaymentMode = paymentMode.first;
    notifyListeners();
  }

  void clearFilters(WidgetRef ref) {
    selectedCompany = null;
    selectedLocation = null;
    selectedPaymentMode = null;
    selectedDate = null;
    ref
        .read(appliedFiltersProvider.notifier)
        .apply(
          FilterParamsModel.defaultParams(_prefs.getUser()?.userId ?? '-1'),
        );
    notifyListeners();
  }

  void setDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  void applyFilters(WidgetRef ref) {
    final prefs = FlutterInjections.get<PreferenceManager>();
    final params = FilterParamsModel(
      userId: prefs.getUser()?.userId ?? '0',
      company: selectedCompany?.name,
      location: selectedLocation?.name,
      paymentMode: selectedPaymentMode?.name,
      date: selectedDate?.toReadableDate().toServerDateFromReadable(),
    );
    ref.read(appliedFiltersProvider.notifier).apply(params);
  }
}
