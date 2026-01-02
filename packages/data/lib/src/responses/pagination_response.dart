import 'dart:convert';

import 'package:domain/library.dart';
PaginationResponse paginationResponseFromJson(String str) => PaginationResponse.fromJson(json.decode(str));
String paginationResponseToJson(PaginationResponse data) => json.encode(data.toJson());
class PaginationResponse {
  PaginationResponse({
      this.page, 
      this.perPage, 
      this.total, 
      this.totalPages,});

  PaginationResponse.fromJson(dynamic json) {
    page = json['page'];
    perPage = json['per_page'];
    total = json['total'];
    totalPages = json['total_pages'];
  }
  int? page;
  int? perPage;
  int? total;
  int? totalPages;
PaginationResponse copyWith({  int? page,
  int? perPage,
  int? total,
  int? totalPages,
}) => PaginationResponse(  page: page ?? this.page,
  perPage: perPage ?? this.perPage,
  total: total ?? this.total,
  totalPages: totalPages ?? this.totalPages,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['page'] = page;
    map['per_page'] = perPage;
    map['total'] = total;
    map['total_pages'] = totalPages;
    return map;
  }
}


extension PaginationResponseMapper on PaginationResponse {
  PageModel toPageModel() {
    return PageModel(
      page: page ?? 1,
      perPage: perPage ?? 0,
      total: total ?? 0,
      totalPages: totalPages ?? 1,
    );
  }
}