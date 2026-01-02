import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/components/app_filled_button.dart';
import 'package:receipt_voucher/src/ui/components/app_search_filter_field.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/pending/sheet/filter_receipts_sheet.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/reports/components/reports_receipt_list.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/reports/vm/applied_filter_notifier.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/reports/vm/reports_view_model.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

import 'components/reports_action_view.dart';
import 'components/shimmer_payment_receipt_item.dart';

class ReportsPage extends ConsumerStatefulWidget {
  const ReportsPage( {super.key});

  @override
  ConsumerState<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends ConsumerState<ReportsPage> {
  late final ReportsViewModel vm;

  @override
  void initState() {
    super.initState();
    vm = ref.read(ReportsViewModel.provider);
    // Initial fetch
    vm.fetchReceipts();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(ReportsViewModel.provider).receiptsState;

    // ✅ Listen to appliedFiltersProvider safely inside build
    ref.listen<FilterParamsModel?>(appliedFiltersProvider, (prev, next) {
      if (next != null) {
        vm.filterParams = next;
        vm.fetchReceipts();
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
               ReportsActionView(),
              12.height,
              AppSearchFilterField(
                controller: vm.searchController,
                onFilterClick: () {
                  context.showMyWrappedModelBottomSheetWithHeight(
                    bottomSheet: const FilterReceiptsSheet(),
                    dismissible: true,
                  );
                },
              ),
              16.height,
              Expanded(
                child: _buildStateWidget(state, context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStateWidget(dynamic state, BuildContext context) {
    if (state is Loading) return _buildShimmerList();
    if (state is Failure) return _buildErrorView(state.message, context);
    if (state is Success<List<ReceiptModel>>) return const ReportsReceiptList();
    return const SizedBox.shrink();
  }

  Widget _buildShimmerList() {
    return ListView.separated(
      itemCount: 6,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) => const SizedBox(height: 4),
      itemBuilder: (_, __) => const ShimmerPaymentReceiptItem(),
    );
  }

  Widget _buildErrorView(String message, BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: appBlack),
          ),
          const SizedBox(height: 12),
          AppFilledButton(
            color: appRed,
            width: 110,
            onPressed: vm.fetchReceipts,
            child: Text(
              "Retry",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(color: appWhite),
            ),
          ),
        ],
      ),
    );
  }
}

