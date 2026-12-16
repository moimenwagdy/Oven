import 'package:flutter/material.dart';
import 'package:oven/utils/helpers/screen_dimensions_extensions.dart';
import 'package:oven/widgets/products_page_widgets/helpers/products_dummy_data.dart';
import 'package:collection/collection.dart';

class ProductOptions extends StatelessWidget {
  final String productId;
  const ProductOptions({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final list = context.isArabic ? arabicProducts : englishProducts;
    final theme = Theme.of(context);
    final product = list.firstWhereOrNull(
      (ele) => ele.id.toString() == productId,
    );
    debugPrint(
      'param=$productId ids=${list.map((e) => '${e.id}(${e.id.runtimeType})').toList()}',
    );

    return Row(
      children: [
        Expanded(
          child: Column(
            spacing: 15,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "Product With Options Page ",
                style: theme.textTheme.headlineLarge,
                textAlign: TextAlign.center,
              ),
              Text(
                "${product?.title}",
                style: theme.textTheme.headlineLarge,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
