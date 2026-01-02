import 'dart:convert';

import 'package:domain/library.dart';
InvoicesResponse invoicesResponseFromJson(String str) => InvoicesResponse.fromJson(json.decode(str));
String invoicesResponseToJson(InvoicesResponse data) => json.encode(data.toJson());
class InvoicesResponse {
  InvoicesResponse({
      this.id, 
      this.companyCode, 
      this.payerCode, 
      this.payerName, 
      this.dueAsOn, 
      this.currency, 
      this.collectionAgentSeCode, 
      this.collectionAgentSeName, 
      this.status, 
      this.regionId, 
      this.mobileNo, 
      this.payerTeliphoneNo, 
      this.payerNidNo, 
      this.createdDatetime, 
      this.totalInvoiceNo, 
      this.totalInvoiceAmt,});

  InvoicesResponse.fromJson(dynamic json) {
    id = json['id'];
    companyCode = json['company_code'];
    payerCode = json['payer_code'];
    payerName = json['payer_name'];
    dueAsOn = json['due_as_on'];
    currency = json['currency'];
    collectionAgentSeCode = json['collection_agent_se_code'];
    collectionAgentSeName = json['collection_agent_se_Name'];
    status = json['status'];
    regionId = json['region_id'];
    mobileNo = json['mobile_no'];
    payerTeliphoneNo = json['payer_teliphone_no'];
    payerNidNo = json['payer_nid_no'];
    createdDatetime = json['created_datetime'];
    totalInvoiceNo = json['total_invoice_no'];
    totalInvoiceAmt = json['total_invoice_amt'];
  }
  String? id;
  String? companyCode;
  String? payerCode;
  String? payerName;
  String? dueAsOn;
  String? currency;
  String? collectionAgentSeCode;
  String? collectionAgentSeName;
  String? status;
  String? regionId;
  String? mobileNo;
  String? payerTeliphoneNo;
  String? payerNidNo;
  String? createdDatetime;
  String? totalInvoiceNo;
  String? totalInvoiceAmt;
InvoicesResponse copyWith({  String? id,
  String? companyCode,
  String? payerCode,
  String? payerName,
  String? dueAsOn,
  String? currency,
  String? collectionAgentSeCode,
  String? collectionAgentSeName,
  String? status,
  String? regionId,
  String? mobileNo,
  String? payerTeliphoneNo,
  String? payerNidNo,
  String? createdDatetime,
  String? totalInvoiceNo,
  String? totalInvoiceAmt,
}) => InvoicesResponse(  id: id ?? this.id,
  companyCode: companyCode ?? this.companyCode,
  payerCode: payerCode ?? this.payerCode,
  payerName: payerName ?? this.payerName,
  dueAsOn: dueAsOn ?? this.dueAsOn,
  currency: currency ?? this.currency,
  collectionAgentSeCode: collectionAgentSeCode ?? this.collectionAgentSeCode,
  collectionAgentSeName: collectionAgentSeName ?? this.collectionAgentSeName,
  status: status ?? this.status,
  regionId: regionId ?? this.regionId,
  mobileNo: mobileNo ?? this.mobileNo,
  payerTeliphoneNo: payerTeliphoneNo ?? this.payerTeliphoneNo,
  payerNidNo: payerNidNo ?? this.payerNidNo,
  createdDatetime: createdDatetime ?? this.createdDatetime,
  totalInvoiceNo: totalInvoiceNo ?? this.totalInvoiceNo,
  totalInvoiceAmt: totalInvoiceAmt ?? this.totalInvoiceAmt,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['company_code'] = companyCode;
    map['payer_code'] = payerCode;
    map['payer_name'] = payerName;
    map['due_as_on'] = dueAsOn;
    map['currency'] = currency;
    map['collection_agent_se_code'] = collectionAgentSeCode;
    map['collection_agent_se_Name'] = collectionAgentSeName;
    map['status'] = status;
    map['region_id'] = regionId;
    map['mobile_no'] = mobileNo;
    map['payer_teliphone_no'] = payerTeliphoneNo;
    map['payer_nid_no'] = payerNidNo;
    map['created_datetime'] = createdDatetime;
    map['total_invoice_no'] = totalInvoiceNo;
    map['total_invoice_amt'] = totalInvoiceAmt;
    return map;
  }

}

extension InvoiceResponseMapper on InvoicesResponse {
  InvoiceModel toInvoiceModel() {
    return InvoiceModel(
      id: id,
      companyCode: companyCode,
      payerCode: payerCode,
      payerName: payerName,
      dueAsOn: dueAsOn,
      currency: currency,
      collectionAgentSeCode: collectionAgentSeCode,
      collectionAgentSeName: collectionAgentSeName,
      status: status,
      regionId: regionId,
      mobileNo: mobileNo,
      payerTelephoneNo: payerTeliphoneNo,
      payerNidNo: payerNidNo,
      createdDatetime: createdDatetime,
      totalInvoiceNo: totalInvoiceNo,
      totalInvoiceAmt: totalInvoiceAmt,
    );
  }
}

extension InvoiceResponseListMapper on List<InvoicesResponse> {
  List<InvoiceModel> toInvoiceModelsList() =>
      map((e) => e.toInvoiceModel()).toList();
}
