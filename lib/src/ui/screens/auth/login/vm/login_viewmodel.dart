import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_injections/flutter_injections.dart';
import 'package:flutter_riverpod/legacy.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthRepo _authRepo;

  // Controllers for UI
  final TextEditingController emailController;
  final TextEditingController passwordController;

  // State
  String? emailError;
  String? passwordError;
  UserModel? user;
  UIResult<UserModel>? loginResult;

  LoginViewModel(this._authRepo)
    : emailController = TextEditingController(text: "m.waleed@servicemycar.com"),
      passwordController = TextEditingController(text: "123456789");

  /// Dispose controllers to prevent memory leaks
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  /// Validate email & password separately
  bool _validate() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    bool isValid = true;

    // Email validation
    if (email.isEmpty) {
      emailError = "Email/Employee ID cannot be empty";
      isValid = false;
    }
    // else if (!RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(email)) {
    //   emailError = "Enter a valid email";
    //   isValid = false;
    // }
    else {
      emailError = null;
    }

    // Password validation
    if (password.isEmpty) {
      passwordError = "Password cannot be empty";
      isValid = false;
    } else if (password.length < 6) {
      passwordError = "Password must be at least 6 characters";
      isValid = false;
    } else {
      passwordError = null;
    }

    notifyListeners();
    return isValid;
  }

  /// Login function
  Future<void> login() async {
    if (!_validate()) return;

    loginResult = Loading();
    notifyListeners();

    final result = await _authRepo.login(
      emailController.text.trim(),
      passwordController.text.trim(),
    );

    if (result is Success<UserModel>) {
      final preferenceManager = FlutterInjections.get<PreferenceManager>();
      await preferenceManager.saveUser(result.data);
    }

    loginResult = result;
    notifyListeners();
  }

  /// Riverpod provider
  /// Using autoDispose to avoid memory leaks when screen is popped
  static final provider = ChangeNotifierProvider.autoDispose<LoginViewModel>((
    ref,
  ) {
    final repo = FlutterInjections.get<AuthRepo>();
    return LoginViewModel(repo);
  });
}
