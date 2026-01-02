import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/home/components/receipts_card.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/vm/dash_board_view_model.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class ReceiptsSummeryView extends ConsumerWidget {
  const ReceiptsSummeryView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var vm = ref.watch(DashBoardViewModel.provider);
    var state = vm.receiptsCountResult;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ReceiptsCard(
          count: state != null && state.isSuccess
              ? (state as Success<ReceiptsCountModel>).data.totalReceipts ?? 0
              : 0,
          label: "Total Receipts",
          isLoading: state?.isLoading ?? false,
          iconRes: Assets.iconsDocEarsFilled,
          description:
              "The receipts you received from clients and submit them to the system.",
        ),
        12.width,
        ReceiptsCard(
          count: state != null && state.isSuccess
              ? (state as Success<ReceiptsCountModel>).data.totalDueReceipts ?? 0
              : 0,
          color: appRed,
          label: "Total Dues",
          isLoading: state?.isLoading ?? false,
          iconRes: Assets.iconsPendingFilled,
          description:
          "The receipts you received from clients and dues submit them to the system.",
        ),
      ],
    );
  }
}
