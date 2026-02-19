import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:programming_guidance_app/core/theming/text_styles.dart';
import 'package:programming_guidance_app/core/theming/colors/app_colors.dart';

class QuestionItem extends StatelessWidget {
  const QuestionItem({super.key, required this.question, required this.answer});
  final String question;
  final String answer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
      child: Card(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        shadowColor: Colors.black.withOpacity(0.06),
        child: ExpansionTile(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          tilePadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
          childrenPadding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 16.h),
          iconColor: AppColors.primaryColor,
          collapsedIconColor: AppColors.textSubtleColor,
          title: Text(
            question,
            style: TextStyles.font16TextMainBold,
          ),
          children: [
            Text(
              answer,
              style: TextStyles.font14TextSubtleRegular,
            ),
          ],
        ),
      ),
    );
  }
}
