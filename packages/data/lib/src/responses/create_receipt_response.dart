import 'dart:convert';
CreateReceiptResponse createReceiptResponseFromJson(String str) => CreateReceiptResponse.fromJson(json.decode(str));
String createReceiptResponseToJson(CreateReceiptResponse data) => json.encode(data.toJson());
class CreateReceiptResponse {
  CreateReceiptResponse({
      this.id, 
      this.receiptNumber,});

  CreateReceiptResponse.fromJson(dynamic json) {
    id = json['id'];
    receiptNumber = json['receipt_number'];
  }
  int? id;
  String? receiptNumber;
CreateReceiptResponse copyWith({  int? id,
  String? receiptNumber,
}) => CreateReceiptResponse(  id: id ?? this.id,
  receiptNumber: receiptNumber ?? this.receiptNumber,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['receipt_number'] = receiptNumber;
    return map;
  }

}