import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/services/sunmi_printer_service.dart';
import 'package:receipt_voucher/src/ui/components/app_filled_button.dart';
import 'package:receipt_voucher/src/ui/components/app_input_field.dart';
import 'package:receipt_voucher/src/ui/dialogs/error_dialog.dart';
import 'package:receipt_voucher/src/ui/dialogs/loading_dialog.dart';
import 'package:receipt_voucher/src/ui/screens/auth/forgot/forgot_password_screen.dart';
import 'package:receipt_voucher/src/ui/screens/auth/login/vm/login_viewmodel.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/dashboard_screen.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class AnimatedLoginCard extends ConsumerStatefulWidget {
  const AnimatedLoginCard({super.key});

  @override
  ConsumerState<AnimatedLoginCard> createState() => _AnimatedLoginCardState();
}

class _AnimatedLoginCardState extends ConsumerState<AnimatedLoginCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.55), // start slightly below
      end: Offset.zero, // come to final position
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutQuart));

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    // Start animation after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loginVm = ref.watch(LoginViewModel.provider);

    ref.listen<LoginViewModel>(LoginViewModel.provider, (previous, next) {
      final result = next.loginResult;

      // If result is null, show loading or hide based on isLoading
      if (result == null) {
        //next.isLoading ? context.showLoadingDialog() : context.hideLoadingDialog();
        return;
      }

      // Handle all states in one place
      result.when(
        loading: () => context.showLoadingDialog(),
        success: (user) {
          context.hideLoadingDialog();
          Navigator.pushReplacementNamed(context, DashboardScreen.route);
        },
        failure: (message) {
          context.hideLoadingDialog();
          context.showErrorDialog(message);
        },
      );
    });


    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Stack(
          alignment: Alignment.topCenter,
          clipBehavior: Clip.none,
          children: [
            Card(
              color: appWhite,
              elevation: 0.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 20.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    8.height,
                    Text(
                      "Email/Employee ID",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    4.height,
                    AppInputField(
                      hintText: "Enter Your Email or Employee ID",
                      controller: loginVm.emailController,
                      error: loginVm.emailError,
                    ),
                    16.height,
                    Text(
                      "Password",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    4.height,
                    AppInputField(
                      hintText: "Enter Your Password",
                      isPassword: true,
                      postFixIconColor: appBlueDark,
                      controller: loginVm.passwordController,
                      error: loginVm.passwordError,
                    ),
                    4.height,
                    Align(
                      alignment: Alignment.centerRight,
                      child: InkWell(
                        customBorder: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            PageRouteBuilder(
                              transitionDuration: const Duration(
                                milliseconds: 400,
                              ),
                              reverseTransitionDuration: const Duration(
                                milliseconds: 400,
                              ),
                              pageBuilder:
                                  (_, animation, secondaryAnimation) =>
                                      const ForgotPasswordScreen(),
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
                                const end =
                                    Offset.zero; // end at original position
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
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Text(
                            "Forgot Password?",
                            textAlign: TextAlign.end,
                            style: Theme.of(
                              context,
                            ).textTheme.titleMedium?.copyWith(color: appBlue),
                          ),
                        ),
                      ),
                    ),
                    30.height,
                    AppFilledButton(
                      child: Text(
                        "Log In",
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(color: appWhite),
                      ),
                      onPressed: () async{
                       // Navigator.pushNamed(context, DashboardScreen.route);
                        loginVm.login();
                       // var printer = SumniPrinterService();
                       // printer.initPrinter();
                       // printer.printBillDummy();
                      },
                    ),
                    // 8.height,
                  ],
                ),
              ),
            ),
            Positioned(
              top: -16,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: appWhite,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: appBlue, width: 1.5),
                ),
                child: Text(
                  "Voucher Receipt",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: appBlue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
