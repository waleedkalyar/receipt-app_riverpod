import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';

class AppSearchField extends StatefulWidget {
  final bool readOnly;
  final String hintText;
  final String? prefixIcon;
  final String? postfixIcon;
  final TextInputType? inputType;
  final TextInputAction? inputAction;
  final String? error;
  final String? initialValue;
  final InputDecoration? decoration;
  final TextEditingController? controller;

  /// 🔥 Called whenever user changes text (send API request from here)
  final Function(String query) onTextChanged;

  const AppSearchField({
    super.key,
    required this.onTextChanged,
    this.readOnly = false,
    this.hintText = "Hint",
    this.prefixIcon,
    this.initialValue,
    this.inputType = TextInputType.text,
    this.inputAction = TextInputAction.search,
    this.error,
    this.controller,
    this.postfixIcon,
    this.decoration,
  });

  @override
  State<AppSearchField> createState() => _AppSearchFieldState();
}

class _AppSearchFieldState extends State<AppSearchField> {
  late TextEditingController _controller;

  @override
  void initState() {
    _controller = widget.controller ?? TextEditingController(text: widget.initialValue);

    // Debounce type input and send query to parent
    _controller.addListener(() {
      widget.onTextChanged(_controller.text.trim());
    });

    super.initState();
  }

  @override
  void dispose() {
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          readOnly: widget.readOnly,
          keyboardType: widget.inputType,
          textInputAction: widget.inputAction,
          controller: _controller,
          cursorWidth: 2,
          cursorColor: appBlue,
          decoration: widget.decoration ??
              InputDecoration(
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                prefixIcon: widget.prefixIcon != null
                    ? Padding(
                  padding: const EdgeInsets.all(10),
                  child: SvgPicture.asset(
                    widget.prefixIcon!,
                    width: 20,
                    height: 20,
                    colorFilter: const ColorFilter.mode(appBlack, BlendMode.srcIn),
                  ),
                )
                    : null,
                suffixIcon: widget.postfixIcon != null
                    ? Padding(
                  padding: const EdgeInsets.only(right: 14.0),
                  child: SvgPicture.asset(
                    widget.postfixIcon!,
                    width: 24,
                    height: 24,
                    colorFilter: const ColorFilter.mode(appGray, BlendMode.srcIn),
                  ),
                )
                    : null,
                hintText: widget.hintText,
                hintStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: appGray,
                  fontWeight: FontWeight.normal,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: appBackground, width: 0.5),
                ),
                filled: true,
                fillColor: appBackground,
              ),
        ),
        if (widget.error != null) const SizedBox(height: 4),
        if (widget.error != null)
          Text(
            widget.error!,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(color: appRed),
          )
      ],
    );
  }
}
