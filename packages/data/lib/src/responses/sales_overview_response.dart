import 'dart:convert';

import 'package:domain/library.dart';

SalesOverviewResponse salesOverviewResponseFromJson(String str) =>
    SalesOverviewResponse.fromJson(json.decode(str));

String salesOverviewResponseToJson(SalesOverviewResponse data) =>
    json.encode(data.toJson());

class SalesOverviewResponse {
  SalesOverviewResponse({this.key, this.value, this.total});

  SalesOverviewResponse.fromJson(dynamic json) {
    key = json['key'];
    value = json['value'];
    total = _parseInt(json['total']);
  }

  String? key;
  String? value;
  int? total;

  SalesOverviewResponse copyWith({String? key, String? value, int? total}) =>
      SalesOverviewResponse(
        key: key ?? this.key,
        value: value ?? this.value,
        total: total ?? this.total,
      );

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['key'] = key;
    map['value'] = value;
    map['total'] = total;
    return map;
  }
}

extension Sales on SalesOverviewResponse {
  SalesOverViewModel toSalesOverViewModel() {
   return SalesOverViewModel(key: key ?? "", name: value ?? "", total: total?.toDouble() ?? 0.0);
  }
}
