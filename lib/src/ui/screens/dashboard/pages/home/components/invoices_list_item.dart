import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/components/app_filled_button.dart';

class InvoiceListItem extends StatelessWidget {
  final InvoiceModel invoice;
  final VoidCallback onViewInvoices;

  const InvoiceListItem({
    super.key,
    required this.invoice,
    required this.onViewInvoices,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
     // height: 120,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         mainAxisSize: MainAxisSize.min,
         children: [
           /// Payer Name + Status
          Row(
             children: [
               const Icon(Icons.person_outline, size: 18),
               const SizedBox(width: 6),
               Expanded(
                 child: Text(
                  invoice.payerName ?? '-',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
               _StatusChip(status: invoice.status),
             ],
          ),

          const SizedBox(height: 8),

          /// Payer Code & Invoice Count
          Row(
            children: [
              _InfoItem(
                icon: Icons.badge_outlined,
                text: invoice.payerCode ?? '-',
              ),
              const SizedBox(width: 16),
              _InfoItem(
                icon: Icons.receipt_long_outlined,
                text: '${invoice.totalInvoiceNo ?? '0'} Invoices',
              ),
            ],
          ),

          const SizedBox(height: 8),

          /// Due Date
          _InfoItem(
            icon: Icons.calendar_today_outlined,
            text: 'Due as on: ${invoice.dueAsOn ?? '-'}',
          ),
      //
          const SizedBox(height: 8),

          /// Collection Agent
          _InfoItem(
            icon: Icons.support_agent_outlined,
            text: invoice.collectionAgentSeName ?? '-',
          ),

          if (invoice.mobileNo != null) ...[
            const SizedBox(height: 8),
            _InfoItem(icon: Icons.phone_outlined, text: invoice.mobileNo!),
          ],
      //
          const Divider(height: 20),

          /// Bottom Row: Amount + Button
          Row(
            children: [
              Expanded(
                child: Text(
                  '${invoice.currency ?? ''} ${invoice.totalInvoiceAmt ?? '0.00'}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              AppFilledButton(
                onPressed: onViewInvoices,
                height: 36,
                width: 140,
                child: Text(
                  'View Invoices',
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(color: appWhite),
                ),
              ),
            ],
          ),
         ],
       ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey.shade600),
        const SizedBox(width: 6),
        Text(text, style: TextStyle(fontSize: 13, color: Colors.grey.shade800)),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String? status;

  const _StatusChip({this.status});

  @override
  Widget build(BuildContext context) {
    final color =
        status == 'PENDING'
            ? Colors.orange
            : status == 'PAID'
            ? Colors.green
            : Colors.grey;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status ?? '-',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
