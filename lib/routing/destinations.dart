import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:oven/utils/helpers/localization_extension.dart';

List<NavigationDestination> destinations(BuildContext context) {
  final location = GoRouterState.of(context).uri.toString();
  final isCart = location.contains("/cart");
  final theme = Theme.of(context);
  final basicSelectedIconColor = theme.colorScheme.primary;
  final selectedButCartIconColor = theme.colorScheme.onSurface;
  final selectedIconColor = isCart
      ? selectedButCartIconColor
      : basicSelectedIconColor;
  final double basicIconSize = 30;
  final double selectedButCartIconSize = 25;
  final double selectedIconSized = isCart
      ? selectedButCartIconSize
      : basicIconSize;

  return [
    NavigationDestination(
      label: context.l10n.home,
      icon: const Icon(Icons.home, size: 25),
      selectedIcon: Icon(
        Icons.home,
        color: selectedIconColor,
        size: selectedIconSized,
      ),
    ),
    NavigationDestination(
      label: context.l10n.products,
      icon: const Icon(Icons.food_bank, size: 25),
      selectedIcon: Icon(
        Icons.food_bank,
        color: selectedIconColor,
        size: selectedIconSized,
      ),
    ),
    NavigationDestination(
      label: context.l10n.orders,
      icon: const Icon(Icons.list, size: 25),
      selectedIcon: Icon(
        Icons.list,
        color: selectedIconColor,
        size: selectedIconSized,
      ),
    ),
    NavigationDestination(
      label: context.l10n.account,
      icon: const Icon(Icons.person, size: 25),
      selectedIcon: Icon(
        Icons.person,
        color: selectedIconColor,
        size: selectedIconSized,
      ),
    ),
  ];
}
