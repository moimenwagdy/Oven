import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oven/utils/constants/colors.dart';
import 'package:oven/utils/helpers/screen_dimensions_extensions.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String name;
  final bool obscureText;
  final TextCapitalization textCapitalization;
  final TextInputType inputType;
  final String? Function(String?)? validator;
  final bool? isSmall;
  final bool? enabled;
  final VoidCallback? onFocus;
  final ValueChanged<String>? onChanged;
  final Widget? suffix;

  const CustomTextField({
    super.key,
    required this.controller,
    this.enabled,
    required this.name,
    this.obscureText = false,
    this.textCapitalization = TextCapitalization.none,
    required this.inputType,
    this.validator,
    this.isSmall = false,
    this.onFocus,
    this.onChanged,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: !context.isPortrait
            ? 400
            : isSmall == true
            ? (context.screenWidth - 80) / 3.15
            : context.screenWidth,
      ),
      child: TextFormField(
        onChanged: onChanged,
        onTap: onFocus,
        validator: validator,
        cursorHeight: 24.h,
        enabled: enabled,
        controller: controller,
        textCapitalization: textCapitalization,
        maxLength: 32,
        maxLines: 1,
        obscureText: obscureText,
        keyboardType: inputType,
        textAlign: TextAlign.start,
        style: theme.textTheme.bodyMedium,
        decoration: InputDecoration(
          suffixIcon: suffix,
          suffixIconConstraints: const BoxConstraints(
            minWidth: 0,
            minHeight: 0,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: theme.colorScheme.primary, width: 1),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          isDense: true,
          helperText: " ",
          labelText: name,
          counterText: "",
          helperStyle: TextStyle(color: Colors.transparent),

          /// PLACEHOLDER COLOR
          labelStyle: theme.textTheme.titleSmall?.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: .5),
          ),
          floatingLabelStyle: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.secondary,
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: theme.colorScheme.primary),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: lighterPrimary, width: 2),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
        ),
      ),
    );
  }
}
