import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';

class ReceiptVoucherItem extends StatelessWidget {
  final ReceiptModel receipt;

  const ReceiptVoucherItem({super.key, required this.receipt});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color: appWhite,
        border: Border.all(color: appBlueLight, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTextWithIcon(
            context: context,
            iconAsset: Assets.iconsPersonFigma,
            text: receipt.customerName ?? "",
            iconSize: 26.0,
            textStyle: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildTextWithIcon({
    required BuildContext context,
    required String iconAsset,
    required String text,
    Color iconColor = appBlue,
   double iconSize = 18.0,
    TextStyle? textStyle,
  }) {
    return Row(
      children: [
        SvgPicture.asset(
          iconAsset,
          colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
          width: iconSize,
          height: iconSize,
        ),
        const SizedBox(width: 4),
        Text(text, style: textStyle ?? Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}
