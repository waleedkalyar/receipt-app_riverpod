import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/pending/components/payment_receipt_item.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/reports/components/shimmer_payment_receipt_item.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/vm/dash_board_view_model.dart';

class PendingForDepositList extends ConsumerWidget {
  const PendingForDepositList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(DashBoardViewModel.provider);
    final state = vm.pendingForDepositResult;
    return state is Loading
        ? _buildShimmerList()
        : state is Failure
        ? _buildErrorView(
          (state as Failure).message,
          // vm,
          context,
        )
        : state is Success<List<ReceiptModel>>
        ? _buildList(ref, state.data)
        : const SizedBox.shrink();
  }

  Widget _buildShimmerList() {
    return ListView.separated(
      itemCount: 6,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) => const SizedBox(height: 4),
      itemBuilder: (_, __) => const ShimmerPaymentReceiptItem(),
    );
  }

  Widget _buildList(WidgetRef ref, List<ReceiptModel> receipts) {
    print("pending for deposit list size -> ${receipts.length}");
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: receipts.length,
      itemBuilder: (ctx, index) {
        final item = receipts[index];
        return PaymentReceiptItem(
          receipt: item, // pass actual data
        );
      },
    );
  }

  Widget _buildErrorView(
    String message,
    // ReportsViewModel vm,
    BuildContext context,
  ) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: appBlack),
          ),
          const SizedBox(height: 12),
          // AppFilledButton(
          //   color: appRed,
          //   width: 110,
          //   onPressed: vm.fetchReceipts,
          //   child: Text(
          //     "Retry",
          //     style: Theme.of(
          //       context,
          //     ).textTheme.titleMedium?.copyWith(color: appWhite),
          //   ),
          // ),
        ],
      ),
    );
  }
}
