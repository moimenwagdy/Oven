import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:oven/providers/cart_provider/cart_notifier.dart';
import 'package:oven/providers/recent_orders_provider/order_edit_session_provider.dart';
import 'package:oven/providers/recent_orders_provider/recent_orders_provider.dart';
import 'package:oven/utils/helpers/screen_dimensions_extensions.dart';
import 'package:oven/widgets/custom_widgets/custom_dialog_alert.dart';
import 'package:oven/widgets/custom_widgets/forms_custom_widgets/custom_form_submit_button.dart';

class EditOrderActionButton extends ConsumerWidget {
  final String id;
  final List<CartItem> cartData;
  final String status;
  const EditOrderActionButton({
    super.key,
    required this.id,
    required this.cartData,
    required this.status,
  });

  @override
  Widget build(BuildContext context, ref) {
    final cartItems = ref.watch(cartProvider).value;
    final cartIsNotEmpty = cartItems!.isNotEmpty;
    return SizedBox(
      width: context.isSmallDevice ? 130 : 150,
      height: context.isSmallDevice ? 25 : 30,
      child: FormSubmitButtom(
        textChild: Text(
          "Edit order",
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
            fontSize: context.isSmallDevice ? 12 : 14,
          ),
        ),
        onPressed: () async {
          await Future.delayed(const Duration(milliseconds: 200));
          if (cartIsNotEmpty) {
            await customDialogAlert(
              context: context,
              onCancel: () => context.pop(),
              onConfirm: () {
                ref
                    .read(recentOrdersListProvider.notifier)
                    .updateOrderState(id, "Editing");
                ref.read(cartProvider.notifier).extractToCart(cartData);
                ref.read(orderEditSessionProvider.notifier).start(id);
                context.go("/cart");
                context.pop();
              },
              message: Text(
                context.isArabic
                    ? " يوجد فى العربة منتجات, سيتم حذفها لتعديل الأوردر هل انت متأكد ؟"
                    : "You cart already contains items, clear it for editing?",
              ),
              confirmationMessage: "Yes",
              cancelationMessage: "No",
            );
          } else {
            await customDialogAlert(
              context: context,
              onCancel: () => context.pop(),
              onConfirm: () {
                ref
                    .read(recentOrdersListProvider.notifier)
                    .updateOrderState(id, "Editing");
                ref.read(cartProvider.notifier).extractToCart(cartData);
                ref.read(orderEditSessionProvider.notifier).start(id);

                context.pop();
                // context.go("/cart");
              },
              message: Text(
                context.isArabic
                    ? "نقل محتويات الاوردر الى العربة للتعديل؟"
                    : "Move order items to the cart for editing?",
              ),
              confirmationMessage: "Yes",
              cancelationMessage: "No",
            );
          }

          if (context.mounted) {
            context.go("/cart");
          } else {}
        },
      ),
    );
  }
}
