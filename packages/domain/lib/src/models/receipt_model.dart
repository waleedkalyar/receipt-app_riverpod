class ReceiptModel {
  final String id;
  final String receiptNumber;
  final String? docNo;
  final String? paymentCategoryType;
  final String? chequeNo;
  final String? chequeDate;
  final String? paymentDate;
  final String? bankName;
  final String? customerCode;
  final String? customerName;
  final String? phone;
  final String? email;
  final String? saleOrderNo;
  final String? quotationNo;
  final String? amount;
  final String? amountEnglish;
  final String? amountArabic;
  final String? currency;
  final String? receiptDate;
  final String? createdBy;
  final String? createdByName;
  final String? createdDateTime;
  final String? sapStatus;
  final String? ttNo;
  final String? ttDate;
  final String? chequeSubmittedStatus;
  final String? chequeSubmittedDate;
  final String? chequeReceivedBy;
  final String? chequeReceivedDate;
  final String? regionId;
  final String? companyCode;
  final String? location;
  final String? paymentType;
  final String? department;
  final String? transactionRefType;
  final String? transactionNo;
  final String? depositType;
  final String? accountantName;
  final String? status;
  final String? country;
  final String? bySource;

  ReceiptModel({
    required this.id,
    required this.receiptNumber,
    this.docNo,
    this.paymentCategoryType,
    this.chequeNo,
    this.chequeDate,
    this.paymentDate,
    this.bankName,
    this.customerCode,
    this.customerName,
    this.phone,
    this.email,
    this.saleOrderNo,
    this.quotationNo,
    this.amount,
    this.amountEnglish,
    this.amountArabic,
    this.currency,
    this.receiptDate,
    this.createdBy,
    this.createdByName,
    this.createdDateTime,
    this.sapStatus,
    this.ttNo,
    this.ttDate,
    this.chequeSubmittedStatus,
    this.chequeSubmittedDate,
    this.chequeReceivedBy,
    this.chequeReceivedDate,
    this.regionId,
    this.companyCode,
    this.location,
    this.paymentType,
    this.department,
    this.transactionRefType,
    this.transactionNo,
    this.depositType,
    this.accountantName,
    this.status,
    this.country,
    this.bySource,
  });
}
