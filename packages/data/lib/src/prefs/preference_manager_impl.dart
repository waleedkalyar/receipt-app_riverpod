import 'package:data/src/prefs/preferences.dart';
import 'package:domain/library.dart';

class PreferenceManagerImpl implements PreferenceManager {
  final Preferences _prefs = Preferences();

  @override
  Future<void> clearUser() => _prefs.clearUser();

  @override
  UserModel? getUser() => _prefs.getUser();

  @override
  int userId() => int.parse(_prefs.getUser()?.userId ?? "-1");

  @override
  Future<void> saveUser(UserModel user) => _prefs.saveUser(user);

  @override
  Future<void> clearAll() => _prefs.clearAll();

  @override
  Future<void> clearToken() => _prefs.clearToken();

  @override
  String? getToken() => _prefs.getToken();

  @override
  Future<void> saveToken(String token) => _prefs.saveToken(token);


}
