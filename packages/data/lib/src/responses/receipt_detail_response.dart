import 'dart:convert';

import 'package:domain/library.dart';

ReceiptDetailResponse receiptDetailResponseFromJson(String str) =>
    ReceiptDetailResponse.fromJson(json.decode(str));

String receiptDetailResponseToJson(ReceiptDetailResponse data) =>
    json.encode(data.toJson());

class ReceiptDetailResponse {
  ReceiptDetailResponse({
    this.id,
    this.receiptNumber,
    this.docNo,
    this.paymentCategoryType,
    this.chequeNo,
    this.chequedate,
    this.paymentDate,
    this.bankName,
    this.customerCode,
    this.customerName,
    this.phone,
    this.email,
    this.saleOrderNo,
    this.quatationNo,
    this.amount,
    this.amountInenglish,
    this.amountInarabic,
    this.currency,
    this.receiptDate,
    this.createdBy,
    this.createdByName,
    this.createDateTime,
    this.sapStatus,
    this.ttno,
    this.ttdate,
    this.chequeSubmitedStatus,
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
    this.attachments,
  });

  ReceiptDetailResponse.fromJson(dynamic json) {
    id = json['id'];
    receiptNumber = json['receipt_number'];
    docNo = json['doc_no'];
    paymentCategoryType = json['payment_category_type'];
    chequeNo = json['cheque_no'];
    chequedate = json['chequedate'];
    paymentDate = json['payment_date'];
    bankName = json['bank_name'];
    customerCode = json['customer_code'];
    customerName = json['customer_name'];
    phone = json['phone'];
    email = json['email'];
    saleOrderNo = json['sale_order_no'];
    quatationNo = json['quatation_no'];
    amount = json['amount'];
    amountInenglish = json['amountInenglish'];
    amountInarabic = json['amountInarabic'];
    currency = json['currency'];
    receiptDate = json['receipt_date'];
    createdBy = json['created_by'];
    createdByName = json['created_by_name'];
    createDateTime = json['create_date_time'];
    sapStatus = json['sap_status'];
    ttno = json['ttno'];
    ttdate = json['ttdate'];
    chequeSubmitedStatus = json['cheque_submited_status'];
    chequeSubmittedDate = json['cheque_submitted_date'];
    chequeReceivedBy = json['cheque_received_by'];
    chequeReceivedDate = json['cheque_received_date'];
    regionId = json['region_id'];
    companyCode = json['company_code'];
    location = json['location'];
    paymentType = json['payment_type'];
    department = json['department'];
    transactionRefType = json['transaction_ref_type'];
    transactionNo = json['transaction_no'];
    depositType = json['deposit_type'];
    accountantName = json['accountant_name'];
    status = json['status'];
    country = json['country'];
    bySource = json['by_source'];
    logo = json['logo'];
    companyNameEnglish = json['company_name_english'];
    englishAddress = json['english_address'];
    if (json['attachments'] != null) {
      attachments = [];
      json['attachments'].forEach((v) {
        attachments?.add(Attachments.fromJson(v));
      });
    }
  }

  String? id;
  String? receiptNumber;
  String? docNo;
  String? paymentCategoryType;
  String? chequeNo;
  String? chequedate;
  dynamic paymentDate;
  String? bankName;
  String? customerCode;
  String? customerName;
  dynamic phone;
  dynamic email;
  dynamic saleOrderNo;
  dynamic quatationNo;
  String? amount;
  String? amountInenglish;
  String? amountInarabic;
  String? currency;
  dynamic receiptDate;
  String? createdBy;
  String? createdByName;
  String? createDateTime;
  String? sapStatus;
  String? ttno;
  dynamic ttdate;
  String? chequeSubmitedStatus;
  dynamic chequeSubmittedDate;
  dynamic chequeReceivedBy;
  dynamic chequeReceivedDate;
  dynamic regionId;
  String? companyCode;
  String? location;
  dynamic paymentType;
  String? department;
  String? transactionRefType;
  String? transactionNo;
  dynamic depositType;
  dynamic accountantName;
  String? status;
  String? country;
  String? bySource;
  List<Attachments>? attachments;
  String? companyNameEnglish;
  String? englishAddress;
  String? logo;

  ReceiptDetailResponse copyWith({
    String? id,
    String? receiptNumber,
    String? docNo,
    String? paymentCategoryType,
    String? chequeNo,
    String? chequedate,
    dynamic paymentDate,
    String? bankName,
    String? customerCode,
    String? customerName,
    dynamic phone,
    dynamic email,
    dynamic saleOrderNo,
    dynamic quatationNo,
    String? amount,
    String? amountInenglish,
    String? amountInarabic,
    String? currency,
    dynamic receiptDate,
    String? createdBy,
    String? createdByName,
    String? createDateTime,
    String? sapStatus,
    String? ttno,
    dynamic ttdate,
    String? chequeSubmitedStatus,
    dynamic chequeSubmittedDate,
    dynamic chequeReceivedBy,
    dynamic chequeReceivedDate,
    dynamic regionId,
    String? companyCode,
    String? location,
    dynamic paymentType,
    String? department,
    String? transactionRefType,
    String? transactionNo,
    dynamic depositType,
    dynamic accountantName,
    String? status,
    String? country,
    String? bySource,
    List<Attachments>? attachments,
  }) => ReceiptDetailResponse(
    id: id ?? this.id,
    receiptNumber: receiptNumber ?? this.receiptNumber,
    docNo: docNo ?? this.docNo,
    paymentCategoryType: paymentCategoryType ?? this.paymentCategoryType,
    chequeNo: chequeNo ?? this.chequeNo,
    chequedate: chequedate ?? this.chequedate,
    paymentDate: paymentDate ?? this.paymentDate,
    bankName: bankName ?? this.bankName,
    customerCode: customerCode ?? this.customerCode,
    customerName: customerName ?? this.customerName,
    phone: phone ?? this.phone,
    email: email ?? this.email,
    saleOrderNo: saleOrderNo ?? this.saleOrderNo,
    quatationNo: quatationNo ?? this.quatationNo,
    amount: amount ?? this.amount,
    amountInenglish: amountInenglish ?? this.amountInenglish,
    amountInarabic: amountInarabic ?? this.amountInarabic,
    currency: currency ?? this.currency,
    receiptDate: receiptDate ?? this.receiptDate,
    createdBy: createdBy ?? this.createdBy,
    createdByName: createdByName ?? this.createdByName,
    createDateTime: createDateTime ?? this.createDateTime,
    sapStatus: sapStatus ?? this.sapStatus,
    ttno: ttno ?? this.ttno,
    ttdate: ttdate ?? this.ttdate,
    chequeSubmitedStatus: chequeSubmitedStatus ?? this.chequeSubmitedStatus,
    chequeSubmittedDate: chequeSubmittedDate ?? this.chequeSubmittedDate,
    chequeReceivedBy: chequeReceivedBy ?? this.chequeReceivedBy,
    chequeReceivedDate: chequeReceivedDate ?? this.chequeReceivedDate,
    regionId: regionId ?? this.regionId,
    companyCode: companyCode ?? this.companyCode,
    location: location ?? this.location,
    paymentType: paymentType ?? this.paymentType,
    department: department ?? this.department,
    transactionRefType: transactionRefType ?? this.transactionRefType,
    transactionNo: transactionNo ?? this.transactionNo,
    depositType: depositType ?? this.depositType,
    accountantName: accountantName ?? this.accountantName,
    status: status ?? this.status,
    country: country ?? this.country,
    bySource: bySource ?? this.bySource,
    attachments: attachments ?? this.attachments,
  );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['receipt_number'] = receiptNumber;
    map['doc_no'] = docNo;
    map['payment_category_type'] = paymentCategoryType;
    map['cheque_no'] = chequeNo;
    map['chequedate'] = chequedate;
    map['payment_date'] = paymentDate;
    map['bank_name'] = bankName;
    map['customer_code'] = customerCode;
    map['customer_name'] = customerName;
    map['phone'] = phone;
    map['email'] = email;
    map['sale_order_no'] = saleOrderNo;
    map['quatation_no'] = quatationNo;
    map['amount'] = amount;
    map['amountInenglish'] = amountInenglish;
    map['amountInarabic'] = amountInarabic;
    map['currency'] = currency;
    map['receipt_date'] = receiptDate;
    map['created_by'] = createdBy;
    map['created_by_name'] = createdByName;
    map['create_date_time'] = createDateTime;
    map['sap_status'] = sapStatus;
    map['ttno'] = ttno;
    map['ttdate'] = ttdate;
    map['cheque_submited_status'] = chequeSubmitedStatus;
    map['cheque_submitted_date'] = chequeSubmittedDate;
    map['cheque_received_by'] = chequeReceivedBy;
    map['cheque_received_date'] = chequeReceivedDate;
    map['region_id'] = regionId;
    map['company_code'] = companyCode;
    map['location'] = location;
    map['payment_type'] = paymentType;
    map['department'] = department;
    map['transaction_ref_type'] = transactionRefType;
    map['transaction_no'] = transactionNo;
    map['deposit_type'] = depositType;
    map['accountant_name'] = accountantName;
    map['status'] = status;
    map['country'] = country;
    map['by_source'] = bySource;
    map["logo"] = logo;
    map["company_name_english"] = companyNameEnglish;
    map["english_address"] = englishAddress;

    if (attachments != null) {
      map['attachments'] = attachments?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

Attachments attachmentsFromJson(String str) =>
    Attachments.fromJson(json.decode(str));

String attachmentsToJson(Attachments data) => json.encode(data.toJson());

class Attachments {
  Attachments({
    this.id,
    this.regionId,
    this.companyCode,
    this.receiptNo,
    this.attchmentLink,
    this.createdDatetime,
    this.byUser,
    this.receiptId,
  });

  Attachments.fromJson(dynamic json) {
    id = json['id'];
    regionId = json['region_id'];
    companyCode = json['company_code'];
    receiptNo = json['receipt_no'];
    attchmentLink = json['attchment_link'];
    createdDatetime = json['created_datetime'];
    byUser = json['by_user'];
    receiptId = json['receipt_id'];
  }

  String? id;
  dynamic regionId;
  dynamic companyCode;
  String? receiptNo;
  String? attchmentLink;
  String? createdDatetime;
  dynamic byUser;
  String? receiptId;

  Attachments copyWith({
    String? id,
    dynamic regionId,
    dynamic companyCode,
    String? receiptNo,
    String? attchmentLink,
    String? createdDatetime,
    dynamic byUser,
    String? receiptId,
  }) => Attachments(
    id: id ?? this.id,
    regionId: regionId ?? this.regionId,
    companyCode: companyCode ?? this.companyCode,
    receiptNo: receiptNo ?? this.receiptNo,
    attchmentLink: attchmentLink ?? this.attchmentLink,
    createdDatetime: createdDatetime ?? this.createdDatetime,
    byUser: byUser ?? this.byUser,
    receiptId: receiptId ?? this.receiptId,
  );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['region_id'] = regionId;
    map['company_code'] = companyCode;
    map['receipt_no'] = receiptNo;
    map['attchment_link'] = attchmentLink;
    map['created_datetime'] = createdDatetime;
    map['by_user'] = byUser;
    map['receipt_id'] = receiptId;
    return map;
  }
}

extension ReceiptDetailMapper on ReceiptDetailResponse {
  ReceiptDetailModel toReceiptDetailModel() {
    return ReceiptDetailModel(
      id: id ?? "",
      receiptNumber: receiptNumber ?? "",
      docNo: docNo ?? "",
      paymentCategoryType: paymentCategoryType ?? "",
      chequeNo: chequeNo ?? "",
      chequeDate: chequedate ?? "",
      paymentDate: paymentDate?.toString() ?? "",
      bankName: bankName ?? "",
      customerCode: customerCode ?? "",
      customerName: customerName ?? "",
      phone: phone?.toString() ?? "",
      email: email?.toString() ?? "",
      saleOrderNo: saleOrderNo?.toString() ?? "",
      quotationNo: quatationNo?.toString() ?? "",
      amount: amount ?? "",
      amountInEnglish: amountInenglish ?? "",
      amountInArabic: amountInarabic ?? "",
      currency: currency ?? "",
      receiptDate: receiptDate?.toString() ?? "",
      createdBy: createdBy ?? "",
      createdByName: createdByName ?? "",
      createDateTime: createDateTime ?? "",
      sapStatus: sapStatus ?? "",
      ttNo: ttno ?? "",
      ttDate: ttdate?.toString() ?? "",
      chequeSubmittedStatus: chequeSubmitedStatus ?? "",
      chequeSubmittedDate: chequeSubmittedDate?.toString() ?? "",
      chequeReceivedBy: chequeReceivedBy?.toString() ?? "",
      chequeReceivedDate: chequeReceivedDate?.toString() ?? "",
      regionId: regionId?.toString() ?? "",
      companyCode: companyCode ?? "",
      location: location ?? "",
      paymentType: paymentType?.toString() ?? "",
      department: department ?? "",
      transactionRefType: transactionRefType ?? "",
      transactionNo: transactionNo ?? "",
      depositType: depositType?.toString() ?? "",
      accountantName: accountantName?.toString() ?? "",
      status: status ?? "",
      country: country ?? "",
      bySource: bySource ?? "",
      logoUrl: logo ?? "",
      companyNameEng: companyNameEnglish ?? "",
      companyAddressEng: englishAddress ?? "",
      attachments:
          attachments?.map((e) => e.toReceiptAttachmentModel()).toList() ?? [],
    );
  }
}

extension AttachmentMapper on Attachments {
  ReceiptAttachment toReceiptAttachmentModel() {
    return ReceiptAttachment(
      id: id ?? "",
      regionId: regionId?.toString() ?? "",
      companyCode: companyCode?.toString() ?? "",
      receiptNo: receiptNo ?? "",
      attachmentLink: attchmentLink ?? "",
      createdDateTime: createdDatetime ?? "",
      byUser: byUser?.toString() ?? "",
      receiptId: receiptId ?? "",
    );
  }
}
