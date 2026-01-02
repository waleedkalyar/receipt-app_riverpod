import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class AppInputField extends StatefulWidget {
  final Function? onClick;
  final bool readOnly;
  final String hintText;
  final String? prefixIcon;
  final Widget? prefixWidget;
  final String? postfixIcon;
  final Color? postFixIconColor;
  final Widget? postFixWidget;
  final bool isPassword;
  final TextInputType? inputType;
  final int? minLines;
  final int? maxLines;
  final TextInputAction? inputAction;
  final Function(String value)? onUpdateInput;
  final String? error;
  final int? maxLength;
  final String? initialValue;
  final TextEditingController? controller;
  final List<TextInputFormatter>? inputFormats;
  final Function? onPostFixIconClick;
  final bool? enabled;
  final FocusNode? focus;
  final bool visible;

  const AppInputField({
    super.key,
    this.onClick,
    this.readOnly = false,
    this.hintText = "Hint",
    this.prefixIcon,
    this.initialValue,
    this.isPassword = false,
    this.inputType = TextInputType.text,
    this.minLines = 1,
    this.maxLines = 1,
    this.inputAction = TextInputAction.next,
    this.onUpdateInput,
    this.error,
    this.inputFormats,
    this.controller,
    this.postfixIcon,
    this.prefixWidget,
    this.maxLength,
    this.postFixIconColor,
    this.onPostFixIconClick,
    this.enabled,
    this.focus,
    this.postFixWidget,
    this.visible = true,
  });

  @override
  State<AppInputField> createState() => _AppInputFieldState();
}

class _AppInputFieldState extends State<AppInputField> {
  late bool _passwordVisible;
  late TextEditingController _controller;
  String? _fieldError;

  @override
  void initState() {
    super.initState();
    _controller =
        widget.controller ?? TextEditingController(text: widget.initialValue);
    _passwordVisible = false;
    _fieldError = widget.error;
  }

  @override
  void didUpdateWidget(covariant AppInputField oldWidget) {
    super.didUpdateWidget(oldWidget);
    _fieldError = widget.error;
  }

  @override
  void dispose() {
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if(widget.visible == false) return const SizedBox.shrink();
    Widget textField = TextFormField(
      readOnly: widget.readOnly,
      enableInteractiveSelection: !widget.readOnly,
      focusNode: widget.focus,
      enabled: widget.enabled ?? true,
      controller: _controller,
      keyboardType: widget.inputType,
      textInputAction: widget.inputAction,
      minLines: widget.minLines,
      maxLines: widget.maxLines,
      maxLength: widget.maxLength,
      obscureText: widget.isPassword && !_passwordVisible,
      inputFormatters: widget.inputFormats,
      onTap: () {
        if (widget.onClick != null) widget.onClick!();
      },
      onChanged: (value) {
        setState(() {
          _fieldError = value.isEmpty ? widget.error : null;
        });
        if (widget.onUpdateInput != null) widget.onUpdateInput!(value);
      },
      decoration: InputDecoration(
        isDense: true,
        counterText: "",
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintText: widget.hintText,
        hintStyle: Theme.of(context)
            .primaryTextTheme
            .titleSmall
            ?.copyWith(color: appGray, fontWeight: FontWeight.normal),
        filled: true,
        fillColor: appWhite,
        focusColor: Colors.transparent,
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: appBlueLight, width: 2),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: appBlue, width: 1.5),
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: appBlueLight, width: 2),
        ),
        disabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: appBlueLight, width: 2),
        ),
        errorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: appRed, width: 2),
        ),
        prefixIcon: widget.prefixIcon != null || widget.prefixWidget != null
            ? Padding(
          padding: 8.horizontalPadding,
          child: Row(
            children: [
              if (widget.prefixIcon != null)
                SvgPicture.asset(
                  widget.prefixIcon!,
                  colorFilter: ColorFilter.mode(
                    widget.enabled == false ? appGray : appBlack,
                    BlendMode.srcIn,
                  ),
                  width: 20,
                  height: 20,
                  fit: BoxFit.fill,
                ),
              if (widget.prefixWidget != null) ...[
                8.width,
                widget.prefixWidget!,
              ]
            ],
          ),
        )
            : null,
        prefixIconConstraints: BoxConstraints(
          maxWidth: widget.prefixWidget != null ? 85 : 36,
          maxHeight: 36,
          minWidth: widget.prefixWidget != null ? 25 : 20,
          minHeight: 20,
        ),
        suffixIcon: _buildSuffixIcon(),
        suffixIconConstraints: const BoxConstraints(
          maxWidth: 36,
          maxHeight: 36,
          minWidth: 20,
          minHeight: 20,
        ),
      ),
    );

    // If readOnly, wrap with GestureDetector for safe tap
    if (widget.readOnly && widget.onClick != null) {
      textField = GestureDetector(
        onTap: widget.onClick as void Function()?,
        child: AbsorbPointer(child: textField),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        textField,
        if (_fieldError != null) 4.height,
        if (_fieldError != null)
          Text(
            _fieldError!,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(color: appRed),
          ),
      ],
    );
  }

  Widget? _buildSuffixIcon() {
    if (widget.isPassword) {
      return InkWell(
        customBorder: const CircleBorder(),
        onTap: () => setState(() {
          _passwordVisible = !_passwordVisible;
        }),
        child: Padding(
          padding: const EdgeInsets.only(left: 6, right: 12),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: SvgPicture.asset(
              _passwordVisible
                  ? Assets.iconsEyeOpenOutlined
                  : Assets.iconsEyeClosedOutlined,
              colorFilter: ColorFilter.mode(
                widget.postFixIconColor ?? appBlack,
                BlendMode.srcIn,
              ),
              width: 20,
              height: 18,
              fit: BoxFit.fill,
            ),
          ),
        ),
      );
    }

    if (widget.postfixIcon != null || widget.postFixWidget != null) {
      return InkWell(
        onTap: widget.onPostFixIconClick as void Function()?,
        child: widget.postFixWidget ??
            Padding(
              padding: const EdgeInsets.only(right: 14),
              child: SvgPicture.asset(
                widget.postfixIcon!,
                colorFilter: ColorFilter.mode(
                  widget.postFixIconColor ?? appGray,
                  BlendMode.srcIn,
                ),
                width: 28,
                height: 24,
                fit: BoxFit.fill,
              ),
            ),
      );
    }

    return null;
  }
}
