import 'dart:convert';
OtpVerifyResponse otpVerifyResponseFromJson(String str) => OtpVerifyResponse.fromJson(json.decode(str));
String otpVerifyResponseToJson(OtpVerifyResponse data) => json.encode(data.toJson());
class OtpVerifyResponse {
  OtpVerifyResponse({
      this.resetToken, 
      this.expiresAt,});

  OtpVerifyResponse.fromJson(dynamic json) {
    resetToken = json['reset_token'];
    expiresAt = json['expires_at'];
  }
  String? resetToken;
  String? expiresAt;
OtpVerifyResponse copyWith({  String? resetToken,
  String? expiresAt,
}) => OtpVerifyResponse(  resetToken: resetToken ?? this.resetToken,
  expiresAt: expiresAt ?? this.expiresAt,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['reset_token'] = resetToken;
    map['expires_at'] = expiresAt;
    return map;
  }

}