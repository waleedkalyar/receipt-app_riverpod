/// Master data categories used in API calls.
enum MasterDataType {
  companies(1),
  locations(2),
  paymentModes(3),
  paymentTypes(7),
  statusTypes(8),
  customerTypes(9),
  referenceTypes(4),
  departments(5),
  currencies(6);

  final int value;

  const MasterDataType(this.value);

  /// Convert integer from API → Enum
  static MasterDataType? fromType(int value) {
    for (final e in MasterDataType.values) {
      if (e.value == value) return e;
    }
    return null;
  }
}
