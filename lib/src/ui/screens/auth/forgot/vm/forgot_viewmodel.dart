import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_injections/flutter_injections.dart';
import 'package:flutter_riverpod/legacy.dart';

class ForgotViewModel extends ChangeNotifier {
  final AuthRepo _authRepo;

  // Controllers for UI
  final TextEditingController emailController;

  String? emailError;
  String? generalError; // for API errors

  UIResult<String>? forgotPasswordResult;

  ForgotViewModel(this._authRepo)
    : emailController = TextEditingController(text: "m.waleed@servicemycar.com");

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  bool _validate() {
    final email = emailController.text.trim();
    bool isValid = true;

    // Email validation
    if (email.isEmpty) {
      emailError = "Email cannot be empty";
      isValid = false;
    } else if (!RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(email)) {
      emailError = "Enter a valid email";
      isValid = false;
    } else {
      emailError = null;
    }

    notifyListeners();
    return isValid;
  }

  Future<UIResult<String>> sendForgotPasswordRequestNoState(
    String email,
  ) async {
    var result = await _authRepo.sendForgotPassword(email);
    return result;
  }

  Future<void> sendForgotPasswordRequest() async {
    if (!_validate()) return;

    forgotPasswordResult = Loading();
    notifyListeners();

    final email = emailController.text.trim();

    forgotPasswordResult = await _authRepo.sendForgotPassword(email);

    notifyListeners();
  }

  /// Riverpod provider
  /// Using autoDispose to avoid memory leaks when screen is popped
  static final provider = ChangeNotifierProvider.autoDispose<ForgotViewModel>((
    ref,
  ) {
    final repo = FlutterInjections.get<AuthRepo>();
    return ForgotViewModel(repo);
  });

  void clearForgotPasswordResult() {
    forgotPasswordResult = null;
    notifyListeners();
  }
}
