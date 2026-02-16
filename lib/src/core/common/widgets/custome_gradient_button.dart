import 'package:flutter/material.dart';
import 'package:security_hrms/src/core/constants/color_constant.dart';

class CustomGradientButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final double borderRadius;
  final EdgeInsets padding;
  final double fontSize;
  final FontWeight fontWeight;

  const CustomGradientButton({
    super.key,
    required this.title,
    required this.onTap,
    this.borderRadius = 30,
    this.padding = const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
    this.fontSize = 15,
    this.fontWeight = FontWeight.w600,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [ColorConstant.primaryColor, ColorConstant.secondaryColor],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: fontWeight,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
