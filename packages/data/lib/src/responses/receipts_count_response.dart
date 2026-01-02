import 'dart:convert';

import 'package:domain/library.dart';

ReceiptsCountResponse receiptsCountResponseFromJson(String str) =>
    ReceiptsCountResponse.fromJson(json.decode(str));

String receiptsCountResponseToJson(ReceiptsCountResponse data) =>
    json.encode(data.toJson());

class ReceiptsCountResponse {
  ReceiptsCountResponse({this.total, this.pending});

  ReceiptsCountResponse.fromJson(dynamic json) {
    total = json['total'];
    pending = json['pending'];
    dueForCollection = json['dueForCollection'];
  }

  int? total;
  int? pending;
  int? dueForCollection;

  ReceiptsCountResponse copyWith({int? total, int? pending}) =>
      ReceiptsCountResponse(
        total: total ?? this.total,
        pending: pending ?? this.pending,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total'] = total;
    map['pending'] = pending;
    map['dueForCollection'] = dueForCollection;
    return map;
  }
}

extension ReceiptsCountResponseExtension on ReceiptsCountResponse {
  ReceiptsCountModel toCountModel() {
    return ReceiptsCountModel(
      totalReceipts: total ?? 0,
      totalPendingReceipts: pending ?? 0,
      totalDueReceipts: dueForCollection ?? 0,
    );
  }
}
