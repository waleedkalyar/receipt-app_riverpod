import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/components/app_filled_button.dart';
import 'package:receipt_voucher/src/ui/components/app_input_field.dart';
import 'package:receipt_voucher/src/ui/dialogs/error_dialog.dart';
import 'package:receipt_voucher/src/ui/dialogs/loading_dialog.dart';
import 'package:receipt_voucher/src/ui/screens/auth/forgot/vm/forgot_viewmodel.dart';
import 'package:receipt_voucher/src/ui/screens/auth/otp/otp_input_screen.dart';
import 'package:receipt_voucher/src/ui/screens/auth/update/vm/update_password_viewmodel.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class UpdatePasswordCard extends ConsumerWidget {
  final String email;
  final String resetToken;

  const UpdatePasswordCard(this.email, this.resetToken, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final updatePasswordVm = ref.watch(UpdatePasswordViewmodel.provider);

    ref.listen<UpdatePasswordViewmodel>(UpdatePasswordViewmodel.provider, (
      previous,
      next,
    ) {
      final result = next.updatePasswordResult;

      // If result is null, show loading or hide based on isLoading
      if (result == null) {
        //next.isLoading ? context.showLoadingDialog() : context.hideLoadingDialog();
        return;
      }

      // Handle all states in one place
      result.when(
        loading: () => context.showLoadingDialog(),
        success: (message) {
          context.hideLoadingDialog();
          context.showSuccessDialog(
            message,
            onPressed: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
          );
          updatePasswordVm.clearState();
        },
        failure: (message) {
          context.hideLoadingDialog();
          context.showErrorDialog(message);
          updatePasswordVm.clearState();
        },
      );
    });

    return Card(
      color: appWhite,
      elevation: 0.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.center,
              child: Image.asset(
                Assets.imagesForgotPassword,
                width: 120,
                height: 120,
              ),
            ),
            6.height,
            Align(
              alignment: Alignment.center,
              child: Text(
                "Update Password",
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            2.height,
            Align(
              alignment: Alignment.center,
              child: Text(
                "Enter a new password for your account to update your password. You will be logged of and use your new password to login again.",
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: appGrayDark),
                textAlign: TextAlign.center,
              ),
            ),
            20.height,
            Text("Password", style: Theme.of(context).textTheme.bodyMedium),
            4.height,
            AppInputField(
              hintText: "Enter New password",
              isPassword: true,
              controller: updatePasswordVm.passwordController,
              error: updatePasswordVm.passwordError,
            ),
            16.height,
            Text(
              "Confirm Password",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            4.height,
            AppInputField(
              hintText: "Confirm New password",
              isPassword: true,
              controller: updatePasswordVm.confirmPasswordController,
              error: updatePasswordVm.confirmPasswordError,
            ),

            25.height,
            AppFilledButton(
              child: Text(
                "Update Password",
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: appWhite),
              ),
              onPressed: () {
                updatePasswordVm.updatePassword(email, resetToken);
              },
            ),
            //8.height,
          ],
        ),
      ),
    );
  }
}
