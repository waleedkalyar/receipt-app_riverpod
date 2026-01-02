import 'package:flutter/material.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';

extension DialogExtensions on BuildContext {
  // Static flag to prevent multiple dialogs
  static bool _isErrorDialogShowing = false;

  /// Show error/failure dialog centered
  void showErrorDialog(String message) {
    if (_isErrorDialogShowing) return;

    _isErrorDialogShowing = true;

    showDialog(
      context: this,
      barrierDismissible: true,
      barrierColor: Colors.black54,
      builder: (_) => Center(child: _ErrorDialogContent(message: message)),
    ).whenComplete(() {
      _isErrorDialogShowing = false;
    });
  }

  /// Hide error dialog safely
  void hideErrorDialog() {
    if (_isErrorDialogShowing) {
      _isErrorDialogShowing = false;
      Navigator.of(this, rootNavigator: true).pop();
    }
  }
}

extension SuccessDialogExtensions on BuildContext {
  // Flag to prevent multiple success dialogs
  static bool _isSuccessDialogShowing = false;

  /// Show success dialog
  void showSuccessDialog(String message, {VoidCallback? onPressed}) {
    if (_isSuccessDialogShowing) return;

    _isSuccessDialogShowing = true;

    showDialog(
      context: this,
      barrierDismissible: true,
      barrierColor: Colors.black54,
      builder:
          (_) => Center(
            child: _SuccessDialogContent(
              message: message,
              onPressed: onPressed,
            ),
          ),
    ).whenComplete(() {
      _isSuccessDialogShowing = false;
    });
  }

  /// Hide success dialog safely
  void hideSuccessDialog() {
    if (_isSuccessDialogShowing) {
      _isSuccessDialogShowing = false;
      Navigator.of(this, rootNavigator: true).pop();
    }
  }
}

class _ErrorDialogContent extends StatelessWidget {
  final String message;

  const _ErrorDialogContent({required this.message, super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent, // important for dialog overlay
      child: Container(
        width: 280,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header icon
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: appRed,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.error_outline,
                color: Colors.white,
                size: 32,
              ),
            ),
            const SizedBox(height: 12),
            Text("Oops!", style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: appRed,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "OK",
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: appWhite),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SuccessDialogContent extends StatelessWidget {
  final String message;
  final VoidCallback? onPressed;

  const _SuccessDialogContent({
    required this.message,
    super.key,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: 280,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Success Icon
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: appGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_outline,
                color: Colors.white,
                size: 32,
              ),
            ),
            const SizedBox(height: 12),
            Text("Success!", style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),

            // OK Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: appGreen,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: onPressed ?? () => Navigator.of(context).pop(),
              child: Text(
                "OK",
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: appWhite),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
