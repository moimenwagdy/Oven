import 'package:flutter/material.dart';
import 'package:oven/providers/cart_provider/cart_notifier.dart';
import 'package:oven/utils/helpers/screen_dimensions_extensions.dart';
import 'package:oven/widgets/cart_page_widgets/cart_item_bottom_section_options/image_picker_button.dart';

class OrderContentImageAndCommentIcons extends StatelessWidget {
  final CartItem item;

  const OrderContentImageAndCommentIcons({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 2.5),
      child: Column(
        children: [
          if (item.comment != null)
            SizedBox(
              width: 30,
              height: 30,
              child: IconButton(
                padding: EdgeInsets.zero,
                iconSize: 16,
                icon: Icon(Icons.comment_outlined),
                color: theme.colorScheme.primary,
                onPressed: () async {
                  await showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: SizedBox(
                          height: 200,
                          width: double.infinity,
                          child: Column(
                            spacing: 20,
                            children: [
                              Text(
                                context.isArabic ? "تعليق" : " Comment",
                                style: theme.textTheme.labelLarge,
                              ),
                              Text(
                                item.comment ?? "",
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          if (item.image != null)
            SizedBox(
              width: 30,
              height: 30,
              child: IconButton(
                iconSize: 16,
                padding: EdgeInsets.zero,
                icon: Icon(Icons.image_outlined),
                color: theme.colorScheme.primary,
                onPressed: () async {
                  await showImagePreviewDialog(context, item.image!);
                },
              ),
            ),
        ],
      ),
    );
  }
}
