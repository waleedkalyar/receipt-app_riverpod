import 'package:data/src/consts/consts.dart';
import 'package:data/src/network/base_request_handler.dart';
import 'package:data/src/responses/base/base_response.dart';
import 'package:data/src/responses/exts.dart';
import 'package:data/src/responses/login_response.dart';
import 'package:data/src/responses/otp_verify_response.dart';
import 'package:domain/library.dart';
import 'package:http/http.dart' as http;

import '../network/sealed/network_result.dart'
    show NetworkResult, NetworkSuccess, NetworkError, NetworkLoading;

class AuthRepoImpl with BaseRequestHandler implements AuthRepo {
  final PreferenceManager _preferenceManager;

  AuthRepoImpl(this._preferenceManager);

  @override
  Future<UIResult<UserModel>> login(String email, String password) async {
    // API call (already returns NetworkResult<LoginResponse>)
    final NetworkResult<LoginResponse> result =
        await handleApiFutureMultipart<LoginResponse>(
          endPoint: loginEndpoint,
          //methodFunction: http.post,
          formData: {"email": email, "password": password},
          files: {},
        );

    switch (result) {
      case NetworkSuccess(data: final rawData):
        try {
          final loginResponse = LoginResponse.fromJson(
            rawData as Map<String, dynamic>,
          );
          _preferenceManager.saveToken(loginResponse.token ?? "");
          return Success(loginResponse.toUserModel());
        } catch (e) {
          return Failure("Mapping error: $e");
        }
      case NetworkError<LoginResponse>(message: final msg):
        return Failure(msg);
      case NetworkLoading<LoginResponse>():
        return const Loading();
    }
  }

  @override
  Future<UIResult<String>> logout() async{
   await _preferenceManager.clearAll();
    //TODO: implement logout function by API.
    return Future.value(Success("Logout Success"));
  }

  @override
  Future<UIResult<String>> sendForgotPassword(String email) async {
    final NetworkResult<BaseResponse> result =
        await handleApiFutureMultipartWithBase(
          endPoint: forgotPasswordEndpoint,
          files: {},
          formData: {"email": email},
        );

    switch (result) {
      case NetworkSuccess(data: final rawData):
        try {
          final baseResponse = rawData as BaseResponse<dynamic>;
          if (baseResponse.status == true) {
            return Success(baseResponse.message.toString());
          } else {
            return Failure(baseResponse.message.toString());
          }
        } catch (e) {
          return Failure("Mapping error: $e");
        }
      case NetworkError(message: final msg):
        return Failure(msg);
      case NetworkLoading():
        return const Loading();
    }
  }

  @override
  Future<UIResult<String>> resetPassword(
    String email,
    String resetToken,
    String password,
  ) async {
    final NetworkResult<BaseResponse> result =
        await handleApiFutureMultipartWithBase(
          endPoint: resetPasswordEndpoint,
          files: {},
          formData: {
            "email": email,
            "reset_token": resetToken,
            "new_password": password,
          },
        );

    switch (result) {
      case NetworkSuccess(data: final rawData):
        try {
          final baseResponse = rawData as BaseResponse<dynamic>;
          if (baseResponse.status == true) {
            return Success(baseResponse.message.toString());
          } else {
            return Failure(baseResponse.message.toString());
          }
        } catch (e) {
          return Failure("Mapping error: $e");
        }
      case NetworkError(message: final msg):
        return Failure(msg);
      case NetworkLoading():
        return const Loading();
    }
  }

  @override
  Future<UIResult<String>> verifyOtp(String email, String otp) async {
    final NetworkResult<BaseResponse<OtpVerifyResponse>> result =
        await handleApiFutureMultipartWithBase(
          endPoint: verifyOtpEndpoint,
          files: {},
          formData: {"email": email, "otp": otp},
        );

    switch (result) {
      case NetworkSuccess(data: final rawData):
        try {
          final baseResponse = rawData as BaseResponse<dynamic>;
          var otpVerifyResponse = OtpVerifyResponse.fromJson(
            baseResponse.data as Map<String, dynamic>,
          );
          if (baseResponse.status == true) {
            return Success(otpVerifyResponse.resetToken.toString());
          } else {
            return Failure(baseResponse.message.toString());
          }
        } catch (e) {
          return Failure("Mapping error: $e");
        }
      case NetworkError(message: final msg):
        return Failure(msg);
      case NetworkLoading():
        return const Loading();
    }
  }
}
