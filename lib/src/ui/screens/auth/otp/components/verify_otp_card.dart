import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/components/app_filled_button.dart';
import 'package:receipt_voucher/src/ui/components/app_input_field.dart';
import 'package:receipt_voucher/src/ui/components/app_otp_field.dart';
import 'package:receipt_voucher/src/ui/dialogs/error_dialog.dart';
import 'package:receipt_voucher/src/ui/dialogs/loading_dialog.dart';
import 'package:receipt_voucher/src/ui/screens/auth/forgot/vm/forgot_viewmodel.dart';
import 'package:receipt_voucher/src/ui/screens/auth/otp/components/resend_otp_timer.dart';
import 'package:receipt_voucher/src/ui/screens/auth/otp/vm/verify_otp_viewmodel.dart';
import 'package:receipt_voucher/src/ui/screens/auth/update/update_password_screen.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class VerifyOtpCard extends ConsumerWidget {
  final String email;

  const VerifyOtpCard(this.email, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final verifyOtpVm = ref.watch(VerifyOtpViewmodel.provider);

    ref.listen<VerifyOtpViewmodel>(VerifyOtpViewmodel.provider, (
      previous,
      next,
    ) {
      final result = next.verifyOtpResult;

      // If result is null, show loading or hide based on isLoading
      if (result == null) {
        //next.isLoading ? context.showLoadingDialog() : context.hideLoadingDialog();
        return;
      }

      // Handle all states in one place
      result.when(
        loading: () => context.showLoadingDialog(),
        success: (resetToken) {
          context.hideLoadingDialog();
          Navigator.push(
            context,
            PageRouteBuilder(
              transitionDuration: const Duration(milliseconds: 400),
              reverseTransitionDuration: const Duration(milliseconds: 400),
              pageBuilder:
                  (_, animation, secondaryAnimation) =>
                  UpdatePasswordScreen(email: email, resetToken: resetToken,),
              transitionsBuilder: (
                  _,
                  animation,
                  secondaryAnimation,
                  child,
                  ) {
                // Slide from right to left
                const begin = Offset(
                  1.0,
                  0.0,
                ); // start offscreen to the right
                const end = Offset.zero; // end at original position
                const curve = Curves.easeInOut;

                final tween = Tween(
                  begin: begin,
                  end: end,
                ).chain(CurveTween(curve: curve));
                final offsetAnimation = animation.drive(tween);

                return SlideTransition(
                  position: offsetAnimation,
                  child: child,
                );
              },
            ),
          );
          verifyOtpVm.clearState();
        },
        failure: (message) {
          context.hideLoadingDialog();
          context.showErrorDialog(message);
          verifyOtpVm.clearState();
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
                "Verify OTP",
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            2.height,
            Align(
              alignment: Alignment.center,
              child: Text(
                "Enter the OTP code that we have sent on your registered email address. Once verified you will be able to update your password.",
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: appGrayDark),
                textAlign: TextAlign.center,
              ),
            ),
            20.height,
            Center(
              child: Text(
                "OTP Code",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            6.height,
            AppOtpField(
              onCompleted: (pin) {},
              pinValidValue: null,
              controller: verifyOtpVm.otpController,
            ),

            25.height,
            AppFilledButton(
              child: Text(
                "Verify Code",
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: appWhite),
              ),
              onPressed: () {
                verifyOtpVm.sendVerifyOtpRequest(email);
              },
            ),
            24.height,
            ResendOtpTimer(
              onResendTap: () {
                ref
                    .read(ForgotViewModel.provider)
                    .sendForgotPasswordRequestNoState(email);
              },
            ),
            //8.height,
          ],
        ),
      ),
    );
  }
}
