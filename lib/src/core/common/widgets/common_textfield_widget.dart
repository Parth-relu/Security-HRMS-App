import 'package:flutter/material.dart';
import 'package:security_hrms/src/core/constants/color_constant.dart';

class CommonTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final bool obscureText;
  final TextInputType? inputType;
  final String? Function(String?)? validator;
  final bool? enabled;
  final int? maxLines;
  final ValueNotifier<bool>? obscureNotifier;
  final bool showLabel;
  final Function(String)? onChanged;

  const CommonTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
    this.obscureText = false,
    this.inputType,
    this.validator,
    this.enabled = true,
    this.maxLines = 1,
    this.obscureNotifier,
    this.showLabel = true,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      child: ValueListenableBuilder<bool>(
        valueListenable: obscureNotifier ?? ValueNotifier(obscureText),
        builder: (context, isObscured, child) {
          return TextFormField(
            controller: controller,
            obscureText: isObscured,
            keyboardType: inputType,
            validator: validator,
            enabled: enabled,
            maxLines: maxLines,
            onChanged: onChanged,

            // TEXT COLOR
            style: TextStyle(
              fontSize: 16,
              color: isDark ? ColorConstant.textDark : ColorConstant.textLight,
            ),

            decoration: InputDecoration(
              // LABEL & HINT
              labelText: showLabel ? label : null,
              hintText: showLabel ? null : label,
              labelStyle: TextStyle(
                color: isDark
                    ? ColorConstant.textSecondary
                    : Colors.grey.shade600,
                fontSize: 15,
              ),
              hintStyle: TextStyle(
                color: isDark
                    ? ColorConstant.textSecondary
                    : Colors.grey.shade600,
                fontSize: 15,
              ),

              // PREFIX ICON
              prefixIcon: Icon(icon, color: ColorConstant.primaryColor),

              // INPUT BACKGROUND
              filled: true,
              fillColor: isDark
                  ? ColorConstant.inputFieldDark
                  : ColorConstant.inputFieldLight,

              // SUFFIX ICON (Eye toggle)
              suffixIcon: obscureNotifier != null
                  ? IconButton(
                      icon: Icon(
                        isObscured ? Icons.visibility_off : Icons.visibility,
                        color: isDark
                            ? ColorConstant.textSecondary
                            : Colors.grey.shade700,
                      ),
                      onPressed: () {
                        obscureNotifier!.value = !obscureNotifier!.value;
                      },
                    )
                  : null,

              // BORDERS
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: isDark
                      ? ColorConstant.borderColor
                      : Colors.grey.shade400,
                ),
              ),

              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: isDark
                      ? ColorConstant.borderColor
                      : Colors.grey.shade400,
                ),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: ColorConstant.primaryColor,
                  width: 1.5,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
