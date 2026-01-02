import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/pending/components/payment_receipt_item.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/pending/vm/pending_view_model.dart';


class PendingReceiptList extends ConsumerWidget {
  const PendingReceiptList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(PendingViewModel.provider);

   // debugPrint("Receipts count: ${vm.receipts.length}");

    // 🔴 SAFETY: if list is empty but still loading
    if (vm.receipts.isEmpty && vm.receiptsState is Loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return RefreshIndicator(
      color: appWhite,
      backgroundColor: appBlueDark,
      onRefresh: vm.refresh,
      child: ListView.builder(
        controller: vm.scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: vm.receipts.length + (vm.hasMore ? 1 : 0),
        itemBuilder: (ctx, index) {
          if (index == vm.receipts.length) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          final item = vm.receipts[index];
          return PaymentReceiptItem(receipt: item);
        },
      ),
    );
  }
}
