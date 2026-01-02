import 'package:flutter/material.dart';
import 'package:receipt_voucher/generated/assets.dart';

class ReportsActionView extends StatelessWidget {
  const ReportsActionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Expanded(child: Text('Voucher Reports', style: Theme.of(context).textTheme.titleMedium,),),
      Image.asset(
        Assets.imagesBigLogoI,
        height: 50,
        fit: BoxFit.contain,
      ),
    ],);
  }
}
