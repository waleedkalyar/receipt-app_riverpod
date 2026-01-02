import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/components/app_filled_button.dart';
import 'package:receipt_voucher/src/ui/components/app_selectable_chips.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/pending/sheet/vm/filters_view_model.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class FilterReceiptsSheet extends ConsumerWidget {
  const FilterReceiptsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var vm = ref.watch(FiltersViewModel.provider);
    return Container(
      width: double.infinity, // full parent width
      decoration: const BoxDecoration(
        color: appWhite,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // <<< WRAP CONTENT HEIGHT
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // example content
          Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("Filters", style: Theme.of(context).textTheme.bodyLarge),
                InkWell(
                  onTap: () {
                    vm.clearFilters(ref);
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Clear",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: appBlueDark,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(color: appBlueDark.withValues(alpha: 0.2), height: 24),
          4.height,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Payment Mode",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                6.height,
                AppSelectableChips<GeneralModel>(
                  items: vm.paymentModes,
                  getLabel: (model) => model.name,
                  initialSelected: [vm.selectedPaymentMode],
                  unSelectedBorderColor: appGray.withValues(alpha: 0.3),
                  selectedColor: appBlueLight,
                  selectedTextColor: appBlueDark,
                  multiple: false,
                  onSelectionChanged: (paymentMode) {
                    vm.setPaymentMode(paymentMode);
                  },
                ),
                12.height,
                Text("Date ", style: Theme.of(context).textTheme.titleMedium),
                6.height,
                Row(
                  children: [
                    InkWell(
                      customBorder: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      onTap: () {
                        pickDate(
                          context: context,
                          currentDate: vm.selectedDate ?? DateTime.now(),
                          onDateSelected: (date) {
                            vm.setDate(date);
                          },
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: appGray.withValues(alpha: 0.3),
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              Assets.iconsCalendarFilled,
                              width: 18,
                              height: 18,
                              colorFilter: ColorFilter.mode(
                                appBlueDark.withValues(alpha: 0.7),
                                BlendMode.srcIn,
                              ),
                            ),
                            6.width,
                            Text(
                              vm.selectedDate?.toReadableDate() ??
                                  "Select Date to Filter",
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: appBlack,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // 12.width,
                    // SizedBox(
                    //   width: 20,
                    //   child: Divider(
                    //     color: appBlack.withValues(alpha: 0.4),
                    //     thickness: 1,
                    //   ),
                    // ),
                    // 12.width,
                    // InkWell(
                    //   customBorder: RoundedRectangleBorder(
                    //     borderRadius: BorderRadius.circular(12),
                    //   ),
                    //   onTap: () {},
                    //   child: Container(
                    //     decoration: BoxDecoration(
                    //       border: Border.all(
                    //         color: appGray.withValues(alpha: 0.3),
                    //       ),
                    //       borderRadius: BorderRadius.circular(12),
                    //     ),
                    //     padding: EdgeInsets.symmetric(
                    //       horizontal: 16,
                    //       vertical: 8,
                    //     ),
                    //     child: Row(
                    //       children: [
                    //         SvgPicture.asset(
                    //           Assets.iconsCalendarFilled,
                    //           width: 18,
                    //           height: 18,
                    //           colorFilter: ColorFilter.mode(
                    //             appBlueDark.withValues(alpha: 0.7),
                    //             BlendMode.srcIn,
                    //           ),
                    //         ),
                    //         6.width,
                    //         Text(
                    //           "04 Nov 2025",
                    //           style: TextStyle(
                    //             fontWeight: FontWeight.w500,
                    //             color: appBlack,
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ],
            ),
          ),
          Divider(color: appBlueDark.withValues(alpha: 0.2), height: 24),
          // 4.height,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Company", style: Theme.of(context).textTheme.titleMedium),
                6.height,
                AppSelectableChips<GeneralModel>(
                  getLabel: (model) => model.name,
                  items: vm.companies,
                  initialSelected: [vm.selectedCompany],
                  unSelectedBorderColor: appGray.withValues(alpha: 0.3),
                  selectedColor: appBlueLight,
                  selectedTextColor: appBlueDark,
                  multiple: false,
                  onSelectionChanged: (company) {
                    vm.setCompany(company);
                  },
                ),
                12.height,
                Text(
                  "Locations",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                6.height,
                AppSelectableChips<GeneralModel>(
                  getLabel: (model) => model.name,
                  items: vm.locations,
                  initialSelected: [vm.selectedLocation],
                  unSelectedBorderColor: appGray.withValues(alpha: 0.3),
                  selectedColor: appBlueLight,
                  selectedTextColor: appBlueDark,
                  multiple: false,
                  onSelectionChanged: (location) {
                    vm.setLocation(location);
                  },
                ),
                32.height,
                AppFilledButton(
                  borderRadius: 12,
                  child: Text(
                    "Show Results",
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(color: appWhite),
                  ),
                  onPressed: () {
                    vm.applyFilters(ref);
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 45),

          // Add your filters here...
        ],
      ),
    );
  }

  Future<void> pickDate({
    required BuildContext context,
    required DateTime currentDate,
    required Function(DateTime) onDateSelected,
    String format = "dd MMM, yyyy",
  }) async {
    final now = currentDate;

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
      onDateSelected(picked);
    }
  }
}
