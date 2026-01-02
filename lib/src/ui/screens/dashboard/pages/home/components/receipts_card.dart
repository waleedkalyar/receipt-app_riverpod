import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:wrapped_text_widget/wrapped_text_widget.dart';

class ReceiptsCard extends StatefulWidget {
  final int count;
  final Color color;
  final String label;
  final String? description;
  final String? iconRes;
  final bool isLoading;

  const ReceiptsCard({
    super.key,
    this.count = 50,
    this.color = appGreen,
    required this.label,
    this.description,
    this.iconRes,
    this.isLoading = false,
  });

  @override
  State<ReceiptsCard> createState() => _ReceiptsCardState();
}

class _ReceiptsCardState extends State<ReceiptsCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<int> _counterAnimation;

  int _counter = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _counter = widget.count;
    initCounterAnimation();

  }

  initCounterAnimation(){
    _counterAnimation = IntTween(
      begin: 0,
      end: _counter,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant ReceiptsCard oldWidget) {
    _counter = widget.count;
    initCounterAnimation();
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.45,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [
            widget.color.withValues(alpha: 0.09),
            widget.color.withValues(alpha: 0.04),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: appBlue.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: Icon + Description
          WrappedTextWidget(
            paragraph: widget.description ?? "",
            paragraphStyle: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: appGrayDark),
            padding: EdgeInsets.only(right: 6),
            isDraggable: false,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: widget.color,
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(
                widget.iconRes ?? Assets.iconsDocEarsFilled,
                width: 24,
                height: 24,
                colorFilter: ColorFilter.mode(appWhite, BlendMode.srcIn),
              ),
            ),
          ),
          const SizedBox(height: 15),

          // Counter with animation
          Align(
            alignment: Alignment.center,
            child:
                widget.isLoading
                    ? SizedBox(
                      width: 24,
                      height: 24,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        color: appBlueDark,
                      ),
                    )
                    : AnimatedBuilder(
                      animation: _counterAnimation,
                      builder: (context, child) {
                        return Text(
                          _counterAnimation.value.toString(),
                          style: Theme.of(
                            context,
                          ).textTheme.headlineMedium?.copyWith(
                            color: widget.color,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
          ),

          const SizedBox(height: 6),

          // Label
          Align(
            alignment: Alignment.center,
            child: Text(
              widget.label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: appBlack.withValues(alpha: 0.9),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
