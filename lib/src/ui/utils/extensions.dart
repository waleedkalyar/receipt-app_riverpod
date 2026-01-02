import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';

extension EmptySpace on num {
  SizedBox get height => SizedBox(height: toDouble());

  SizedBox get width => SizedBox(width: toDouble());
}

extension AppPadding on num {
  EdgeInsets get horizontalPadding =>
      EdgeInsets.symmetric(horizontal: toDouble());

  EdgeInsets get verticalPadding => EdgeInsets.symmetric(vertical: toDouble());

  EdgeInsets get allPadding => EdgeInsets.all(toDouble());
}

extension DivideSpace on num {
  Divider get heightDivide => Divider(height: toDouble());
}

extension DialogExtension on BuildContext {
  showMyModelBottomSheet({
    required Widget bottomSheet,
    bool dismissible = false,
    Color backgroundColor = appWhite,
    useSafeArea = false,
  }) {
    showModalBottomSheet(
      context: this,
      builder: (context) => bottomSheet,
      isScrollControlled: true,
      backgroundColor: backgroundColor,
      isDismissible: dismissible,
      useSafeArea: useSafeArea,
      transitionAnimationController: AnimationController(
        vsync: Navigator.of(this),
        duration: const Duration(milliseconds: 300),
      ),
      anchorPoint: const Offset(0, 0),
    );
  }

  showMyModelBottomSheetWithHeight({
    required Widget bottomSheet,
    bool dismissible = false,
    Color backgroundColor = appWhite,
    double height = 1.0,
    useSafeArea = false,
  }) {
    showModalBottomSheet(
      context: this,
      builder:
          (context) =>
              FractionallySizedBox(heightFactor: height, child: bottomSheet),
      isScrollControlled: true,
      backgroundColor: backgroundColor,
      isDismissible: dismissible,
      useSafeArea: useSafeArea,
      transitionAnimationController: AnimationController(
        vsync: Navigator.of(this),
        duration: const Duration(milliseconds: 300),
      ),
      anchorPoint: const Offset(0, 0),
    );
  }


  showMyWrappedModelBottomSheetWithHeight({
    required Widget bottomSheet,
    bool dismissible = false,
    Color backgroundColor = appWhite,
    double? height,
    bool useSafeArea = false,
  }) {
    showModalBottomSheet(
      context: this,
      isScrollControlled: true,
      backgroundColor: backgroundColor,
      isDismissible: dismissible,
      useSafeArea: useSafeArea,
      builder: (context) {
        return height != null
            ? FractionallySizedBox(
          heightFactor: height,
          widthFactor: 1,
          child: bottomSheet,
        )
            : bottomSheet; // <-- wrap content when height is null
      },
    );
  }


}



extension DateTimeFormatting on String {
  /// Converts "2025-11-27 10:17:37" → "27 Nov 2025"
  String toReadableDate() {
    try {
      final date = DateFormat("yyyy-MM-dd HH:mm:ss").parse(this, true).toLocal();
      return DateFormat("dd MMM, yyyy").format(date);
    } catch (_) {
      return this; // fallback
    }
  }

  String toPrintableDate(){
    try {
      final date = DateFormat("yyyy-MM-dd HH:mm:ss").parse(this, true).toLocal();
      return DateFormat("dd-MM-yyyy").format(date);
    } catch (_) {
      return this; // fallback
    }
  }

  String formatAmount2Decimals() {
    if ( trim().isEmpty) {
      return "0.00";
    }

    final cleaned = replaceAll(',', '').trim();

    final value = double.tryParse(cleaned);
    if (value == null) {
      return "0.00";
    }

    return value.toStringAsFixed(2);
  }

  String toServerDateFromReadable(){
    try {
      final date = DateFormat("dd MMM, yyyy").parse(this, true).toLocal();
      return DateFormat("yyyy-MM-dd").format(date);
    } catch (_) {
      return this; // fallback
    }
  }

  /// Converts "2025-11-27 10:17:37" → "10:17 AM"
  String toReadableTime() {
    try {
      final date = DateFormat("yyyy-MM-dd HH:mm:ss").parse(this, true).toLocal();
      return DateFormat("hh:mm a").format(date);
    } catch (_) {
      return this;
    }
  }

  DateTime toDateTimeFromReadableDate(){
    try {
      return DateFormat("dd MMM, yyyy").parse(this);
    } catch (_) {
      return DateTime.now();//fallback current date
    }
  }
}


extension DateTimeFormatExtension on DateTime {
  /// Converts "2025-11-27 10:17:37" → "27 Nov, 2025"
  String toReadableDate() {
    try {
      return DateFormat("dd MMM, yyyy").format(this);
    } catch (_) {
      return ""; // fallback
    }
  }


}


extension StateExtension on String {
    toStatusColor() => switch (this) {

      "0" => appYellow, //Pending
      "1" => appGreen, //
      "2" => appBlueDark,
      "3" => appGreen,
      _ => appYellow,
    };
}


extension  StringExtension on String? {
   isNullOrEmpty() => this == null || this!.isEmpty;
}