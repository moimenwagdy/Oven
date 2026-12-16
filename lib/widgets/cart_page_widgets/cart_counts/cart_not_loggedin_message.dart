import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CartNotLoggedinMessage extends StatelessWidget {
  const CartNotLoggedinMessage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Wrap(
          alignment: WrapAlignment.center,
          children: [
            Text(
              "Please ",
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
            GestureDetector(
              onTap: () {
                context.go("/login/currentMerchant");
              },
              child: Text(
                "Login",
                style: TextStyle(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(
              " to confirm order!",
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}
