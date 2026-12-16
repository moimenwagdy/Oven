import 'package:flutter/material.dart';

class ProfileDataErrorMessage extends StatelessWidget {
  final String errorMessage;
  const ProfileDataErrorMessage({super.key, required this.errorMessage});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      errorMessage,
      style: theme.textTheme.labelSmall?.copyWith(
        color: theme.colorScheme.error,
      ),
    );
  }
}
