import 'package:flutter/material.dart';
import 'package:oven/utils/helpers/localization_extension.dart';
import 'package:oven/utils/helpers/screen_dimensions_extensions.dart';
import 'package:oven/widgets/orders_page_widgets/aligned_text.dart';
import 'package:oven/widgets/orders_page_widgets/order_content_image_and_comment_icons.dart';
import 'package:oven/models/order_item.dart';

class OrderItemContent extends StatefulWidget {
  final OrderItem orderItem;
  const OrderItemContent({super.key, required this.orderItem});
  @override
  State<OrderItemContent> createState() => _OrderItemContentState();
}

class _OrderItemContentState extends State<OrderItemContent> {
  late final ScrollController _scrollController;
  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      spacing: 5,
      children: [
        Text(
          context.l10n.orderItems,
          style: theme.textTheme.labelLarge?.copyWith(fontSize: 10),
        ),
        Expanded(
          child: Scrollbar(
            scrollbarOrientation: context.isArabic
                ? ScrollbarOrientation.right
                : ScrollbarOrientation.left,
            thumbVisibility: true,
            controller: _scrollController,
            child: Container(
              margin: EdgeInsets.only(
                left: context.isArabic ? 0 : 10,
                right: context.isArabic ? 10 : 0,
              ),
              child: Container(
                width: 160,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  color: theme.colorScheme.onSurface.withValues(
                    alpha: context.isDarkMode ? .15 : .05,
                  ),
                ),
                child: ListView.separated(
                  separatorBuilder: (context, index) {
                    return Container(
                      height: 2,
                      width: double.infinity,
                      color: theme.colorScheme.surface,
                    );
                  },
                  controller: _scrollController,
                  physics: const ClampingScrollPhysics(),
                  itemCount: widget.orderItem.cartData.length,
                  itemBuilder: (context, index) {
                    final item = widget.orderItem.cartData[index];
                    return Container(
                      constraints: BoxConstraints(minHeight: 40),
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: AlignedText(text: item.title),
                            ),
                          ),
                          OrderContentImageAndCommentIcons(item: item),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
