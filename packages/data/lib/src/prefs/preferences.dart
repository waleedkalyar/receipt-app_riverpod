import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:domain/library.dart'; // For UserModel

class Preferences {
  static final Preferences _instance = Preferences._internal();
  factory Preferences() => _instance;
  Preferences._internal();

  static const String _cachedUserKey = 'cached_user';
  static const String _cachedTokenKey = 'cached_token';

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

 static getInstance() => _instance;

  // Save user
  Future<void> saveUser(UserModel user) async {
    final jsonStr = jsonEncode(user.toJson());
    await _prefs?.setString(_cachedUserKey, jsonStr);
  }

  Future<void> saveToken(String token) async {
    await _prefs?.setString(_cachedTokenKey, token);
  }

  String? getToken() {
    return _prefs?.getString(_cachedTokenKey);
  }

 Future<void> clearToken() async {
    await _prefs?.remove(_cachedTokenKey);
  }

  Future<void> clearAll() async {
    await clearToken();
    await clearUser();
  }


  // Get user
  UserModel? getUser() {
    final jsonStr = _prefs?.getString(_cachedUserKey);
    if (jsonStr == null) return null;
    final Map<String, dynamic> json = jsonDecode(jsonStr);
    return UserModel.fromJson(json);
  }

  // Remove user
  Future<void> clearUser() async {
    await _prefs?.remove(_cachedUserKey);
  }
}
