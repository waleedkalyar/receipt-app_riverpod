class DueForCollectionParams {
  String? searchType;
  String? searchText;
  String? type; // for advance search enable/disable

  DueForCollectionParams({this.searchType, this.searchText, this.type});

  static DueForCollectionParams defaultParams() =>
      DueForCollectionParams(type: "1");

  Map<String, String> toParamsRequest() {
    final params = <String, String>{};
    if (searchType != null) params['searchType'] = searchType!;
    if (type != null) params['type'] = type!;
    if (searchText != null) params['searchText'] = searchText!;
    return params;
  }
}
