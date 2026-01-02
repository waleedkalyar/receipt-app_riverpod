// lib/src/domain/entities/new_receipt_entity.dart

class NewReceiptEntity {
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
  final String chequeBankTransDate;
  final String bankName;
  final String amount;
  final String currencyKey;
  final String amountInEnglish;
  final String amountInArabic;
  final String createdUserId;
  final String createdUsername;

  NewReceiptEntity({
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
    required this.createdUserId,
    required this.createdUsername,
  });
}
