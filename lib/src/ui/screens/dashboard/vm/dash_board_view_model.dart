import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_injections/flutter_injections.dart';
import 'package:flutter_riverpod/legacy.dart';

class DashBoardViewModel extends ChangeNotifier {
  final ReceiptsRepo _repo;
  final InvoicesRepo _invoicesRepo;
  final PreferenceManager _prefManager;

  DashBoardViewModel(this._repo, this._prefManager, this._invoicesRepo);

  UserModel? get user => _prefManager.getUser();

  SaleDataType type = SaleDataType.oneYear;
  List<SalesOverViewModel> chartData = [];

  UIResult<ReceiptsCountModel>? receiptsCountResult;

  UIResult<List<InvoiceModel>>? dueForCollectionsResult;
  late DueForCollectionParams dueForCollectionParams =
      DueForCollectionParams.defaultParams();

  UIResult<List<ReceiptModel>>? pendingForDepositResult;

  TextEditingController searchController = TextEditingController();

  bool isLoading = false;

  initDashBoard() async {
    searchController.addListener(() {
      if (searchController.text.isNotEmpty &&
          searchController.text.length > 3) {
        dueForCollectionParams.searchText = searchController.text;
        fetchDueForCollections();
      }
    });

    Future.wait([
      _fetchSalesOverview(),
      _fetchReceiptsCount(),
      fetchDueForCollections(),
      _fetchPendingForDepositReceipts(),
    ]);
  }

  Future<void> _fetchSalesOverview() async {
    isLoading = true;
    notifyListeners();

    final result = await _repo.fetchSalesOverviewByType(type);

    result.when(
      success: (list) {
        chartData =
            list
                .map(
                  (e) => SalesOverViewModel(
                    name: e.name ?? "",
                    total: (e.total ?? 0).toDouble(),
                  ),
                )
                .toList();
      },
      failure: (e) {
        chartData = [];
      },
      loading: () {},
    );

    isLoading = false;
    notifyListeners();
  }

  Future<void> _fetchReceiptsCount() async {
    receiptsCountResult = Loading();
    notifyListeners();

    final result = await _repo.fetchReceiptsCount();

    receiptsCountResult = result;
    notifyListeners();
  }

  Future<void> _fetchPendingForDepositReceipts() async {
    var params = FilterParamsModel.defaultParams(
      _prefManager.getUser()?.userId ?? "",
    );
    params = params.copyWith(status: "1");
    final result = await _repo.fetchReceiptListWithFilter(params);
    if(result is Success){
      var wrapper = (result as Success<PageDataWrapper<List<ReceiptModel>>>).data;
      pendingForDepositResult = Success(wrapper.data);
    }

    notifyListeners();
  }

  void setSearchFilter(int selectedFilterIndex) {
    dueForCollectionParams.searchType = (selectedFilterIndex + 1).toString();
  }

  void onAdvanceSearchChange(bool isAdvanceSearch) {
    dueForCollectionParams.type = isAdvanceSearch ? "2" : "1";
    if (isAdvanceSearch) {
      dueForCollectionParams.searchType = "1";
    } else {
      dueForCollectionParams.searchType = null;
    }
    fetchDueForCollections();
  }

  Future<void> fetchDueForCollections() async {
    dueForCollectionsResult = Loading();
    notifyListeners();
    print("Invoices params -> ${dueForCollectionParams.toParamsRequest()}");
    final result = await _invoicesRepo.fetchInvoicesDueForCollection(
      dueForCollectionParams,
    );

    result.when(
      success: (data) {
        print("invoices list -> ${data.length}");
      },
      failure: (e) {
        print("error -> $e");
      },
      loading: () {},
    );

    dueForCollectionsResult = result;
    notifyListeners();
  }

  void changeType(SaleDataType newType) {
    if (type == newType) return;
    type = newType;
    _fetchSalesOverview();
  }

  /// -------------------------------
  /// PROVIDER
  /// -------------------------------
  static final provider =
      ChangeNotifierProvider.autoDispose<DashBoardViewModel>((ref) {
        final repo = FlutterInjections.get<ReceiptsRepo>();
        final invoicesRepo = FlutterInjections.get<InvoicesRepo>();
        final prefs = FlutterInjections.get<PreferenceManager>();
        final vm = DashBoardViewModel(repo, prefs, invoicesRepo);
        vm.initDashBoard();
        return vm;
      });
}
