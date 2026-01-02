import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class InvoiceListTile extends StatelessWidget {
  final InvoiceDetailModel invoice;
  final VoidCallback? onTap;

  const InvoiceListTile({super.key, required this.invoice, this.onTap});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: appWhite,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================= HEADER =================
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.receipt_long, color: appBlueDark, size: 28),
                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        invoice.invoiceNo ?? "-",
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        invoice.payerName ?? "-",
                        style: textTheme.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                // Amount
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "${invoice.invoiceAmount?.toStringAsFixed(2) ?? "0.00"} ${invoice.currency ?? ""}",
                      style: textTheme.titleMedium?.copyWith(
                        color: appBlueDark,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "Balance: ${invoice.balance?.toStringAsFixed(2) ?? "0.00"}",
                      style: textTheme.bodySmall?.copyWith(
                        color: appRed,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 12),
            const Divider(height: 1),
            const SizedBox(height: 12),

            // ================= DETAILS =================
            Row(
              children: [
                _InfoItem(
                  icon: Icons.calendar_today,
                  label: "Bill Date",
                  value: invoice.billDate?.toReadableDate() ?? "-",
                ),
                const SizedBox(width: 12),
                _InfoItem(
                  icon: Icons.event_available,
                  label: "Due Date",
                  value: invoice.dueDate?.toReadableDate() ?? "-",
                ),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                _InfoItem(
                  icon: Icons.account_balance,
                  label: "Company",
                  value: invoice.companyCode ?? "-",
                ),
                const SizedBox(width: 12),
                _InfoItem(
                  icon: Icons.person_outline,
                  label: "Agent",
                  value: invoice.collectionAgentSeName ?? "-",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: appBlue),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: textTheme.bodySmall?.copyWith(color: appGrayDark),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: textTheme.bodyMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
