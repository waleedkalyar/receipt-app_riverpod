import 'package:flutter/material.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';

class ForgotAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBackPressed;
  final double height;
  final Color backgroundColor;

  const ForgotAppBar({
    super.key,
    this.height = 70,
    required this.title,
    this.onBackPressed,
    this.backgroundColor = Colors.transparent, // default background
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea( // ensures app bar stays below status bar
      child: Container(
        height: height,
        color: backgroundColor,
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Back arrow
            GestureDetector(
              onTap: onBackPressed ?? () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back, size: 24, color: appBlack),
            ),

            // Spacer to push title to center
            const Spacer(),

            // Title
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: appBlack,
              ),
            ),

            // Spacer to keep title center aligned
            const Spacer(),

            // Optional placeholder for symmetry
            const SizedBox(width: 24),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
