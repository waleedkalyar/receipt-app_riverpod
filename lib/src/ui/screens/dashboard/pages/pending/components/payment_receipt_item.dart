import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/components/app_filled_button.dart';
import 'package:receipt_voucher/src/ui/screens/detail/receipt_detail_screen.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class PaymentReceiptItem extends StatelessWidget {
  final ReceiptModel receipt;

  const PaymentReceiptItem({super.key, required this.receipt});

  onTap(context) => Navigator.pushNamed(
    context,
    ReceiptDetailScreen.route,
    arguments: receipt.id,
  );

  @override
  Widget build(BuildContext context) {
    return InkWell(
      customBorder: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      splashColor: appGrayLight.withValues(alpha: 0.05),
     // onTap: () => onTap(context),
      child: Card(
        elevation: 0.7,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        color: appWhite,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Align(
              //   alignment: Alignment.center,
              //   child: Container(
              //     padding: EdgeInsets.all(10),
              //     decoration: BoxDecoration(
              //       borderRadius: BorderRadius.circular(8),
              //       border: Border.all(color: appBlue, width: 1),
              //       gradient: LinearGradient(colors: [appBlueDark, appBlue]),
              //     ),
              //     child: SvgPicture.asset(
              //       Assets.iconsCashIn,
              //       width: 32,
              //       height: 32,
              //       colorFilter: ColorFilter.mode(appWhite, BlendMode.srcIn),
              //     ),
              //   ),
              // ),
              //12.width,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        //WidgetSpan(child: SvgPicture.asset(Assets.iconsCashIn, width: 20, height: 20,)),
                        TextSpan(
                          text: "${receipt.paymentCategoryType}",
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(fontSize: 18),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "${receipt.customerName} - ${receipt.location}",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12),
                  ),
                  6.height,
                  Row(
                    children: [
                      Text(
                        "Order ID:",
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(color: appGray),
                      ),
                      5.width,
                      Text(
                        receipt.receiptNumber,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  6.height,
                  Text(
                    "${receipt.createdDateTime?.toReadableDate()}",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w300,
                      color: appGrayDark,
                    ),
                  ),
                  Text(
                    "${receipt.createdDateTime?.toReadableTime()}",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w300,
                      color: appGrayDark,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "${receipt.amount} ${receipt.currency}",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(fontSize: 16),
                    ),
                    6.height,
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 5.5, vertical: 2.5),
                      decoration: BoxDecoration(
                        color: receipt.status?.toStatusColor().withValues(
                          alpha: 0.15,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "${receipt.sapStatus}",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontSize: 10,
                          color: receipt.status?.toStatusColor(),
                        ),
                      ),
                    ),
                    24.height,
                    AppFilledButton(
                      width: 120,
                      height: 35,
                      elevation: 0.2,
                      child: Text(
                        "View Details",
                        style: Theme.of(
                          context,
                        ).textTheme.titleSmall?.copyWith(color: appWhite),
                      ),
                      onPressed: () => onTap(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
