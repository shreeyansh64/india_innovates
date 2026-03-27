import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';

/// Horizontal padding + max width for phone / tablet layouts.
class ResponsivePageContent extends StatelessWidget {
  const ResponsivePageContent({
    super.key,
    required this.child,
    this.top = 8,
    this.bottom = 24,
  });

  final Widget child;
  final double top;
  final double bottom;

  @override
  Widget build(BuildContext context) {
    final pad = AppSpacing.pagePaddingX(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(pad, top, pad, bottom),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: AppSpacing.innerMaxWidth(context),
          ),
          child: child,
        ),
      ),
    );
  }
}
