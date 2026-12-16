import 'package:flutter/material.dart';

class CustomGlobalButton extends StatelessWidget {
  final Object child;
  final VoidCallback onPressed;

  const CustomGlobalButton({
    super.key,
    required this.child,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final Widget buttonChild;
    final theme = Theme.of(context);

    if (child is String) {
      buttonChild = Text(
        child as String,
        style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.onPrimary,
        ),
      );
    } else if (child is Widget) {
      buttonChild = child as Widget;
    } else {
      throw ArgumentError(
        'CustomGlobalButton child must be either a String or a Widget',
      );
    }
    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: theme.colorScheme.primary,
        side: BorderSide(color: theme.colorScheme.primary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      onPressed: onPressed,
      child: buttonChild,
    );
  }
}
