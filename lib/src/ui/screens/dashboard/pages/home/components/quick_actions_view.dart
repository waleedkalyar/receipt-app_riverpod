import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/screens/create/create_receipt_screen.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class QuickActionsView extends StatelessWidget {
  final Function(int index)? onPageChange;

  const QuickActionsView({super.key, this.onPageChange});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            InkWell(
              splashColor: appWhite,
              customBorder: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              onTap:
                  () => Navigator.of(
                    context,
                  ).pushNamed(CreateReceiptScreen.route),

              child: Card(
                color: appBlueDark,
                elevation: 0.2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SvgPicture.asset(
                    Assets.iconsCreateReceipt,
                    width: 28,
                    height: 28,
                    colorFilter: ColorFilter.mode(appWhite, BlendMode.srcIn),
                  ),
                ),
              ),
            ),
            Text(
              "Create\nReceipt",
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(fontSize: 12),
            ),
          ],
        ),
        16.width,
        InkWell(
          onTap: () => onPageChange?.call(2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Card(
                color: appBlueDark,
                elevation: 0.2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SvgPicture.asset(
                    Assets.iconsReportsFilled,
                    width: 28,
                    height: 28,
                    colorFilter: ColorFilter.mode(appWhite, BlendMode.srcIn),
                  ),
                ),
              ),
              Text(
                "Payment\nReports",
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(fontSize: 12),
              ),
            ],
          ),
        ),
        16.width,
        InkWell(
          onTap: () => onPageChange?.call(1),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Card(
                color: appBlueDark,
                elevation: 0.2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SvgPicture.asset(
                    Assets.iconsPendingFilled,
                    width: 28,
                    height: 28,
                    colorFilter: ColorFilter.mode(appWhite, BlendMode.srcIn),
                  ),
                ),
              ),
              Text(
                "Pending\nReports",
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
