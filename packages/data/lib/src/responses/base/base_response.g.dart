// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseResponse<T> _$BaseResponseFromJson<T>(Map<String, dynamic> json) =>
    BaseResponse<T>(
      BaseResponse._dataFromJson(json['data']),
      json['status'] as bool?,
      json['message'] as String?,
      json['error'] as Map<String, dynamic>?,
      json['meta'] != null ? PaginationResponse.fromJson(json['meta']) : null,
    );
