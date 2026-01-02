import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_injections/flutter_injections.dart';
import 'package:flutter_riverpod/legacy.dart';

class UpdatePasswordViewmodel extends ChangeNotifier {
  final AuthRepo _authRepo;

  // Controllers for UI
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;

  String? passwordError;
  String? confirmPasswordError;

  UIResult<String>? updatePasswordResult;

  UpdatePasswordViewmodel(this._authRepo)
    : passwordController = TextEditingController(text: ""),
      confirmPasswordController = TextEditingController(text: "");

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  bool _validate() {
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();
    bool isValid = true;

    // Email validation
    if (password.isEmpty) {
      passwordError = "Password cannot be empty";
      isValid = false;
    } else if (password.length < 8) {
      passwordError = "Password must be at least 8 characters";
      isValid = false;
    } else if (confirmPassword != password) {
      confirmPasswordError = "Passwords do not match";
      isValid = false;
    } else {
      passwordError = null;
      confirmPasswordError = null;
    }

    notifyListeners();
    return isValid;
  }

  Future<void> updatePassword(String email, String resetToken,) async {
    if (!_validate()) return;

    updatePasswordResult = Loading();
    notifyListeners();

    final password = passwordController.text.trim();

    updatePasswordResult = await _authRepo.resetPassword(email, resetToken,password);

    notifyListeners();
  }

  /// Riverpod provider
  /// Using autoDispose to avoid memory leaks when screen is popped
  static final provider =
      ChangeNotifierProvider.autoDispose<UpdatePasswordViewmodel>((ref) {
        final repo = FlutterInjections.get<AuthRepo>();
        return UpdatePasswordViewmodel(repo);
      });

  void clearState() {
    updatePasswordResult = null;
    notifyListeners();
  }
}
