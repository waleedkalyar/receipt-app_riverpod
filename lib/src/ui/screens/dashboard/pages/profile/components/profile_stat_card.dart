import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';

class ProfileStatCard extends StatelessWidget {
  final int totalReceipts;

  const ProfileStatCard({
    super.key,
    required this.totalReceipts,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      color: appWhite,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 18),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: appBlueDark.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: SvgPicture.asset(
                Assets.iconsReportsFilled,
                width: 28,
                height: 28,
                colorFilter: ColorFilter.mode(appBlue, BlendMode.srcIn),
              ),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Total Receipts",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Text(
                  "$totalReceipts",
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
