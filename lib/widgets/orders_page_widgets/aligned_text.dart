import 'package:flutter/material.dart';

class AlignedText extends StatelessWidget {
  final String text;
  const AlignedText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            text,
            style: Theme.of(
              context,
            ).textTheme.labelLarge?.copyWith(fontSize: 10),
          ),
        ),
      ],
    );
  }
}
