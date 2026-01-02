// Developed By Muhammad Waleed.. Senior Android and Flutter developer..
// waleedkalyar48@gmail.com/


import 'package:data/src/responses/pagination_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'base_response.g.dart';

@JsonSerializable(createToJson: false)
class BaseResponse<T> {
  @JsonKey(fromJson: _dataFromJson)
  T? data;
  final bool? status;
  final String? message;
  final PaginationResponse? pagination;
  final Map<String, dynamic>? error;

  BaseResponse(
      this.data, this.status, this.message, this.error, this.pagination);

  factory BaseResponse.fromJson(Map<String, dynamic> json) =>
      _$BaseResponseFromJson(json);

  static T? _dataFromJson<T>(Object? json) {
    if (json == null) {
      return null;
    }


    if (json.toString() == "") {
      return "" as T;
    }
    if (T == String || T == int || T == double || T == bool) {
      return json as T;
    }
    if (json is Map<String, dynamic>) {
      return json as T;
    } else if (json is List) {
      return json as T;
    } else {
      return json.toString() as T;
    }

  }
}
