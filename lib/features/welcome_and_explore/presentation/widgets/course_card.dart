import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:programming_guidance_app/core/routing/routes.dart';
import 'package:programming_guidance_app/core/helpers/spacing.dart';
import 'package:programming_guidance_app/core/theming/text_styles.dart';
import 'package:programming_guidance_app/core/theming/colors/app_colors.dart';
import 'package:programming_guidance_app/features/welcome_and_explore/data/models/course_model.dart';


class CourseCard extends StatelessWidget {
  final CourseModel course;

  const CourseCard({
    super.key,
    required this.course,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            Routes.courseDetails,
            arguments: course,
          );
        },
        borderRadius: BorderRadius.circular(12.r),
        splashColor: AppColors.primaryColor.withOpacity(0.2),
        highlightColor: AppColors.primaryColor.withOpacity(0.1),
        child: Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          shadowColor: Colors.black.withOpacity(0.08),
          child: Padding(
            padding: EdgeInsets.all(8.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: SizedBox(
                    height: 80.h,
                    width: double.infinity,
                    child: Image.asset(
                      course.imagePath,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                verticalSpace(8),
                Text(
                  course.title,
                  style: TextStyles.font16PrimarySemiBold,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                verticalSpace(4),
                Text(
                  course.description,
                  style: TextStyles.font14GreyRegular,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
