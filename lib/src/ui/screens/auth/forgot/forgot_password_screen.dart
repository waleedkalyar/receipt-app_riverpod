import 'package:flutter/material.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/screens/auth/forgot/components/forgot_app_bar.dart';
import 'package:receipt_voucher/src/ui/screens/auth/forgot/components/forgot_password_card.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackground,
      appBar: ForgotAppBar(
        title: "Forgot Password",
        onBackPressed: () => Navigator.of(context).pop(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [const SizedBox(height: 40), ForgotPasswordCard()],
            ),
          ),
        ),
      ),
    );
  }
}
