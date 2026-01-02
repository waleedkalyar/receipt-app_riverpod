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
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class ForgotPasswordCard extends ConsumerWidget {
  const ForgotPasswordCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final forgotVm = ref.watch(ForgotViewModel.provider);

    ref.listen<ForgotViewModel>(ForgotViewModel.provider, (previous, next) {
      final result = next.forgotPasswordResult;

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
          Navigator.push(
            context,
            PageRouteBuilder(
              transitionDuration: const Duration(milliseconds: 400),
              reverseTransitionDuration: const Duration(
                milliseconds: 400,
              ),
              pageBuilder:
                  (_, animation, secondaryAnimation) => OtpInputScreen(
                email: forgotVm.emailController.text,
              ),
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
          next.clearForgotPasswordResult();
        },
        failure: (message) {
          context.hideLoadingDialog();
          context.showErrorDialog(message);
          next.clearForgotPasswordResult();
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
                "Forgot Password?",
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            2.height,
            Align(
              alignment: Alignment.center,
              child: Text(
                "Enter The email Address with your account and we’ll send an Email With Confirmation to reset your password.",
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: appGrayDark),
                textAlign: TextAlign.center,
              ),
            ),
            20.height,
            Text("Email", style: Theme.of(context).textTheme.bodyMedium),
            4.height,
            AppInputField(
              hintText: "Enter Your Email ID",
              controller: forgotVm.emailController,
              error: forgotVm.emailError,
            ),

            25.height,
            AppFilledButton(
              child: Text(
                "Send",
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: appWhite),
              ),
              onPressed: () {
                forgotVm.sendForgotPasswordRequest();


              },
            ),
            //8.height,
          ],
        ),
      ),
    );
  }
}
