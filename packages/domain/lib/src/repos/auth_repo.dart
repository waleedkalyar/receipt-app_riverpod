import '../models/user_model.dart';
import '../results/ui_result.dart';

abstract class AuthRepo {
  Future<UIResult<UserModel>> login(String email, String password);

  Future<UIResult<String>> logout();

  Future<UIResult<String>> sendForgotPassword(String email);

  Future<UIResult<String>> verifyOtp(String email, String otp);

  Future<UIResult<String>> resetPassword(
    String email,
    String resetToken,
    String password,
  );
}
