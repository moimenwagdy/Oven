import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oven/providers/current_session_provider/current_session_provider.dart';
import 'package:oven/providers/recent_orders_provider/recent_order_filter_provider.dart';
import 'package:oven/providers/recent_orders_provider/recent_orders_provider.dart';
import 'package:oven/widgets/custom_widgets/not_logged_in_card.dart';
import 'package:oven/widgets/custom_widgets/spinner.dart';
import 'package:oven/widgets/orders_page_widgets/order_items.dart';

class OrdersPage extends ConsumerWidget {
  const OrdersPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsync = ref.watch(recentOrdersListProvider);
    final selectedFilter = ref.watch(ordersFilterProvider);
    final isLoggedIn = ref.watch(
      currentSessionProvider.select((session) => session != null),
    );
    return ordersAsync.when(
      loading: () => const SmallSpinner(),
      error: (e, _) => const Center(child: Text("")),
      data: (ordersList) {
        final sortedList = [...ordersList]
          ..sort((a, b) => b.date.compareTo(a.date));
        final usableList = selectedFilter != null
            ? sortedList
                  .where((order) => order.status == selectedFilter)
                  .toList()
            : sortedList;

        if (!isLoggedIn) {
          return Center(child: NotLoggedInCard(extendHeight: true));
        }

        return RefreshIndicator(
          onRefresh: () async {},
          child: usableList.isEmpty
              ? Center(
                  child: Text(
                    "No Orders Yet",
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                )
              : OrderItems(ordersList: usableList),
        );
      },
    );
  }
}
