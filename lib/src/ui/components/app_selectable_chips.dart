import 'package:flutter/material.dart';

class AppSelectableChips<T> extends StatefulWidget {
  final List<T> items;
  final bool multiple;
  final List<T?>? initialSelected;
  final ValueChanged<List<T?>> onSelectionChanged;

  /// Returns the display label for each item.
  final String Function(T value) getLabel;

  /// UI customizations
  final Color selectedColor;
  final Color unSelectedBorderColor;
  final double unSelectedBorderWidth;
  final double cornerRadius;
  final Color selectedTextColor;
  final Color unSelectedTextColor;

  const AppSelectableChips({
    super.key,
    required this.items,
    required this.onSelectionChanged,
    required this.getLabel,
    this.initialSelected,
    this.multiple = false,
    this.selectedColor = Colors.blue,
    this.unSelectedBorderColor = Colors.grey,
    this.unSelectedBorderWidth = 1,
    this.cornerRadius = 12,
    this.selectedTextColor = Colors.white,
    this.unSelectedTextColor = Colors.black87,
  });

  @override
  State<AppSelectableChips<T>> createState() => _AppSelectableChipsState<T>();
}

class _AppSelectableChipsState<T> extends State<AppSelectableChips<T>> {
  late List<T?> selectedValues;

  @override
  void initState() {
    super.initState();
    selectedValues = widget.initialSelected ?? [];
  }

  void toggleSelection(T value) {
    setState(() {
      if (widget.multiple) {
        if (selectedValues.contains(value)) {
          selectedValues.remove(value);
        } else {
          selectedValues.add(value);
        }
      } else {
        if (selectedValues.contains(value)) {
          selectedValues.clear();
        } else {
          selectedValues = [value];
        }
      }

      widget.onSelectionChanged(selectedValues);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: widget.items.map((item) {
        final isSelected = selectedValues.contains(item);
        return InkWell(
          onTap: () => toggleSelection(item),
          borderRadius: BorderRadius.circular(widget.cornerRadius),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? widget.selectedColor : Colors.transparent,
              borderRadius: BorderRadius.circular(widget.cornerRadius),
              border: Border.all(
                width: widget.unSelectedBorderWidth,
                color: isSelected
                    ? widget.selectedColor
                    : widget.unSelectedBorderColor,
              ),
            ),
            child: Text(
              widget.getLabel(item),
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected
                    ? widget.selectedTextColor
                    : widget.unSelectedTextColor,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
