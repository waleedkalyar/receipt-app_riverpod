import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/components/app_filled_button.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/home/components/shimmer_invoice_item.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/vm/dash_board_view_model.dart';
import 'package:receipt_voucher/src/ui/screens/invoices/invoices_list_screen.dart';

import 'invoices_list_item.dart';

class InvoicesList extends ConsumerWidget {
  const InvoicesList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(DashBoardViewModel.provider);
    final state = vm.dueForCollectionsResult;
    return state is Loading
        ? _buildInvoiceShimmerList()
        : state is Failure
        ? _buildInvoiceErrorView((state as Failure).message, vm, context)
        : state is Success<List<InvoiceModel>>
        ? _buildInvoiceList(ref, state.data ?? [])
        : const SizedBox.shrink();
  }

  Widget _buildInvoiceShimmerList() {
    return ListView.separated(
      itemCount: 6,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: 8),
      separatorBuilder: (_, __) => const SizedBox(height: 6),
      itemBuilder: (_, __) => const ShimmerInvoiceItem(),
    );
  }

  Widget _buildInvoiceList(WidgetRef ref, List<InvoiceModel> invoices) {
    //return InvoiceListItem(invoice: invoices.first, onViewInvoices: () {});
    // return Column(
    //   children: invoices.map((invoice) {
    //     return InvoiceListItem(invoice: invoice, onViewInvoices: () {});
    //   }).toList(),
    // );

    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: invoices.length,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        final invoice = invoices[index];

        return InvoiceListItem(
          invoice: invoice,
          onViewInvoices: () {
            Navigator.of(
              context,
            ).pushNamed(InvoicesListScreen.route, arguments: invoice.payerCode);
          },
        );
      },
    );
  }

  Widget _buildInvoiceErrorView(
    String message,
    DashBoardViewModel vm,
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
          AppFilledButton(
            color: appRed,
            width: 120,
            onPressed: vm.fetchDueForCollections,
            child: Text(
              "Retry",
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: appWhite),
            ),
          ),
        ],
      ),
    );
  }
}
