import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class UploadDocumentView extends StatelessWidget {
  final VoidCallback? onTap;

  const UploadDocumentView({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
        decoration: BoxDecoration(
          color: appWhite,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: appGrayLight.withOpacity(0.5),
            width: 1,
          ),
          boxShadow: [
            // BoxShadow(
            //   color: Colors.black.withOpacity(0.03),
            //   blurRadius: 8,
            //   offset: const Offset(0, 3),
            // ),
          ],
        ),
        child:Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              Assets.iconsUploadBrokenOutlined,
              width: 28,
              height: 28,
              colorFilter: ColorFilter.mode(appBlueDarkest, BlendMode.srcIn),
            ),
            12.width,
            Text(
              "Upload Documents",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: appBlueDarkest,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
