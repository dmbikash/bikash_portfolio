import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';

class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  const ResponsiveContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints:
        const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
        child: Padding(
          padding:
          const EdgeInsets.symmetric(horizontal: AppConstants.spacingM),
          child: child,
        ),
      ),
    );
  }
}
