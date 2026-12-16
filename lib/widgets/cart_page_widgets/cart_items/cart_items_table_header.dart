import 'package:flutter/material.dart';
import 'package:oven/utils/helpers/localization_extension.dart';
import 'package:oven/utils/helpers/screen_dimensions_extensions.dart';

class CartItemsTableHeader extends StatelessWidget {
  const CartItemsTableHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.only(top: 8),
      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
      color: theme.colorScheme.secondary,
      child: Row(
        children: [
          SizedBox(width: 5),
          SizedBox(
            width: (context.screenWidth - 26) * .34,
            // width: (context.screenWidth - 26) * .305,
            child: Text(
              context.l10n.description,
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.onPrimary,
                fontSize: context.isArabic ? 11 : 12,
              ),
            ),
          ),
          SizedBox(
            width: (context.screenWidth - 26) * .17,
            child: Text(
              textAlign: context.isArabic ? TextAlign.start : TextAlign.center,
              context.l10n.receiptUnitPrice,
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.onPrimary,
                fontSize: context.isArabic ? 10 : 11,
              ),
            ),
          ),
          SizedBox(width: 5),
          SizedBox(
            width: (context.screenWidth - 26) * .16,
            child: Text(
              textAlign: TextAlign.center,
              context.l10n.receiptAmount,
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.onPrimary,
                fontSize: context.isArabic ? 10 : 11,
              ),
            ),
          ),
          Expanded(
            child: SizedBox(
              child: Text(
                textAlign: TextAlign.center,
                context.l10n.receiptQuantity,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onPrimary,
                  fontSize: context.isArabic ? 11 : 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
