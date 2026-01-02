import 'package:flutter/material.dart';
import 'package:receipt_voucher/src/ui/components/app_shimmer.dart';

import 'package:receipt_voucher/src/app/res/colors.dart';

class ShimmerPaymentReceiptItem extends StatelessWidget {
  const ShimmerPaymentReceiptItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      color: appWhite,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: AppShimmer(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// LEFT SIDE TEXT COLUMN
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _box(width: 120, height: 22), // Title
                  const SizedBox(height: 6),
                  _box(width: 160, height: 18), // Subtitle
                  const SizedBox(height: 6),
                  _box(width: 140, height: 18), // Order ID
                  const SizedBox(height: 6),
                  _box(width: 100, height: 16), // Date
                  const SizedBox(height: 4),
                  _box(width: 80, height: 16), // Time
                ],
              ),

              const Spacer(),

              /// RIGHT SIDE
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _box(width: 80, height: 22), // Amount
                  const SizedBox(height: 10),
                  _box(width: 70, height: 22, radius: 8), // status tag
                  const SizedBox(height: 24),
                  _box(width: 120, height: 35, radius: 8), // Print button
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _box({required double width, required double height, double radius = 4}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: appGrayLight,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
