import 'package:flutter/material.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';

class AppFilledButton extends StatelessWidget {
  final Widget child;
  final Color? color;
  final double width;
  final double height;
  final double elevation;
  final double borderRadius;
  final VoidCallback onPressed;

  const AppFilledButton({
    super.key,
    required this.child,
    this.color = appBlue,
    this.width = double.infinity,
    this.height = 45.0,
    this.elevation = 1,
    this.borderRadius = 6,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius:  BorderRadius.all(Radius.circular(borderRadius)),
        gradient: color != null ? null : const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [appBlue, appBlueDark],
        ),
        color: color,
        boxShadow:
            elevation > 0
                ? [
                  BoxShadow(
                    color: (Colors.grey[500])!,
                    offset: const Offset(0.0, 1.5),
                    blurRadius: 1.5,
                  ),
                ]
                : null,
      ),
      child: Material(
        elevation: elevation,
        borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
        color: Colors.transparent,
        child: InkWell(onTap: onPressed, child: Center(child: child)),
      ),
    );
  }
}
