import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:programming_guidance_app/core/helpers/spacing.dart';
import 'package:programming_guidance_app/core/theming/text_styles.dart';
import 'package:programming_guidance_app/core/theming/colors/app_colors.dart';

class AdviceItem extends StatelessWidget {
  const AdviceItem({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final Icon icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 4.w),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      shadowColor: Colors.black.withOpacity(0.08),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryColor,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: icon,
                ),
                horizontalSpace(12),
                Expanded(
                  child: Text(title, style: TextStyles.font16TextMainBold),
                ),
              ],
            ),
            verticalSpace(12),
            Text(description, style: TextStyles.font14GreyRegular),
          ],
        ),
      ),
    );
  }
}
