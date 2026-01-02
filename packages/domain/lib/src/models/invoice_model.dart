class InvoiceModel {
  final String? id;
  final String? companyCode;
  final String? payerCode;
  final String? payerName;
  final String? dueAsOn;
  final String? currency;
  final String? collectionAgentSeCode;
  final String? collectionAgentSeName;
  final String? status;
  final String? regionId;
  final String? mobileNo;
  final String? payerTelephoneNo;
  final String? payerNidNo;
  final String? createdDatetime;
  final String? totalInvoiceNo;
  final String? totalInvoiceAmt;

  const InvoiceModel({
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
    this.payerTelephoneNo,
    this.payerNidNo,
    this.createdDatetime,
    this.totalInvoiceNo,
    this.totalInvoiceAmt,
  });
}
