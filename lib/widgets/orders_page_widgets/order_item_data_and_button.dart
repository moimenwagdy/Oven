import 'package:flutter/material.dart';
import 'package:oven/utils/helpers/localization_extension.dart';
import 'package:oven/utils/helpers/screen_dimensions_extensions.dart';
import 'package:oven/widgets/orders_page_widgets/edit_order_action_button.dart';
import 'package:oven/widgets/orders_page_widgets/order_item_button.dart';
import 'package:oven/widgets/orders_page_widgets/recent_order_date_information.dart';
import 'package:oven/models/order_item.dart';

class OrderItemDataAndButton extends StatelessWidget {
  final OrderItem orderItem;

  const OrderItemDataAndButton({super.key, required this.orderItem});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.max,
      spacing: 5,
      children: [
        Container(
          width: 150,
          padding: EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: theme.colorScheme.onSurface.withValues(
              alpha: context.isDarkMode ? .15 : .1,
            ),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Column(
            children: [
              Text(
                " ${context.l10n.itemsCount} ${orderItem.itemsList.length}",
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
              Text(
                "${orderItem.totalCost.toStringAsFixed(2)} ${context.l10n.le}",
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        Column(
          spacing: 5,
          children: [
            RecentOrderDateDeliveryInformationButton(
              date: orderItem.date,
              deliveryDate: orderItem.deliveryDate!,
              status: orderItem.status,
            ),
            OrderItemActionButton(
              cartData: orderItem.cartData,
              id: orderItem.id,
              status: orderItem.status,
            ),
            if (orderItem.status == "Preparing")
              EditOrderActionButton(
                cartData: orderItem.cartData,
                id: orderItem.id,
                status: orderItem.status,
              ),
          ],
        ),
      ],
    );
  }
}
