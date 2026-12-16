import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:oven/models/order_item.dart';
import 'package:oven/providers/pop_provider/pop_provider.dart';
import 'package:oven/providers/recent_orders_provider/highlight_order_provider.dart';
import 'package:oven/utils/constants/colors.dart';
import 'package:oven/utils/helpers/date_reformate.dart';
import 'package:oven/utils/helpers/screen_dimensions_extensions.dart';

class TomorrowOrdersHomePageCard extends ConsumerWidget {
  final List<OrderItem> tomorrowsOrders;
  const TomorrowOrdersHomePageCard({super.key, required this.tomorrowsOrders});

  @override
  Widget build(BuildContext context, ref) {
    final theme = Theme.of(context);

    final primaryColor = theme.colorScheme.primary;
    return Column(
      children: [
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              child: Text("Upcoming orders", style: theme.textTheme.labelLarge),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: context.screenWidth * .95,
              constraints: BoxConstraints(minHeight: 120, maxHeight: 120),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    primaryColor.withValues(alpha: .10),
                    primaryColor.withValues(alpha: 0.05),
                  ],
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          spacing: 10,
                          children: [
                            ...tomorrowsOrders!.map(
                              (ele) => GestureDetector(
                                onTap: () {
                                  ref
                                      .read(
                                        highlightOrderProviderProvider.notifier,
                                      )
                                      .setHighLightOrderId(ele.id);
                                  context.go("/orders");
                                  ref
                                      .read(navigationIndexProvider.notifier)
                                      .setNavigationIndex(2);
                                },
                                child: Container(
                                  width: 230,
                                  height: double.infinity,
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: 30,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              reformatDate(context, ele.date),
                                              style: Theme.of(
                                                context,
                                              ).textTheme.headlineLarge,
                                            ),
                                            Text(
                                              ele.status,
                                              style: theme.textTheme.labelSmall
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.bold,
                                                  )
                                                  .copyWith(color: primary),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        height: 65,
                                        width: double.infinity,
                                        child: ClipRRect(
                                          child: Wrap(
                                            alignment: WrapAlignment.start,
                                            direction: Axis.horizontal,
                                            spacing: 2,
                                            runSpacing: 2,
                                            verticalDirection:
                                                VerticalDirection.down,
                                            children: [
                                              ...ele.itemsList.map(
                                                (item) => SizedBox(
                                                  width: 80,
                                                  child: Text(
                                                    item,
                                                    style: theme
                                                        .textTheme
                                                        .labelLarge
                                                        ?.copyWith(
                                                          fontSize: 10,
                                                        ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
