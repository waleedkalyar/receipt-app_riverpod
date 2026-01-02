import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_injections/flutter_injections.dart';
import 'package:flutter_riverpod/legacy.dart';

class VerifyOtpViewmodel extends ChangeNotifier {
  final AuthRepo _authRepo;

  // Controllers for UI
  final TextEditingController otpController;

  String? emailError;
  String? generalError; // for API errors

  UIResult<String>? verifyOtpResult;

  VerifyOtpViewmodel(this._authRepo)
    : otpController = TextEditingController(text: "");

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  bool _validate() {
    final otp = otpController.text.trim();
    bool isValid = true;

    // Email validation
    if (otp.isEmpty) {
      emailError = "Otp cannot be empty";
      isValid = false;
    } else if (otp.length < 4) {
      emailError = "Enter a valid otp";
      isValid = false;
    } else {
      emailError = null;
    }

    notifyListeners();
    return isValid;
  }

  Future<void> sendVerifyOtpRequest(String email) async {
    if (!_validate()) return;

    verifyOtpResult = Loading();
    notifyListeners();

    final otp = otpController.text.trim();

    verifyOtpResult = await _authRepo.verifyOtp(email, otp);

    notifyListeners();
  }

  /// Riverpod provider
  /// Using autoDispose to avoid memory leaks when screen is popped
  static final provider =
      ChangeNotifierProvider.autoDispose<VerifyOtpViewmodel>((ref) {
        final repo = FlutterInjections.get<AuthRepo>();
        return VerifyOtpViewmodel(repo);
      });

  void clearState() {
    verifyOtpResult = null;
    notifyListeners();
  }
}
