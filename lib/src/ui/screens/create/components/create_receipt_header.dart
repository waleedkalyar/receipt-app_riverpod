import 'package:flutter/material.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';

class CreateReceiptHeader extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final dynamic popValue;
  final Widget? rightAction;
  final VoidCallback? onBackPressed;

  const CreateReceiptHeader({
    super.key,
    required this.title,
    this.popValue,
    this.rightAction,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: preferredSize.height,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            // BACK BUTTON
            InkWell(
              borderRadius: BorderRadius.circular(4),
              onTap: onBackPressed ?? () => Navigator.of(context).pop(popValue),
              child: Container(
                padding: EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: appBlueDark.withValues(alpha: 0.2),
                ),
                child: Icon(Icons.arrow_back, size: 20, color: appBlueDark),
              ),
            ),

            // TITLE
            Expanded(
              child: Center(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ),

            // RIGHT ACTION OR SPACE
            rightAction ??
                const SizedBox(
                  width: 36, // matches space of back button
                ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(52);
}
