import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerInvoiceItem extends StatelessWidget {
  const ShimmerInvoiceItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Title row
            Row(
              children: [
                _shimmerBox(height: 14, width: 160),
                const Spacer(),
                _shimmerBox(height: 18, width: 60, radius: 12),
              ],
            ),

            const SizedBox(height: 12),

            /// Meta row
            Row(
              children: [
                _shimmerBox(height: 12, width: 90),
                const SizedBox(width: 16),
                _shimmerBox(height: 12, width: 70),
              ],
            ),

            const SizedBox(height: 10),

            _shimmerBox(height: 12, width: 140),

            const SizedBox(height: 10),

            _shimmerBox(height: 12, width: 180),

            const SizedBox(height: 16),

            const Divider(),

            const SizedBox(height: 8),

            /// Bottom row (amount + button)
            Row(
              children: [
                _shimmerBox(height: 18, width: 100),
                const Spacer(),
                _shimmerBox(height: 36, width: 110, radius: 6),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _shimmerBox({
    required double height,
    required double width,
    double radius = 4,
  }) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
