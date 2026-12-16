import 'package:flutter/material.dart';
import 'package:oven/widgets/custom_widgets/forms_custom_widgets/custom_form_submit_button.dart';

class ExternalLinkFirstPageNewManagerFormSubmitButton extends StatelessWidget {
  const ExternalLinkFirstPageNewManagerFormSubmitButton({
    super.key,
    required this.formKey,
    required this.onClick,
  });
  final VoidCallback onClick;
  final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 150,
      height: 50,
      child: FormSubmitButtom(
        textChild: Text(
          "Submit",
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.onPrimary,
          ),
        ),
        onPressed: onClick,
      ),
    );
  }
}
