import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipt_voucher/src/app/views/receipt_voucher_app_view.dart';
import 'package:receipt_voucher/src/di/repos_injection.dart';

class ReceiptVoucherApp extends ConsumerWidget {
  const ReceiptVoucherApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ReposInjection(child: ProviderScope(child: ReceiptVoucherAppView()));
  }
}
