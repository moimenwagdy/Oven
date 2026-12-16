import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oven/providers/cart_provider/cart_notifier.dart';
import 'package:oven/providers/cart_provider/cart_style_provider.dart';

class CartStyleSelector extends ConsumerWidget {
  const CartStyleSelector({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final cartStyle = ref.watch(cartStyleProvider).value;
    final theme = Theme.of(context);
    final cartStyleNotifier = ref.read(cartStyleProvider.notifier);
    final cartItems = ref.watch(cartProvider).value;

    if (cartItems != null && cartItems.isEmpty) {
      return SizedBox.shrink();
    }

    return Row(
      children: [
        GestureDetector(
          onTap: () {
            if (cartStyle == false) {
              cartStyleNotifier.toList();
            } else {
              cartStyleNotifier.toGrid();
            }
          },
          child: Icon(
            cartStyle == false ? Icons.list_alt_sharp : Icons.grid_view,
            color: theme.colorScheme.primary,
          ),
        ),
      ],
    );
  }
}
