enum SaleDataType {
  oneYear(2),
  sixMonths(1),
  oneMonth(3);

  final int value;

  const SaleDataType(this.value);

  /// Convert integer from API → Enum
  static SaleDataType? fromType(int value) {
    for (final e in SaleDataType.values) {
      if (e.value == value) return e;
    }
    return null;
  }
}
