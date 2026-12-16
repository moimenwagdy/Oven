import 'package:flutter/material.dart';
import 'package:oven/utils/helpers/screen_dimensions_extensions.dart';

class CartCountItem extends StatelessWidget {
  final String countKey;
  final String countValue;
  const CartCountItem({
    super.key,
    required this.countValue,
    required this.countKey,
  });
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      width: context.screenWidth * .80,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            constraints: BoxConstraints(minWidth: 130),
            child: Text(
              countKey,
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
          SizedBox(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  countValue,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: theme.colorScheme.onSurface),
                ),
                SizedBox(width: 5),
                Text(
                  "EGP",
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
