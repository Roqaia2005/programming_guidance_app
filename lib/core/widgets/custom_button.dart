import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    required this.backgroundColor,
    required this.textStyle,
    this.horizontalPadding,
    this.verticalPadding,
    this.onPressed,
    this.borderRadius = 10,
  });
  final String text;
  final Color backgroundColor;
  final TextStyle textStyle;
  final double? horizontalPadding;
  final double? verticalPadding;
  final int borderRadius;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
    
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding ?? 100.w,
          vertical: verticalPadding ?? 20.h,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius.r),
        ),
      ),
      child: Text(text, style: textStyle),
    );
  }
}
