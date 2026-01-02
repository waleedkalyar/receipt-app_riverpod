import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';

class AppOtpField extends StatelessWidget {
  final Function(String pinCode) onCompleted;
  final String? pinValidValue;
  final TextEditingController? controller;

  const AppOtpField({
    super.key,
    required this.onCompleted,
    this.pinValidValue,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: Theme.of(context).textTheme.bodyMedium,
      decoration: BoxDecoration(
        border: Border.all(color: appBlueDark.withValues(alpha: 0.2)),
        borderRadius: BorderRadius.circular(20),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: appBlueDark),
      borderRadius: BorderRadius.circular(20),
    );

    final errorPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: appRed),
      color: appRed.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(20),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration?.copyWith(
        color: appBlueDark.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
    );

    return Center(
      child: Pinput(
        defaultPinTheme: defaultPinTheme,
        focusedPinTheme: focusedPinTheme,
        submittedPinTheme: submittedPinTheme,
        errorPinTheme: errorPinTheme,
        controller: controller,
        errorTextStyle: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: appRed),
        length: 6,
        validator: (s) {
          if (pinValidValue == null) return null;
          return s == pinValidValue
              ? null
              : 'Pin is incorrect, please try again';
        },
        pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
        showCursor: true,
        onCompleted: (pin) => onCompleted,
      ),
    );
  }
}
