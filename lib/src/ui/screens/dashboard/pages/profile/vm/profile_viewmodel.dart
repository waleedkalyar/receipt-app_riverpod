import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_injections/flutter_injections.dart';
import 'package:flutter_riverpod/legacy.dart';

class ProfileViewModel extends ChangeNotifier {
  final AuthRepo _authRepo;
  final PreferenceManager _preferenceManager;

  ProfileViewModel(this._authRepo, this._preferenceManager) {
    _user = _preferenceManager.getUser();
  }

  UserModel? _user;

  UserModel? get user => _user;

  Future<void> logout() async {
    var result = await _authRepo.logout();

    if (result is Success) {
      _preferenceManager.clearUser();
      _user = null; // update state
      notifyListeners(); // notify listeners so UI can navigate
    }
  }

  /// Riverpod provider
  /// Using autoDispose to avoid memory leaks when screen is popped
  static final provider = ChangeNotifierProvider.autoDispose<ProfileViewModel>((
    ref,
  ) {
    final repo = FlutterInjections.get<AuthRepo>();
    final preferenceManager = FlutterInjections.get<PreferenceManager>();
    return ProfileViewModel(repo, preferenceManager);
  });
}
