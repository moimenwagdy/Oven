import 'package:flutter/material.dart';
import 'package:oven/utils/helpers/screen_dimensions_extensions.dart';

class AccountPageWidgetChildContainerItem extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final String? title;
  final bool? isLogout;
  const AccountPageWidgetChildContainerItem({
    super.key,
    required this.icon,
    this.onTap,
    this.title,
    this.isLogout = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        margin: EdgeInsets.only(bottom: 10),
        height: context.isSmallDevice ? 50 : 60,
        decoration: BoxDecoration(
          color: theme.colorScheme.onSurface.withValues(
            alpha: context.isDarkMode ? .15 : .05,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              spacing: 20,
              children: [
                Icon(
                  icon,
                  size: context.isSmallDevice ? 15 : 20,
                  color: theme.colorScheme.primary,
                ),
                Text(
                  title!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: context.isSmallDevice ? 14 : 16,
                  ),
                ),
              ],
            ),
            if (!isLogout!)
              Icon(
                Icons.arrow_forward_ios,
                size: context.isSmallDevice ? 15 : 20,
                color: theme.colorScheme.primary,
              ),
          ],
        ),
      ),
    );
  }
}
