import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/screens/detail/sheet/update_order_status_bottom_sheet.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class TransactionDetailView extends StatelessWidget {
  final ReceiptDetailModel receiptDetail;

  const TransactionDetailView({super.key, required this.receiptDetail});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: appBlueDark, width: 1),
                  ),
                  child: Image.asset(
                    Assets.imagesBigLogoPartStar,
                    width: 28,
                    height: 28,
                  ),
                ),
                8.width,
                Text(
                  "Transaction Detail",
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(fontSize: 16),
                ),
              ],
            ),
            if (receiptDetail.status == "0")
              InkWell(
                customBorder: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                splashColor: appWhite,
                onTap: () {
                  context.showMyModelBottomSheet(
                    bottomSheet: UpdateOrderStatusBottomSheet(
                      orderId: receiptDetail.id.toString(),
                    ),
                    dismissible: true,
                    useSafeArea: true,
                  );
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: appBlueDark,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    "Update Status",
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: appWhite,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
          ],
        ),
        8.height,
        Container(
          padding: EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: appWhite,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              buildDetailRow(
                context,
                "Customer Code",
                "${receiptDetail.customerCode}",
              ),
              Divider(thickness: 0.7, color: appBlueLight),
              buildDetailRow(
                context,
                "Customer Name",
                "${receiptDetail.customerName}",
              ),
              Divider(thickness: 0.7, color: appBlueLight),
              buildDetailRow(
                context,
                "Payment Type",
                receiptDetail.paymentCategoryType ?? "N/A",
              ),
              Divider(thickness: 0.7, color: appBlueLight),
              buildDetailRow(context, "Payment Mode", "Online"),
              Divider(thickness: 0.7, color: appBlueLight),
              buildDetailRow(
                context,
                "Receipt Number",
                "${receiptDetail.receiptNumber}",
              ),
              Divider(thickness: 0.7, color: appBlueLight),
              buildDetailRow(
                context,
                "Company Code",
                "${receiptDetail.companyCode}",
              ),
              Divider(thickness: 0.7, color: appBlueLight),
              buildDetailRow(context, "Location", "${receiptDetail.location}"),
            ],
          ),
        ),
        16.height,
        buildContainerRow(context, "Department", "${receiptDetail.department}"),
        8.height,
        buildContainerRow(
          context,
          "Transaction Ref type",
          "${receiptDetail.transactionRefType}",
        ),
        8.height,
        buildContainerRow(
          context,
          "Transaction Ref No.",
          "${receiptDetail.transactionNo}",
          hasCopyButton: true,
        ),
        if (receiptDetail.paymentCategoryType?.toLowerCase() != "cash")
          8.height,
        if (receiptDetail.paymentCategoryType?.toLowerCase() != "cash")
          buildContainerRow(
            context,
            "Cheque No / TT no",
            receiptDetail.chequeNo?.isNotEmpty == true
                ? receiptDetail.chequeNo.toString()
                : "N/A",
            hasCopyButton: receiptDetail.chequeNo?.isNotEmpty == true,
          ),
        8.height,
        buildContainerRow(context, "Currency", "${receiptDetail.currency}"),
        if (receiptDetail.paymentCategoryType?.toLowerCase() != "cash")
          8.height,
        if (receiptDetail.paymentCategoryType?.toLowerCase() != "cash")
          buildContainerRow(context, "Bank Name", "${receiptDetail.bankName}"),
        if (receiptDetail.paymentCategoryType?.toLowerCase() != "cash")
          8.height,
        if (receiptDetail.paymentCategoryType?.toLowerCase() != "cash")
          buildContainerRow(
            context,
            "Transfer Date",
            "${receiptDetail.paymentDate}",
          ),
        16.height,
        buildDetailRow(
          context,
          "Amount in words",
          "${receiptDetail.amountInEnglish}",
          maxLines: 3,
        ),
        buildDetailRow(
          context,
          "",
          "${receiptDetail.amountInArabic}",
          maxLines: 3,
        ),
        2.height,
        Divider(thickness: 0.7, color: appBlueDarkest.withValues(alpha: 0.3)),
        8.height,
        buildDetailRowTitle(
          context,
          "Total Amount",
          "${receiptDetail.amount} ${receiptDetail.currency}",
        ),
      ],
    );
  }
}

Widget buildDetailRow(
  BuildContext context,
  String title,
  String value, {
  bool hasCopyButton = false,
  int maxLines = 1,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center, // CENTER THE WHOLE ROW
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        32.width,
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.left, // Align title to the right
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),

        const SizedBox(width: 12), // GAP between title and value

        Expanded(
          child: Row(
            children: [
              Expanded(
                child: Text(
                  value,
                  maxLines: maxLines,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.left, // Align values to the left
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: appBlueDarkest,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              hasCopyButton ? Expanded(child: 12.width) : 0.width,
              hasCopyButton
                  ? InkWell(
                    onTap: () {
                      copyToClipboard(value, context);
                    },
                    child: SvgPicture.asset(
                      Assets.iconsCopyOutlined,
                      width: 20,
                      height: 20,
                      colorFilter: ColorFilter.mode(
                        appBlueDarkest,
                        BlendMode.srcIn,
                      ),
                    ),
                  )
                  : 0.width,
            ],
          ),
        ),

        12.width,
      ],
    ),
  );
}

void copyToClipboard(String value, BuildContext context) {
  Clipboard.setData(ClipboardData(text: value));
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('Copied to clipboard'),
      action: SnackBarAction(
        label: 'OK',
        textColor: appWhite,
        onPressed: () {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
        },
      ),
    ),
  );
}

Widget buildDetailRowTitle(
  BuildContext context,
  String title,
  String value, {
  bool hasCopyButton = false,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center, // CENTER THE WHOLE ROW
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        32.width,
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.left, // Align title to the right
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w800,
              fontSize: 18,
            ),
          ),
        ),

        const SizedBox(width: 12), // GAP between title and value

        Expanded(
          child: Row(
            children: [
              Text(
                value,
                textAlign: TextAlign.left, // Align values to the left
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: appBlueDarkest,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
              hasCopyButton ? Expanded(child: 12.width) : 0.width,
              hasCopyButton
                  ? SvgPicture.asset(
                    Assets.iconsCopyOutlined,
                    width: 20,
                    height: 20,
                    colorFilter: ColorFilter.mode(
                      appBlueDarkest,
                      BlendMode.srcIn,
                    ),
                  )
                  : 0.width,
            ],
          ),
        ),

        12.width,
      ],
    ),
  );
}

Widget buildContainerRow(
  BuildContext context,
  String title,
  String value, {
  bool hasCopyButton = false,
}) {
  return Container(
    decoration: BoxDecoration(
      color: appWhite,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: appGreen, width: 1),
    ),
    child: buildDetailRow(context, title, value, hasCopyButton: hasCopyButton),
  );
}
