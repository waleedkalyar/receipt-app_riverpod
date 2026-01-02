import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/components/app_dropdown_input.dart';
import 'package:receipt_voucher/src/ui/components/app_filled_button.dart';
import 'package:receipt_voucher/src/ui/components/app_input_field.dart';
import 'package:receipt_voucher/src/ui/dialogs/error_dialog.dart';
import 'package:receipt_voucher/src/ui/dialogs/loading_dialog.dart';
import 'package:receipt_voucher/src/ui/screens/create/components/documents_display_view.dart';
import 'package:receipt_voucher/src/ui/screens/detail/receipt_detail_screen.dart';
import 'package:receipt_voucher/src/ui/screens/detail/sheet/vm/update_state_view_model.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class UpdateOrderStatusBottomSheet extends ConsumerWidget {
  final String orderId;

  const UpdateOrderStatusBottomSheet({super.key, required this.orderId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var vm = ref.watch(UpdateStateViewModel.provider);

    ref.listen<UpdateStateViewModel>(UpdateStateViewModel.provider, (
      previous,
      next,
    ) {
      final result = next.updateStatusResult;
      // If result is null, show loading or hide based on isLoading
      if (result == null) {
        //next.isLoading ? context.showLoadingDialog() : context.hideLoadingDialog();
        return;
      }

      // Handle all states in one place
      result.when(
        loading: () => context.showLoadingDialog(),
        success: (user) {
          context.hideLoadingDialog();
          context.showSuccessDialog(
            "Status updated successfully",
            onPressed: () {
              Navigator.popUntil(
                context,
                (route) => route.settings.name == ReceiptDetailScreen.route,
              );
            },
          );
        },
        failure: (message) {
          context.hideLoadingDialog();
          context.showErrorDialog(message);
        },
      );
    });

    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 12,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // 👈 COLLAPSED / WRAP CONTENT
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// ───── Top Knob ─────
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),

          const SizedBox(height: 12),

          /// ───── Title ─────
          Center(
            child: Text(
              "Update Status",
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),

          const SizedBox(height: 8),

          /// ───── Order ID ─────
          Center(
            child: Text(
              "Receipt Number: $orderId",
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: Colors.grey),
            ),
          ),

          const SizedBox(height: 16),

          /// ───── Status Dropdown ─────
          12.height,
          Text("Status", style: Theme.of(context).textTheme.bodyMedium),
          3.height,
          AppDropdownInput<GeneralModel>(
            hint: "Select Status",
            options: vm.receiptStatuses,
            getLabel: (GeneralModel value) => value.name,
            error: vm.statusError,
            onChanged: (value) {
              vm.selectedStatus = value;
            },
          ),
          12.height,

          /// ───── Documents Section ─────
          DocumentsDisplayView(
            onDocumentsUpdated: (docPaths) {
              vm.updateDocuments(docPaths);
            },
          ),

          const SizedBox(height: 12),

          /// ───── Feedback Field ─────
          Text("Feedback", style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 4),

          AppInputField(
            hintText: "Enter feedback (optional)",
            controller: vm.feedbackController,
            maxLines: 4,
            minLines: 3,
          ),

          const SizedBox(height: 16),

          /// ───── Update Button ─────
          AppFilledButton(
            onPressed: () {
              vm.updateStatus(orderId);
            },
            child: Text(
              "Update",
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: appWhite),
            ),
          ),
          16.height,
        ],
      ),
    );
  }
}
