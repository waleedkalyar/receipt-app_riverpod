import 'package:domain/src/models/filter_params_model.dart';

class FilterParamsModel {
  String? userId;
  String? status;
  String? paymentMode;
  String? date;
  String? company;
  String? location;
  String? page;

  FilterParamsModel({
    this.userId,
    this.status,
    this.paymentMode,
    this.date,
    this.company,
    this.location,
    this.page,
  });

  static defaultParams(String? userId, {bool isFromPending = false}) =>
      FilterParamsModel(
        userId: userId,
        status: isFromPending ? "0" : "1",
        paymentMode: null,
        date: null,
        company: null,
        location: null,
        page: "1",
      );

  FilterParamsModel copyWith({
    String? userId,
    String? status,
    String? paymentMode,
    String? date,
    String? company,
    String? location,
    String? page,
  }) => FilterParamsModel(
    userId: userId ?? this.userId,
    status: status ?? this.status,
    paymentMode: paymentMode ?? this.paymentMode,
    date: date ?? this.date,
    company: company ?? this.company,
    location: location ?? this.location,
    page: page ?? this.page,
  );

  FilterParamsModel copyWithModel({
    FilterParamsModel? params,
}) {
  return  copyWith(
    userId: params?.userId ?? userId,
    status: params?.status ?? status,
    paymentMode: params?.paymentMode ?? paymentMode,
    date: params?.date ?? date,
    company: params?.company ?? company,
    location: params?.location ?? location,
    page: params?.page ?? page
  );
  }

  toParamRequest() => {
    if (userId != null) 'user_id': userId,
    if (status != null) 'status': status,
    if (paymentMode != null) 'payment_mode': paymentMode,
    if (date != null) 'date': date,
    if (company != null) 'company': company,
    if (location != null) 'location': location,
    if (page != null) 'page': page,
  };

  FilterParamsModel? toDefault() {
    return FilterParamsModel(
      userId: userId,
      status: status,
      paymentMode: null,
      date: null,
      company: null,
      location: null,
      page: "1",
    );
  }
}
