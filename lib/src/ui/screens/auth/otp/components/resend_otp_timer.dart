import 'dart:async';
import 'package:flutter/material.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class ResendOtpTimer extends StatefulWidget {
  final VoidCallback onResendTap;
  final Duration countdownDuration;

  const ResendOtpTimer({
    super.key,
    required this.onResendTap,
    this.countdownDuration = const Duration(minutes: 2),
  });

  @override
  State<ResendOtpTimer> createState() => _ResendOtpTimerState();
}

class _ResendOtpTimerState extends State<ResendOtpTimer> {
  late int _secondsRemaining;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _secondsRemaining = widget.countdownDuration.inSeconds;
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining <= 1) {
        timer.cancel();
        setState(() => _secondsRemaining = 0);
      } else {
        setState(() => _secondsRemaining--);
      }
    });
  }

  void _restartTimer() {
    setState(() {
      _secondsRemaining = widget.countdownDuration.inSeconds;
    });
    _startTimer();
    widget.onResendTap(); // callback
  }

  String _formatTime(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return "$m:$s";
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: "Didn't Receive OTP? ",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            WidgetSpan(child: 6.width),
            WidgetSpan(
              child: GestureDetector(
                onTap: _secondsRemaining == 0 ? _restartTimer : null,
                child: Text(
                  _secondsRemaining == 0
                      ? "Resend OTP"
                      : "Resend OTP in ${_formatTime(_secondsRemaining)}",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(
                    color: _secondsRemaining == 0
                        ? appBlueDark
                        : appGrayDark,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
