import 'package:domain/library.dart';

abstract class PreferenceManager {
  Future<void> saveUser(UserModel user);

  UserModel? getUser();

  int userId();

  Future<void> clearUser();

  Future<void> saveToken(String token);

  String? getToken();

  Future<void> clearToken();

  Future<void> clearAll();

}
