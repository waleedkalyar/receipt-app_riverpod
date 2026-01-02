import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/components/app_filled_button.dart';
import 'package:receipt_voucher/src/ui/screens/invoices/components/invoice_list_tile.dart';
import 'package:receipt_voucher/src/ui/screens/invoices/vm/invoices_view_model.dart';

import '../detail/components/receipt_detail_header.dart';

class InvoicesListScreen extends ConsumerWidget {
  static const String route = "invoice_list";

  const InvoicesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var vm = ref.watch(InvoicesViewModel.provider);
    var state = vm.invoicesResult;
    return Scaffold(
      appBar: ReceiptDetailHeader(title: "Invoices"),
      body:
          state is Loading
              ? const Center(
                child: CircularProgressIndicator(color: appBlueDark, strokeWidth: 3, backgroundColor: appWhite,),
              )
              : state is Failure
              ? _buildErrorView((state as Failure).message, vm, context)
              : state is Success<List<InvoiceDetailModel>>
              ? _buildList(ref, vm, (state).data)
              : const SizedBox.shrink(),
    );
  }

  Widget _buildList(
    WidgetRef ref,
    InvoicesViewModel vm,
    List<InvoiceDetailModel> invoices,
  ) {
    return RefreshIndicator(
      color: appWhite,
      backgroundColor: appBlueDark,
      onRefresh: () async => vm.fetchInvoices(),
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: invoices.length,
        itemBuilder: (ctx, index) {
          final item = invoices[index];
          return InvoiceListTile(
            invoice: item, // pass actual data
            onTap: () {
              // navigate to detail screen
            },
          );
        },
      ),
    );
  }

  Widget _buildErrorView(
    String message,
    InvoicesViewModel vm,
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
            width: 110,
            onPressed: vm.fetchInvoices,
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
