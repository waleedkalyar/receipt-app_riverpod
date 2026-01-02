import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/components/app_dropdown_input.dart';
import 'package:receipt_voucher/src/ui/components/app_input_field.dart';
import 'package:receipt_voucher/src/ui/screens/create/vm/create_receipt_view_model.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class CreateReceiptPageTwo extends ConsumerWidget {
  const CreateReceiptPageTwo({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(CreateReceiptViewModel.provider);
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              12.height,
              Text("TT No.", style: Theme.of(context).textTheme.bodyMedium),
              3.height,
              AppInputField(
                hintText: "Enter TT No.",
                controller: vm.ttNo,
                maxLength: 18,
                inputFormats: [
                  FilteringTextInputFormatter.allow(
                    RegExp(r'[a-zA-Z0-9 ]'),
                  ),
                ],
                error: vm.ttNoError,
              ),
              8.height,
              Text(
                "Cheque/Bank Transfer Date",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              3.height,
              AppInputField(
                hintText: "current date",
                initialValue: "12 November, 2025",
                controller: vm.bankTransferDate,
                error: vm.bankTransferDateError,
                readOnly: true,
                onClick: () {
                  pickDate(context: context, controller: vm.bankTransferDate);
                },
              ),
              8.height,
              Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Bank Name",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        3.height,
                        AppInputField(
                          hintText: "Bank Name",
                          controller: vm.bankName,
                          error: vm.bankNameError,
                        ),
                      ],
                    ),
                  ),
                  8.width,
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Bank Account No.",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        3.height,
                        AppInputField(
                          hintText: "Bank Account No.",
                          controller: vm.bankCode,
                          error: vm.bankCodeError,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              8.height,
              Text("Amount", style: Theme.of(context).textTheme.bodyMedium),
              3.height,
              AppInputField(
                hintText: "Amount",
                inputType: TextInputType.number,
                controller: vm.amount,
                error: vm.amountError,
              ),
              8.height,
              Text(
                "Currency Key",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              3.height,
              AppDropdownInput<GeneralModel>(
                hint: "Currency Key",
                options: vm.currencies,
                error: vm.currencyError,
                onChanged: (model) => vm.currencyKey = model,
                getLabel: (GeneralModel model) => model.name,
              ),
              8.height,
              Text(
                "Amount in Words (English)",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              3.height,
              AppInputField(
                hintText: "Amount in Words (English)",
                inputType: TextInputType.multiline,
                minLines: 2,
                maxLines: 2,
                controller: vm.amountInEnglish,
                error: vm.amountInEnglishError,
              ),
              8.height,
              Text(
                "Amount in Words (Arabic)",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              3.height,
              AppInputField(
                hintText: "Amount in Words (Arabic)",
                inputType: TextInputType.multiline,
                minLines: 2,
                maxLines: 2,
                controller: vm.amountInArabic,
                error: vm.amountInArabicError,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> pickDate({
    required BuildContext context,
    required TextEditingController controller,
    String format = "dd MMM, yyyy",
  }) async {
    final now = controller.text.toDateTimeFromReadableDate();

    final picked = await showDatePicker(
      context: context,
      helpText: "Select Bank Transfer Date",
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      initialDate: now,
      firstDate: DateTime.now().subtract(const Duration(days: 7)),
      lastDate: DateTime.now().add(const Duration(days: 90)),

      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: appBlue, // Header background color
              onPrimary: Colors.white, // Header text color
              secondary: appBlueDark, // Used for selection / highlights
              onSurface: Colors.black, // Default text color
            ),

            datePickerTheme: DatePickerThemeData(
              backgroundColor: Colors.white,

              // Rounded calendar dialog
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              // Title (Month-Year) text style
              headerHeadlineStyle: Theme.of(context).textTheme.headlineSmall,
              dividerColor: appGray,
              // Selected Day Shape & Colors
              dayStyle: Theme.of(context).textTheme.bodyMedium,
              todayBackgroundColor: WidgetStatePropertyAll(
                appBlue.withValues(alpha: 0.1),
              ),
              todayForegroundColor: WidgetStatePropertyAll(appBlueDark),
              rangePickerHeaderHeadlineStyle:
                  Theme.of(context).textTheme.headlineSmall,
              // OK / CANCEL button color
              confirmButtonStyle: ButtonStyle(
                foregroundColor: WidgetStateProperty.all(appBlueDark),
              ),
            ),

            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: appBlueDark, // OK / Cancel button color
              ),
            ),
            dialogTheme: DialogThemeData(backgroundColor: Colors.white),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      controller.text = _formatDate(picked, format);
    }
  }

  String _formatDate(DateTime date, String format) {
    // Requires intl package
    return DateFormat(format).format(date);
  }
}
