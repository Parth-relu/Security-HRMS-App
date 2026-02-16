import 'package:flutter/material.dart';
import 'package:security_hrms/src/core/constants/color_constant.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isEnabled;

  const CustomButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.isEnabled = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: isEnabled
              ? ColorConstant.primaryColor
              : (isDark
                    ? ColorConstant
                          .borderColor // disabled in dark
                    : Colors.grey.shade400), // disabled in light
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 16,
            color: isEnabled
                ? ColorConstant
                      .textDark // white text
                : ColorConstant.textSecondary, // faded text when disabled
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
