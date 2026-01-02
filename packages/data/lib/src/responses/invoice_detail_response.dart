import 'dart:convert';

import 'package:domain/library.dart';

InvoiceDetailResponse invoiceDetailResponseFromJson(String str) =>
    InvoiceDetailResponse.fromJson(json.decode(str));

String invoiceDetailResponseToJson(InvoiceDetailResponse data) =>
    json.encode(data.toJson());

class InvoiceDetailResponse {
  InvoiceDetailResponse({
    this.id,
    this.invoiceNo,
    this.companyCode,
    this.salesOrg,
    this.distChannel,
    this.division,
    this.billDate,
    this.dueDate,
    this.payerCode,
    this.payerName,
    this.invoiceAmount,
    this.balance,
    this.currency,
    this.collectionAgentSeCode,
    this.collectionAgentSeName,
  });

  InvoiceDetailResponse.fromJson(dynamic json) {
    id = json['id'];
    invoiceNo = json['invoice_no'];
    companyCode = json['company_code'];
    salesOrg = json['sales_org'];
    distChannel = json['dist_channel'];
    division = json['division'];
    billDate = json['bill_date'];
    dueDate = json['due_date'];
    payerCode = json['payer_code'];
    payerName = json['payer_name'];
    invoiceAmount = json['invoice_amount'];
    balance = json['balance'];
    currency = json['currency'];
    collectionAgentSeCode = json['collection_agent_se_code'];
    collectionAgentSeName = json['collection_agent_se_name'];
  }

  String? id;
  String? invoiceNo;
  String? companyCode;
  String? salesOrg;
  String? distChannel;
  String? division;
  String? billDate;
  String? dueDate;
  String? payerCode;
  String? payerName;
  String? invoiceAmount;
  String? balance;
  String? currency;
  String? collectionAgentSeCode;
  String? collectionAgentSeName;

  InvoiceDetailResponse copyWith({
    String? id,
    String? invoiceNo,
    String? companyCode,
    String? salesOrg,
    String? distChannel,
    String? division,
    String? billDate,
    String? dueDate,
    String? payerCode,
    String? payerName,
    String? invoiceAmount,
    String? balance,
    String? currency,
    String? collectionAgentSeCode,
    String? collectionAgentSeName,
  }) => InvoiceDetailResponse(
    id: id ?? this.id,
    invoiceNo: invoiceNo ?? this.invoiceNo,
    companyCode: companyCode ?? this.companyCode,
    salesOrg: salesOrg ?? this.salesOrg,
    distChannel: distChannel ?? this.distChannel,
    division: division ?? this.division,
    billDate: billDate ?? this.billDate,
    dueDate: dueDate ?? this.dueDate,
    payerCode: payerCode ?? this.payerCode,
    payerName: payerName ?? this.payerName,
    invoiceAmount: invoiceAmount ?? this.invoiceAmount,
    balance: balance ?? this.balance,
    currency: currency ?? this.currency,
    collectionAgentSeCode: collectionAgentSeCode ?? this.collectionAgentSeCode,
    collectionAgentSeName: collectionAgentSeName ?? this.collectionAgentSeName,
  );




  InvoiceDetailModel toInvoiceDetailModel() {
    return InvoiceDetailModel(
      id: id,
      invoiceNo: invoiceNo,
      companyCode: companyCode,
      salesOrg: salesOrg,
      distChannel: distChannel,
      division: division,
      billDate: billDate,
      dueDate: dueDate,
      payerCode: payerCode,
      payerName: payerName,
      invoiceAmount: double.tryParse(invoiceAmount ?? "0.0") ,
      balance: double.tryParse(balance ?? "0.0"),
      currency:currency,
      collectionAgentSeCode: collectionAgentSeCode,
      collectionAgentSeName: collectionAgentSeName,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['invoice_no'] = invoiceNo;
    map['company_code'] = companyCode;
    map['sales_org'] = salesOrg;
    map['dist_channel'] = distChannel;
    map['division'] = division;
    map['bill_date'] = billDate;
    map['due_date'] = dueDate;
    map['payer_code'] = payerCode;
    map['payer_name'] = payerName;
    map['invoice_amount'] = invoiceAmount;
    map['balance'] = balance;
    map['currency'] = currency;
    map['collection_agent_se_code'] = collectionAgentSeCode;
    map['collection_agent_se_name'] = collectionAgentSeName;
    return map;
  }
}
