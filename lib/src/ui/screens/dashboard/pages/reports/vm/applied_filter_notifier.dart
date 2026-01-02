import 'package:domain/library.dart';
import 'package:flutter_injections/flutter_injections.dart';
import 'package:flutter_riverpod/legacy.dart';

class AppliedFiltersNotifier extends StateNotifier<FilterParamsModel?> {
  final PreferenceManager _preferenceManager;

  AppliedFiltersNotifier(this._preferenceManager) : super(null);

  void apply(FilterParamsModel params) {
    state = params; // user pressed search → publish params
  }

  void clear() {
    state = FilterParamsModel.defaultParams(_preferenceManager.getUser()?.userId);
  }
}

final appliedFiltersProvider = StateNotifierProvider<
  AppliedFiltersNotifier,
  FilterParamsModel?
>((ref) => AppliedFiltersNotifier(FlutterInjections.get<PreferenceManager>()));
