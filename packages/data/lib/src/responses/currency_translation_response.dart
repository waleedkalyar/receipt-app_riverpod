import 'dart:convert';

import 'package:domain/library.dart';

CurrencyTranslationResponse currencyTranslationResponseFromJson(String str) =>
    CurrencyTranslationResponse.fromJson(json.decode(str));

String currencyTranslationResponseToJson(CurrencyTranslationResponse data) =>
    json.encode(data.toJson());

class CurrencyTranslationResponse {
  CurrencyTranslationResponse({this.english, this.arabic});

  CurrencyTranslationResponse.fromJson(dynamic json) {
    english = json['english'];
    arabic = json['arabic'];
  }

  String? english;
  String? arabic;

  CurrencyTranslationResponse copyWith({String? english, String? arabic}) =>
      CurrencyTranslationResponse(
        english: english ?? this.english,
        arabic: arabic ?? this.arabic,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['english'] = english;
    map['arabic'] = arabic;
    return map;
  }
}

extension CurrencyTranslationResponseExtension on CurrencyTranslationResponse {
  toCurrencyTranslationModel() =>
      CurrencyTranslationModel(english: english ?? '', arabic: arabic ?? '');
}
