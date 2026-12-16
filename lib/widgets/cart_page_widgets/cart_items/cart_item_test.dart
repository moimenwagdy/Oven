import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oven/providers/cart_provider/cart_notifier.dart';
import 'package:oven/utils/constants/colors.dart';
import 'package:oven/utils/helpers/screen_dimensions_extensions.dart';
import 'package:oven/widgets/cart_page_widgets/cart_item_bottom_section_options/cart_item_bottom_section_options_buttons.dart';
import 'package:oven/widgets/custom_widgets/add_to_cart_buttons/quantity_field_and_increase_decrease_circle_buttons.dart';

class CartItemTest extends ConsumerStatefulWidget {
  final TextEditingController controller;
  final TextEditingController commentController;
  final CartItem cartItem;

  const CartItemTest({
    super.key,
    required this.cartItem,
    required this.controller,
    required this.commentController,
  });

  @override
  ConsumerState<CartItemTest> createState() => _CartItemTestState();
}

class _CartItemTestState extends ConsumerState<CartItemTest> {
  @override
  void initState() {
    if (widget.cartItem.comment != null) {
      widget.commentController.text = widget.cartItem.comment!;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final currentItem = ref.watch(
      cartProvider.select(
        (state) => state.value?.firstWhere((e) => e.id == widget.cartItem.id),
      ),
    );
    print(widget.cartItem.image);
    widget.controller.text = currentItem!.quantity.toString();
    final stringifiedPrice = widget.cartItem.price.toStringAsFixed(1);
    final amount = (widget.cartItem.price * widget.cartItem.quantity)
        .toStringAsFixed(1);
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.all(context.isSmallDevice ? 2.5 : 5),
      padding: EdgeInsets.symmetric(
        horizontal: context.isSmallDevice ? 5 : 5,
        vertical: 5,
      ),
      height: context.isSmallDevice ? 95 : 105,
      decoration: BoxDecoration(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SizedBox(
                width: context.isSmallDevice ? 75.w : 80.w,
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(8),
                  child: Image.asset(
                    widget.cartItem.productImage,
                    // "lib/assets/productsImages/CAT Vienna Bread.jpg",
                  ),
                ),
              ),
              SizedBox(width: context.isSmallDevice ? 5 : 10),
              Container(
                constraints: BoxConstraints(minWidth: 120.w, maxWidth: 130.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 5,
                  children: [
                    Text(
                      widget.cartItem.title,
                      style: context.isSmallDevice
                          ? Theme.of(
                              context,
                            ).textTheme.labelLarge?.copyWith(fontSize: 13)
                          : theme.textTheme.labelLarge,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      textAlign: TextAlign.start,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      spacing: 10,
                      children: [
                        Text(
                          "$stringifiedPrice EGP",
                          style: Theme.of(
                            context,
                          ).textTheme.labelLarge?.copyWith(color: primary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Column(
            spacing: context.isSmallDevice ? 5 : 10,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.end,
                spacing: context.isSmallDevice ? 5 : 10,
                children: [
                  QuantityFieldAndIncreaseDecreaseCircleButtons(
                    key: const ValueKey("cart_quantity_controller"),
                    controller: widget.controller,
                    id: widget.cartItem.id,
                    price: widget.cartItem.price,
                    title: widget.cartItem.title,
                    allowAttachImage: widget.cartItem.allowAttachImage,
                    productImage: widget.cartItem.productImage,
                  ),
                  CartItemBottomSectionOptionsButtons(
                    id: widget.cartItem.id,
                    commentController: widget.commentController,
                    allowAttachImage: widget.cartItem.allowAttachImage,
                  ),
                ],
              ),
              Text(
                "$amount EGP",
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
