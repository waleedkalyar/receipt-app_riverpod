import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/components/app_dropdown_input.dart';
import 'package:receipt_voucher/src/ui/components/app_input_field.dart';
import 'package:receipt_voucher/src/ui/screens/create/vm/create_receipt_view_model.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class CreateReceiptPageOne extends ConsumerWidget {
  const CreateReceiptPageOne({super.key});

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
              Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Company Name",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        3.height,
                        AppDropdownInput<GeneralModel>(
                          hint: "Select Company",
                          options: vm.companies,
                          error: vm.companyNameError,
                          onChanged: (model) => vm.company = model,
                          getLabel: (GeneralModel model) => model.name,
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
                          "Location",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        3.height,
                        AppDropdownInput<GeneralModel>(
                          hint: "Select Location",
                          options: vm.locations,
                          onChanged: (model) => vm.location = model,
                          error: vm.locationError,
                          getLabel: (GeneralModel model) => model.name,
                        ),
                      ],
                    ),
                  ),
                ],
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
                          "Payment Mode",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        3.height,
                        AppDropdownInput<GeneralModel>(
                          hint: "Payment Mode",
                          options: vm.paymentTypes,
                          onChanged: vm.setPaymentType,
                          error: vm.paymentTypeError,
                          getLabel: (GeneralModel model) => model.name,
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
                          "Payment Type",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        3.height,
                        AppDropdownInput<GeneralModel>(
                          hint: "Select Type",
                          options: vm.paymentModes,
                          onChanged: (model) => vm.paymentMode = model,
                          error: vm.paymentModeError,
                          getLabel: (GeneralModel model) => model.name,
                        ),
                      ],
                    ),
                  ),
                ],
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
                          "Department",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        3.height,
                        AppDropdownInput<GeneralModel>(
                          hint: "Department",
                          options: vm.departments,
                          onChanged: (model) => vm.department = model,
                          error: vm.departmentError,
                          getLabel: (GeneralModel model) => model.name,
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
                          "Tran Ref Type",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        3.height,
                        AppDropdownInput<GeneralModel>(
                          hint: "Tran Ref. Type",
                          options: vm.referenceTypes,
                          onChanged: (model) => vm.referenceType = model,
                          error: vm.referenceTypeError,
                          getLabel: (GeneralModel model) => model.name,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              8.height,
              Text(
                "Transaction Reference Number",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              3.height,
              AppInputField(
                hintText: "Enter Transaction Reference Number",
                controller: vm.transRefNumber,
                error: vm.referenceNoError,
              ),
              8.height,
              Text(
                "Customer Code",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              3.height,
              AppInputField(
                hintText: "Enter Customer Code",
                controller: vm.customerCode,
                error: vm.customerCodeError,
                readOnly: vm.customerData != null,
                postfixIcon:
                    vm.customerData != null
                        ? Assets.iconsClosedCircle
                        : Assets.iconsArrowForwardCircled,
                postFixIconColor:
                    vm.customerData != null ? appRed : appBlueDark,
                onPostFixIconClick: () {
                  if (vm.customerData == null) {
                    vm.fetchCustomerData();
                  } else {
                    vm.clearCustomerData();
                  }
                },
              ),
              vm.chequeNoVisibility ? 8.height : 0.height,
              vm.chequeNoVisibility
                  ? Text(
                    "Cheque No.",
                    style: Theme.of(context).textTheme.bodyMedium,
                  )
                  : 0.height,
              vm.chequeNoVisibility ? 3.height : 0.height,
              AppInputField(
                hintText: "Enter Cheque No.",
                controller: vm.chequeNo,
                maxLength: 10,
                visible: vm.chequeNoVisibility,
                inputFormats: [
                  FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9 ]')),
                ],
                error: vm.chequeNoError,
              ),
              vm.ttNoVisibility ? 8.height : 0.height,
              vm.ttNoVisibility
                  ? Text(
                    "TT No.",
                    style: Theme.of(context).textTheme.bodyMedium,
                  )
                  : 0.height,
              vm.ttNoVisibility ? 3.height : 0.height,
              AppInputField(
                hintText: "Enter TT No.",
                controller: vm.ttNo,
                visible: vm.ttNoVisibility,
                maxLength: 18,
                inputFormats: [
                  FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9 ]')),
                ],
                error: vm.ttNoError,
              ),
              vm.bankTransferDateVisibility ? 8.height : 0.height,
              vm.bankTransferDateVisibility
                  ? Text(
                    "Cheque/Bank Transfer Date",
                    style: Theme.of(context).textTheme.bodyMedium,
                  )
                  : 0.height,
              vm.bankTransferDateVisibility ? 3.height : 0.height,
              AppInputField(
                hintText: "current date",
                initialValue: "12 November, 2025",
                controller: vm.bankTransferDate,
                error: vm.bankTransferDateError,
                visible: vm.bankTransferDateVisibility,
                readOnly: true,
                onClick: () {
                  pickDate(context: context, controller: vm.bankTransferDate);
                },
              ),
              8.height,
              Row(
                children: [
                  Expanded(
                    child:
                        vm.bankNameVisibility
                            ? Column(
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
                            )
                            : 0.width,
                  ),
                  vm.bankCodeVisibility || vm.bankCodeVisibility
                      ? 8.width
                      : 0.height,
                  Expanded(
                    child:
                        vm.bankCodeVisibility
                            ? Column(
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
                            )
                            : 0.width,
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
                onChanged: (model) => vm.setCurrency(model),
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
                readOnly: true,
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
                readOnly: true,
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
