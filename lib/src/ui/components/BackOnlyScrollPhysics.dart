import 'package:flutter/material.dart';

class BackOnlyScrollPhysics extends ScrollPhysics {
  final PageController controller;

  const BackOnlyScrollPhysics({required this.controller, super.parent});

  @override
  BackOnlyScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return BackOnlyScrollPhysics(controller: controller, parent: buildParent(ancestor));
  }

  @override
  double applyBoundaryConditions(ScrollMetrics position, double value) {
    final currentPage = controller.page ?? controller.initialPage.toDouble();

    // Swipe forward (trying to increase page)
    if (value > position.pixels) {
      return value - position.pixels; // block forward
    }
    // Allow backward
    return 0.0;
  }
}
