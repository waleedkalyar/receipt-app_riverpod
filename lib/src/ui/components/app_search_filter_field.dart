import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/components/app_search_field.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class AppSearchFilterField extends StatelessWidget {
  final Function? onClick;
  final Function? onFilterClick;
  final bool readOnly;
  final int searchTriggerLength;
  final bool showFilterIcon;
  final String hintText;
  final List<dynamic>? dataList;
  final GlobalKey? filterKey;
  final TextEditingController? controller;
  final Function(dynamic dataItem)? onItemSelect;

  const AppSearchFilterField({
    super.key,
    this.onClick,
    this.searchTriggerLength = 3,
    this.controller,
    this.readOnly = false,
    this.showFilterIcon = true,
    this.hintText = "Search",
    this.onFilterClick,
    this.dataList,
    this.onItemSelect,
    this.filterKey,
  });

  @override
  Widget build(BuildContext context) {
    return AppSearchField(
      readOnly: readOnly,
      controller: controller,
      decoration: InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        prefixIcon: Padding(
          padding: 8.horizontalPadding,
          child: SvgPicture.asset(
            Assets.iconsSearch,
            width: 20,
            height: 20,
            fit: BoxFit.fill,
          ),
        ),
        prefixIconConstraints: const BoxConstraints(
          maxWidth: 36,
          maxHeight: 36,
          minWidth: 20,
          minHeight: 20,
        ),
        suffixIcon:
            showFilterIcon
                ? IconButton(
                  key: filterKey,
                  onPressed: () {
                    onFilterClick!();
                  },
                  icon: SvgPicture.asset(
                    Assets.iconsFilter,
                    width: 20,
                    height: 20,
                    fit: BoxFit.contain,
                    colorFilter: const ColorFilter.mode(
                      appBlack,
                      BlendMode.srcIn,
                    ),
                  ),
                )
                : null,
        prefixIconColor: appGray,
        suffixIconColor: appBackground,
        fillColor: appWhite,
        focusColor: appWhite,
        filled: true,
        hintText: "Search",
        hintStyle: Theme.of(context).primaryTextTheme.titleSmall?.copyWith(
          color: appGray,
          fontWeight: FontWeight.normal,
        ),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: appBackground, width: 0.5),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: appBackground, width: 0.5),
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: appBackground, width: 0.5),
        ),
        disabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: appBackground, width: 0.5),
        ),
      ),
      onTextChanged: (String query) {
        if (query.length >= searchTriggerLength && onItemSelect != null) {
          onItemSelect!(query);
        } else if (onItemSelect != null) {
          onItemSelect!("");
        }
      },
    );
  }
}
