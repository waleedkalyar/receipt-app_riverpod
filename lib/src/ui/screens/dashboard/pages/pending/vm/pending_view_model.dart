import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_injections/flutter_injections.dart';
import 'package:flutter_riverpod/legacy.dart';

class PendingViewModel extends ChangeNotifier {
  final ReceiptsRepo _repo;
  final PreferenceManager _prefs;

  PendingViewModel(this._repo, this._prefs) {
    _initSearchListener();
    scrollController.addListener(_onScroll);
  }

  /// ----------------------------------
  /// CONTROLLERS
  /// ----------------------------------
  final TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  /// ----------------------------------
  /// STATE
  /// ----------------------------------
  UIResult<List<ReceiptModel>> receiptsState = const Loading();

  final List<ReceiptModel> _receipts = [];
  List<ReceiptModel> _searchedReceipts = [];

  PageModel? _currentPage;

  bool _isFetching = false;
  bool _hasMore = true;

  bool get hasMore => _hasMore;

  List<ReceiptModel> get receipts => _searchedReceipts;

  late FilterParamsModel filterParams = FilterParamsModel.defaultParams(
    _prefs.getUser()?.userId ?? '0',
    isFromPending: true
  );



  /// ----------------------------------
  /// SCROLL PAGINATION
  /// ----------------------------------
  void _onScroll() {
    if (!scrollController.hasClients) return;

    final position = scrollController.position;
    const threshold = 200.0;

    if (position.pixels >= position.maxScrollExtent - threshold) {
      fetchReceipts(loadMore: true);
    }
  }

  /// ----------------------------------
  /// SEARCH
  /// ----------------------------------
  void _initSearchListener() {
    searchController.addListener(() {
      final query = searchController.text.trim().toLowerCase();

      if (query.isEmpty) {
        _searchedReceipts = List.from(_receipts);
      } else {
        _searchedReceipts =
            _receipts.where((r) {
              return r.paymentCategoryType?.toLowerCase().contains(query) ??
                  false;
            }).toList();
      }

      notifyListeners();
    });
  }

  /// ----------------------------------
  /// FETCH RECEIPTS
  /// ----------------------------------
  Future<void> fetchReceipts({bool loadMore = false}) async {
    if (_isFetching) return;
    if (loadMore && !_hasMore) return;

    _isFetching = true;

    if (!loadMore) {
      receiptsState = const Loading();
      notifyListeners();
    }

    final nextPage =
    loadMore
        ? (_currentPage?.hasNextPage ?? false)
        ? _currentPage!.page + 1
        : _currentPage?.page ?? 1
        : 1;

    filterParams = filterParams.copyWith(
      page: nextPage.toString(),
      status: "0"
    );

    final result = await _repo.fetchReceiptListWithFilter(filterParams);

    switch (result) {
      case Success<PageDataWrapper<List<ReceiptModel>>>(data: final wrapper):
        if (!loadMore) {
          _receipts
            ..clear()
            ..addAll(wrapper.data);
        } else {
          _receipts.addAll(wrapper.data);
        }

        /// IMPORTANT: sync searched list
        _searchedReceipts = List.from(_receipts);

        _currentPage = wrapper.page;
        _hasMore = wrapper.page?.hasNextPage ?? false;

        receiptsState = Success(_receipts);
        break;

      case Failure(message: final msg):
        receiptsState = Failure(msg);
        break;

      default:
        break;
    }

    _isFetching = false;
    notifyListeners();
  }

  /// ----------------------------------
  /// REFRESH
  /// ----------------------------------
  Future<void> refresh() async {
    _currentPage = null;
    _hasMore = true;

    _receipts.clear();
    _searchedReceipts.clear();

    filterParams = FilterParamsModel.defaultParams(
      _prefs.getUser()?.userId ?? '0',
      isFromPending: true

    );

    await fetchReceipts();
  }

  /// ----------------------------------
  /// CLEANUP
  /// ----------------------------------
  @override
  void dispose() {
    searchController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  /// ----------------------------------
  /// PROVIDER (PURE!)
  /// ----------------------------------
  static final provider = ChangeNotifierProvider<PendingViewModel>((ref) {
    final repo = FlutterInjections.get<ReceiptsRepo>();
    final prefs = FlutterInjections.get<PreferenceManager>();

    return PendingViewModel(repo, prefs);
  });
}
