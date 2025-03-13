import 'package:flutter/material.dart';

class StateConditionalBuilder extends StatelessWidget implements PreferredSizeWidget {
  final bool loadingCondition, errorCondition;
  final WidgetBuilder loadingBuilder, errorBuilder;
  final WidgetBuilder? fallback;

  const StateConditionalBuilder({
    super.key,
    required this.loadingCondition,
    required this.errorCondition,
    required this.errorBuilder,
    required this.loadingBuilder,
    this.fallback,
  });

  @override
  Widget build(BuildContext context) {
    if (loadingCondition) {
      return loadingBuilder(context);
    } else {
      if (errorCondition) {
        return errorBuilder(context);
      } else {
        if (fallback != null) {
          return fallback!(context);
        } else {
          return const SizedBox.shrink();
        }
      }
    }
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
