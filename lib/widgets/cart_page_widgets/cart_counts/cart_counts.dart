import 'package:go_router/go_router.dart';
import 'package:oven/providers/recent_orders_provider/order_edit_session_provider.dart';
import 'package:oven/providers/recent_orders_provider/recent_orders_provider.dart';
import 'package:oven/utils/helpers/screen_dimensions_extensions.dart';
import 'package:oven/widgets/cart_page_widgets/cart_counts/cart_logged_user_address_partition.dart';
import 'package:oven/widgets/cart_page_widgets/cart_counts/cart_not_loggedin_message.dart';
import 'package:oven/widgets/cart_page_widgets/cart_counts/confirm_cart_button.dart';
import 'package:oven/widgets/cart_page_widgets/cart_counts/cart_count_item.dart';
import 'package:oven/providers/current_session_provider/current_session_provider.dart';
import 'package:oven/providers/cart_provider/cart_notifier.dart';
import 'package:oven/utils/helpers/localization_extension.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:oven/widgets/custom_widgets/custom_dialog_alert.dart';
import 'package:oven/widgets/custom_widgets/custom_global_button.dart';

class CartCounts extends ConsumerWidget {
  const CartCounts({super.key});
  @override
  Widget build(BuildContext context, ref) {
    final cartList = ref.watch(cartProvider).value ?? const [];
    final isLoggedIn = ref.watch(
      currentSessionProvider.select((session) => session != null),
    );
    final isEditing = ref.watch(
      orderEditSessionProvider.select((s) => s.value != null),
    );
    final totalCost = cartList.fold<double>(
      0,
      (sum, item) => sum + item.quantity * item.price,
    );
    final taxes = totalCost * .10;
    final netTotal = totalCost + taxes + 15;
    return Column(
      children: [
        if (!isLoggedIn) CartNotLoggedinMessage(),
        if (isLoggedIn) const CartLoggedUserAddressPartition(),
        SizedBox(height: 5),
        SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Column(
              spacing: 5,
              children: [
                CartCountItem(
                  countKey: context.l10n.subTotal,
                  countValue: totalCost.toStringAsFixed(2),
                ),
                CartCountItem(
                  countKey: context.l10n.taxes,
                  countValue: taxes.toStringAsFixed(2),
                ),
                CartCountItem(
                  countKey: context.l10n.delivery,
                  countValue: "15",
                ),
                CartCountItem(
                  countKey: context.l10n.total,
                  countValue: netTotal.toStringAsFixed(2),
                ),
                SizedBox(height: 20),
                ConfirmCartButton(),
                if (isEditing)
                  Container(
                    width: context.screenWidth * .65,
                    height: context.isSmallDevice ? 40 : 50,
                    child: CustomGlobalButton(
                      child: "Cancel Editing",
                      onPressed: () async {
                        if (isEditing) {
                          await customDialogAlert(
                            context: context,
                            onCancel: () => context.pop(),
                            onConfirm: () {
                              final orderId = ref
                                  .read(orderEditSessionProvider)
                                  .value
                                  ?.orderId;
                              ref
                                  .read(recentOrdersListProvider.notifier)
                                  .updateOrderState(orderId!, "Preparing");
                              ref.read(cartProvider.notifier).clearCart();
                              ref
                                  .read(orderEditSessionProvider.notifier)
                                  .finish();
                              context.go("/orders");

                              context.pop();
                              // context.go("/cart");
                            },
                            message: Text(
                              context.isArabic
                                  ? "هل انت متأكد ؟ إلغاء تعديل الاوردر ؟"
                                  : "Cancel editing, are you sure?",
                            ),
                            confirmationMessage: "Yes",
                            cancelationMessage: "No",
                          );
                        }
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
// import 'package:oven/widgets/cart_page_widgets/cart_counts/cart_logged_user_address_partition.dart';
// import 'package:oven/widgets/cart_page_widgets/cart_counts/cart_not_loggedin_message.dart';
// import 'package:oven/widgets/cart_page_widgets/cart_counts/confirm_cart_button.dart';
// import 'package:oven/widgets/cart_page_widgets/cart_counts/cart_count_item.dart';
// import 'package:oven/providers/authentication_provider/auth_provider.dart';
// import 'package:oven/providers/cart_provider/cart_notifier.dart';
// import 'package:oven/utils/helpers/localization_extension.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter/material.dart';

// class CartCounts extends ConsumerWidget {
//   const CartCounts({super.key});
//   @override
//   Widget build(BuildContext context, ref) {
//     final cartList = ref.watch(cartProvider).value;
//     final loggedUser = ref.watch(fakeAuthProvider).value;
//     final isLoggedin = loggedUser != null;
//     final totalCost = cartList?.fold<double>(
//       0,
//       (sum, item) => sum + item.quantity * item.price,
//     );
//     final taxes = (totalCost! * .10);
//     final netTotal = (totalCost + taxes + 15);
//     return Column(
//       children: [
//         if (!isLoggedin) CartNotLoggedinMessage(),
//         if (isLoggedin) CartLoggedUserAddressPartition(),
//         SizedBox(height: 5),
//         SizedBox(
//           width: double.infinity,
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//             child: Column(
//               spacing: 5,
//               children: [
//                 CartCountItem(
//                   countKey: context.l10n.subTotal,
//                   countValue: totalCost.toStringAsFixed(2),
//                 ),
//                 CartCountItem(
//                   countKey: context.l10n.taxes,
//                   countValue: taxes.toStringAsFixed(2),
//                 ),
//                 CartCountItem(
//                   countKey: context.l10n.delivery,
//                   countValue: "15",
//                 ),
//                 CartCountItem(
//                   countKey: context.l10n.total,
//                   countValue: netTotal.toStringAsFixed(2),
//                 ),
//                 SizedBox(height: 20),
//                 ConfirmCartButton(),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
