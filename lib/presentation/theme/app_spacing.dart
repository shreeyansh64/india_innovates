import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Responsive padding and width limits used across the app.
abstract final class AppSpacing {
  static double pagePaddingX(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return (w * 0.048).clamp(16.0, 28.0);
  }

  static EdgeInsets pageInsets(
    BuildContext context, {
    double top = 8,
    double bottom = 24,
  }) {
    final x = pagePaddingX(context);
    return EdgeInsets.fromLTRB(x, top, x, bottom);
  }

  /// Inner content width after horizontal padding, capped for large screens.
  static double innerMaxWidth(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final pad = pagePaddingX(context);
    return math.max(0.0, math.min(w - 2 * pad, 680));
  }
}
