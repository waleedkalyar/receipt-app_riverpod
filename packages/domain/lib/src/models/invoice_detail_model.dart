class InvoiceDetailModel {
  final String? id;
  final String? invoiceNo;
  final String? companyCode;
  final String? salesOrg;
  final String? distChannel;
  final String? division;
  final String? billDate;
  final String? dueDate;
  final String? payerCode;
  final String? payerName;
  final double? invoiceAmount;
  final double? balance;
  final String? currency;
  final String? collectionAgentSeCode;
  final String? collectionAgentSeName;

  const InvoiceDetailModel({
    required this.id,
    required this.invoiceNo,
    required this.companyCode,
    required this.salesOrg,
    required this.distChannel,
    required this.division,
    required this.billDate,
    required this.dueDate,
    required this.payerCode,
    required this.payerName,
    required this.invoiceAmount,
    required this.balance,
    required this.currency,
    required this.collectionAgentSeCode,
    required this.collectionAgentSeName,
  });
}
