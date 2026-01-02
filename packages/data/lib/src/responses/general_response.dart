import 'dart:convert';

import 'package:domain/library.dart';

GeneralResponse generalResponseFromJson(String str) =>
    GeneralResponse.fromJson(json.decode(str));

String generalResponseToJson(GeneralResponse data) =>
    json.encode(data.toJson());

class GeneralResponse {
  GeneralResponse({this.id, this.code, this.name});

  GeneralResponse.fromJson(dynamic json) {
    id = json['id'];
    code = json['code'];
    name = json['name'];
  }

  String? id;
  String? code;
  String? name;

  GeneralResponse copyWith({String? id, String? code, String? name}) =>
      GeneralResponse(
        id: id ?? this.id,
        code: code ?? this.code,
        name: name ?? this.name,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['code'] = code;
    map['name'] = name;
    return map;
  }
}

extension GeneralResponseMapper on GeneralResponse {
  GeneralModel toGeneralModel() {
    return GeneralModel(
      id: id ?? "",
      code: code ?? "",
      name: name ?? "",
    );
  }
}
