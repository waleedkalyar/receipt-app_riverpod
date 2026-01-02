import 'package:flutter/material.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/screens/auth/forgot/components/forgot_app_bar.dart';
import 'package:receipt_voucher/src/ui/screens/auth/forgot/components/forgot_password_card.dart';
import 'package:receipt_voucher/src/ui/screens/auth/otp/components/verify_otp_card.dart';

class OtpInputScreen extends StatelessWidget {
  final String email;
  const OtpInputScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackground,
      appBar: ForgotAppBar(
        title: "Verify OTP",
        onBackPressed: () => Navigator.of(context).pop(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [const SizedBox(height: 40), VerifyOtpCard(email)],
            ),
          ),
        ),
      ),
    );
  }
}
