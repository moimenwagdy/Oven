import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:oven/widgets/orders_page_widgets/edit_countdown_text.dart';

class EditOrderAppBar extends StatelessWidget implements PreferredSizeWidget {
  const EditOrderAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final onCartPage =
        GoRouterState.of(context).uri.path == '/cart'; // your cart path
    final theme = Theme.of(context);

    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: theme.colorScheme.error,
      title: const Row(
        children: [
          Icon(Icons.timer_outlined),
          SizedBox(width: 8),
          EditCountdownText(),
        ],
      ),
      actions: [
        if (!onCartPage)
          TextButton.icon(
            onPressed: () =>
                context.go('/cart'), // or push, depending on your nav
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
            label: const Text(
              'Go to cart',
              style: TextStyle(color: Colors.white),
            ),
          ),
      ],
    );
  }
}
