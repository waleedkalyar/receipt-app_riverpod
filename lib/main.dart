import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:receipt_voucher/src/app/receipt_voucher_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Preferences.getInstance().init();
  runApp(const ReceiptVoucherApp());
}
