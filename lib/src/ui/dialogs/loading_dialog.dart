import 'package:flutter/material.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';

extension LoadingDialogExtension on BuildContext {
  static bool _isDialogShowing = false;

  /// Show loading dialog safely
  void showLoadingDialog({String? message}) {
    if (_isDialogShowing) return; // already showing

    _isDialogShowing = true;

    showDialog(
      context: this,
      barrierDismissible: false,
      barrierColor: Colors.black54,
      builder: (_) => const _LoadingDialog(),
    ).then((_) {
      // When the dialog is dismissed manually
      _isDialogShowing = false;
    });
  }

  /// Hide loading dialog safely
  void hideLoadingDialog() {
    if (_isDialogShowing) {
      _isDialogShowing = false;
      Navigator.of(this, rootNavigator: true).pop();
    }
  }
}

class _LoadingDialog extends StatelessWidget {
  const _LoadingDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 100,
        height: 100,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: appWhite,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Center(
          child: SizedBox(
            width: 32,
            height: 32,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: appBlueDark,
            ),
          ),
        ),
      ),
    );
  }
}
