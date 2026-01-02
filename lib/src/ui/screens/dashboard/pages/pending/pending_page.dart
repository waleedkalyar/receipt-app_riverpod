import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/components/app_filled_button.dart';
import 'package:receipt_voucher/src/ui/components/app_search_filter_field.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/pending/components/pending_receipt_list.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/pending/sheet/filter_receipts_sheet.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/pending/vm/pending_view_model.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/reports/components/reports_receipt_list.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/reports/components/shimmer_payment_receipt_item.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/reports/vm/applied_filter_notifier.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/reports/vm/reports_view_model.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

import 'components/pending_action_view.dart';

class PendingPage extends ConsumerStatefulWidget {
  const PendingPage({super.key});

  @override
  ConsumerState<PendingPage> createState() => _PendingPageState();
}

class _PendingPageState extends ConsumerState<PendingPage> {
  late final PendingViewModel vm;

  @override
  void initState() {
    super.initState();
    vm = ref.read(PendingViewModel.provider);

    // ✅ Defer initial fetch until after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      vm.fetchReceipts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(PendingViewModel.provider).receiptsState;

    // ✅ LISTEN in build, MUTATE asynchronously
    ref.listen<FilterParamsModel?>(appliedFiltersProvider, (prev, next) {
      if (next != null) {
        Future.microtask(() {
         // print("Filter applied next -> ${next.toParamRequest()}");
        vm.filterParams = next;
        //print("Filter applied -> ${vm.filterParams.toParamRequest()}");
          vm.fetchReceipts();
        });
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              const PendingActionView(),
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
    if (state is Success<List<ReceiptModel>>) return const PendingReceiptList();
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
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: appBlack),
          ),
          const SizedBox(height: 12),
          AppFilledButton(
            color: appRed,
            width: 110,
            onPressed: vm.fetchReceipts,
            child: Text(
              "Retry",
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(color: appWhite),
            ),
          ),
        ],
      ),
    );
  }
}


