import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:programming_guidance_app/core/theming/colors/app_colors.dart';
import 'package:programming_guidance_app/core/theming/text_styles.dart';

class CategoriesItem extends StatefulWidget {
  const CategoriesItem({super.key, required this.category});
  final String category;

  @override
  State<CategoriesItem> createState() => _CategoriesItemState();
}

class _CategoriesItemState extends State<CategoriesItem> {
  bool isClicked = false;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          setState(() {
            isClicked = !isClicked;
          });
        },
        borderRadius: BorderRadius.circular(16.r),
        splashColor: AppColors.primaryColor.withOpacity(0.2),
        highlightColor: AppColors.primaryColor.withOpacity(0.1),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          margin: EdgeInsets.symmetric(horizontal: 6.w, vertical: 8.h),
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: isClicked ? AppColors.primaryColor : Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: isClicked
                  ? AppColors.primaryColor
                  : Colors.grey.shade300,
              width: isClicked ? 2 : 1.5,
            ),
            boxShadow: isClicked
                ? [
                    BoxShadow(
                      color: AppColors.primaryColor.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
          ),
          child: Text(
            widget.category,
            style: isClicked
                ? TextStyles.font14WhiteSemiBold
                : TextStyles.font16TextSubtleSemiBold,
          ),
        ),
      ),
    );
  }
}
