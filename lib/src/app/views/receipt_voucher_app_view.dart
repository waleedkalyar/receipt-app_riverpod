import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:receipt_voucher/src/app/res/theme.dart';
import 'package:receipt_voucher/src/app/vm/app_view_model.dart';
import 'package:receipt_voucher/src/ui/screens/auth/login/login_screen.dart';
import 'package:receipt_voucher/src/ui/screens/create/create_receipt_screen.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/dashboard_screen.dart';
import 'package:receipt_voucher/src/ui/screens/detail/receipt_detail_screen.dart';
import 'package:receipt_voucher/src/ui/screens/splash/splash_screen.dart';

import '../../ui/screens/invoices/invoices_list_screen.dart';

class ReceiptVoucherAppView extends ConsumerWidget {
  const ReceiptVoucherAppView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var vm = ref.watch(AppViewModel.provider);
    return AdaptiveTheme(
      light: appLightTheme,
      initial: AdaptiveThemeMode.light,
      builder:
          (theme, darkTheme) => MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: theme,
            home: SplashScreen(),
            initialRoute:
                vm.isAuthenticated ? DashboardScreen.route : SplashScreen.route,
            routes: {
              SplashScreen.route: (context) => SplashScreen(),
              LoginScreen.route: (context) => LoginScreen(),
              DashboardScreen.route: (context) => DashboardScreen(),
              CreateReceiptScreen.route: (context) => CreateReceiptScreen(),
              ReceiptDetailScreen.route: (context) => ReceiptDetailScreen(),
              InvoicesListScreen.route: (context) => InvoicesListScreen(),
            },
          ),
    );
  }
}
