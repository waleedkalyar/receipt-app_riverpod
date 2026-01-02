import 'package:domain/library.dart';

class CreateReceiptRequest {
  final String country;
  final String companyCode;
  final String location;
  final String paymentType;
  final String department;
  final String transactionRefType;
  final String transactionRefNo;
  final String customerCode;
  final String customerName;
  final String chequeNo;
  final String ttNo;
  final String chequeBankTransDate; // yyyy-MM-dd
  final String bankName;
  final String amount;
  final String currencyKey;
  final String amountInEnglish;
  final String amountInArabic;
  final String createdUserid;
  final String createdUsername;

  CreateReceiptRequest({
    required this.country,
    required this.companyCode,
    required this.location,
    required this.paymentType,
    required this.department,
    required this.transactionRefType,
    required this.transactionRefNo,
    required this.customerCode,
    required this.customerName,
    required this.chequeNo,
    required this.ttNo,
    required this.chequeBankTransDate,
    required this.bankName,
    required this.amount,
    required this.currencyKey,
    required this.amountInEnglish,
    required this.amountInArabic,
    required this.createdUserid,
    required this.createdUsername,
  });

  Map<String, dynamic> toJson() {
    return {
      "country": country,
      "companycode": companyCode,
      "location": location,
      "payment_type": paymentType,
      "department": department,
      "transaction_ref_type": transactionRefType,
      "transaction_ref_no": transactionRefNo,
      "customer_code": customerCode,
      "customer_name": customerName,
      "cheque_no": chequeNo,
      "tt_no": ttNo,
      "cheque_Bank_trans_date": chequeBankTransDate,
      "bank_name": bankName,
      "amount": amount,
      "currency_key": currencyKey,
      "amount_in_english": amountInEnglish,
      "amount_in_arabic": amountInArabic,
      "created_userid": createdUserid,
      "created_username": createdUsername,
    };
  }
}


extension NewReceiptMapper on NewReceiptEntity {
  CreateReceiptRequest toRequest() {
    return CreateReceiptRequest(
      country: country,
      companyCode: companyCode,
      location: location,
      paymentType: paymentType,
      department: department,
      transactionRefType: transactionRefType,
      transactionRefNo: transactionRefNo,
      customerCode: customerCode,
      customerName: customerName,
      chequeNo: chequeNo,
      ttNo: ttNo,
      chequeBankTransDate: chequeBankTransDate,
      bankName: bankName,
      amount: amount,
      currencyKey: currencyKey,
      amountInEnglish: amountInEnglish,
      amountInArabic: amountInArabic,
      createdUserid: createdUserId,
      createdUsername: createdUsername,
    );
  }
}