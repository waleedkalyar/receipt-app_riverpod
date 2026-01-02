class ReceiptDetailModel {
  final String? id;
  final String? receiptNumber;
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
  String? amountInEnglish;
  String? amountInArabic;
  final String? currency;
  final String? receiptDate;
  final String? createdBy;
  final String? createdByName;
  final String? createDateTime;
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
  final String? logoUrl;
  final String? companyNameEng;
  final String? companyAddressEng;

  final List<ReceiptAttachment> attachments;

  ReceiptDetailModel({
    required this.id,
    required this.receiptNumber,
    required this.docNo,
    required this.paymentCategoryType,
    required this.chequeNo,
    required this.chequeDate,
    required this.paymentDate,
    required this.bankName,
    required this.customerCode,
    required this.customerName,
    required this.phone,
    required this.email,
    required this.saleOrderNo,
    required this.quotationNo,
    required this.amount,
    required this.amountInEnglish,
    required this.amountInArabic,
    required this.currency,
    required this.receiptDate,
    required this.createdBy,
    required this.createdByName,
    required this.createDateTime,
    required this.sapStatus,
    required this.ttNo,
    required this.ttDate,
    required this.chequeSubmittedStatus,
    required this.chequeSubmittedDate,
    required this.chequeReceivedBy,
    required this.chequeReceivedDate,
    required this.regionId,
    required this.companyCode,
    required this.location,
    required this.paymentType,
    required this.department,
    required this.transactionRefType,
    required this.transactionNo,
    required this.depositType,
    required this.accountantName,
    required this.status,
    required this.country,
    required this.bySource,
    required this.attachments,
    required this.logoUrl,
    required this.companyNameEng,
    required this.companyAddressEng,
  });

  ReceiptDetailModel copyWith({
    String? amountInEnglish,
    String? amountInArabic,
  }) {
    this.amountInEnglish = amountInEnglish ?? this.amountInEnglish;
    this.amountInArabic = amountInArabic ?? this.amountInArabic;
    return this;
  }
}

class ReceiptAttachment {
  final String? id;
  final String? regionId;
  final String? companyCode;
  final String? receiptNo;
  final String? attachmentLink;
  final String? createdDateTime;
  final String? byUser;
  final String? receiptId;

  const ReceiptAttachment({
    required this.id,
    required this.regionId,
    required this.companyCode,
    required this.receiptNo,
    required this.attachmentLink,
    required this.createdDateTime,
    required this.byUser,
    required this.receiptId,
  });
}
