import 'package:flutter/cupertino.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';

class AppSwitch extends StatefulWidget {
  final Function(bool)? onChanged;

  const AppSwitch({super.key, this.onChanged});

  @override
  State<AppSwitch> createState() => _AppSwitchState();
}

class _AppSwitchState extends State<AppSwitch> {
  bool value = false;

  void onChanged(bool value) {
    if (widget.onChanged != null) {
      widget.onChanged!(value);
    }
    setState(() {
      this.value = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoSwitch(
      value: value,
      onChanged: onChanged,
      thumbColor: appWhite,
      activeTrackColor: appBlue,
    );
  }
}
