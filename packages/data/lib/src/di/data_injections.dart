import 'package:data/src/prefs/preference_manager_impl.dart';
import 'package:data/src/repos/auth_repo_impl.dart';
import 'package:data/src/repos/invoices_repo_impl.dart';
import 'package:data/src/repos/receipts_repo_impl.dart';
import 'package:domain/library.dart';
import 'package:flutter_injections/flutter_injections.dart';

final List<Inject<Object>> dataInjections = [
  Inject<PreferenceManager>((i) => PreferenceManagerImpl()),
  Inject<AuthRepo>(
    (i) => AuthRepoImpl(FlutterInjections.get<PreferenceManager>()),
  ),
  Inject<ReceiptsRepo>(
    (i) => ReceiptsRepoImpl(FlutterInjections.get<PreferenceManager>()),
  ),
  Inject<InvoicesRepo>(
    (i) => InvoicesRepoImpl(FlutterInjections.get<PreferenceManager>()),
  ),
];
