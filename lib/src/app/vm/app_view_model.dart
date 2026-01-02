import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_injections/flutter_injections.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class AppViewModel extends ChangeNotifier {
  final PreferenceManager _preferenceManager;

  AppViewModel(this._preferenceManager);

  bool get isAuthenticated =>
      _preferenceManager.getUser() != null &&
      !_preferenceManager.getUser()?.userId.isNullOrEmpty();

  static final provider = ChangeNotifierProvider.autoDispose<AppViewModel>((
    ref,
  ) {
    final prefs = FlutterInjections.get<PreferenceManager>();
    var vm = AppViewModel(prefs);
    return vm;
  });
}
