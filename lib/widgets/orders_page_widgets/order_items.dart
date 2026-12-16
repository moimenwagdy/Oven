import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:oven/models/order_item.dart';
import 'package:oven/providers/recent_orders_provider/highlight_order_provider.dart';
import 'package:oven/providers/recent_orders_provider/recent_orders_provider.dart';
import 'package:oven/widgets/custom_widgets/custom_global_button.dart';
import 'package:oven/widgets/orders_page_widgets/recent_orders_item.dart';

class OrderItems extends ConsumerStatefulWidget {
  final List<OrderItem> ordersList;
  const OrderItems({super.key, required this.ordersList});

  @override
  ConsumerState<OrderItems> createState() => _OrderItemsState();
}

class _OrderItemsState extends ConsumerState<OrderItems> {
  final _itemScrollController = ItemScrollController();

  @override
  void initState() {
    super.initState();
    // The id is usually set before this page is built (tap -> context.go),
    // so ref.listen alone would miss it. Handle the initial value here.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _scrollToOrder(ref.read(highlightOrderProviderProvider));
    });
  }

  Future<void> _scrollToOrder(String? id) async {
    if (id == null || !_itemScrollController.isAttached) return;
    final index = widget.ordersList.indexWhere((o) => o.id == id);
    if (index == -1) return; // hidden by the current filter

    // Always start from the top so the animation direction is consistent.
    _itemScrollController.jumpTo(index: 0);
    if (index == 0) return;

    // Let the jump settle for one frame before animating.
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted || !_itemScrollController.isAttached) return;

    _itemScrollController.scrollTo(
      index: index,
      alignment: 0.1,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Handles the id changing while this page is already on screen.
    ref.listen<String?>(
      highlightOrderProviderProvider,
      (prev, next) => _scrollToOrder(next),
    );
    final idToHighlight = ref.watch(highlightOrderProviderProvider);

    return Column(
      children: [
        Expanded(
          child: ScrollablePositionedList.builder(
            itemScrollController: _itemScrollController,
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: widget.ordersList.length,
            itemBuilder: (context, index) {
              final orderItem = widget.ordersList[index];
              final highlight = orderItem.id == idToHighlight;

              return TweenAnimationBuilder<Color?>(
                key: ValueKey('${orderItem.id}_$highlight'),
                tween: ColorTween(
                  begin: highlight
                      ? Colors.black.withValues(alpha: 0.3)
                      : Colors.transparent,
                  end: Colors.transparent,
                ),
                duration: const Duration(seconds: 1),
                builder: (context, color, child) => Container(
                  foregroundDecoration: BoxDecoration(color: color),
                  child: child,
                ),
                child: RecentOrdersItem(orderItem: orderItem),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: CustomGlobalButton(
            child: const Text("Reset"),
            onPressed: () =>
                ref.read(recentOrdersListProvider.notifier).reset(),
          ),
        ),
      ],
    );
  }
}
