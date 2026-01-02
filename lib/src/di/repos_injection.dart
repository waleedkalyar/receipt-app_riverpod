import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_injections/flutter_injections.dart';

class ReposInjection extends StatelessWidget {
  final Widget child;

  const ReposInjection({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return FlutterInjectionsWidget(
      builder: (_) => child,
      injections: [...dataInjections],
    );
  }
}
