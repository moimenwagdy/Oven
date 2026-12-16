import 'package:flutter/material.dart';
import 'package:oven/utils/helpers/screen_dimensions_extensions.dart';

class LoginWithGoogleAppleFacebookIconsFrame extends StatelessWidget {
  const LoginWithGoogleAppleFacebookIconsFrame({
    super.key,
    required this.imgSource,
    required this.width,
    this.iconColor,
    required this.brand,
    required this.onTap,
  });
  final String imgSource;
  final Color? iconColor;
  final double width;
  final String brand;
  final GestureTapCallback onTap;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      spacing: 5,
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: BoxBorder.all(
              color: theme.colorScheme.onSurface.withValues(
                alpha: context.isDarkMode ? .15 : .09,
              ),
            ),
          ),
          child: Center(
            child: GestureDetector(
              onTap: onTap,
              child: Image.asset(imgSource, width: width, color: iconColor),
            ),
          ),
        ),
        Text(brand, style: theme.textTheme.labelSmall),
      ],
    );
  }
}
