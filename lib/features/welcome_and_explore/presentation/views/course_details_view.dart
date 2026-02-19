import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:programming_guidance_app/core/helpers/spacing.dart';
import 'package:programming_guidance_app/core/theming/text_styles.dart';
import 'package:programming_guidance_app/core/theming/colors/app_colors.dart';
import 'package:programming_guidance_app/features/welcome_and_explore/data/models/course_model.dart';


class CourseDetailsView extends StatelessWidget {
  final CourseModel course;

  const CourseDetailsView({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: CustomScrollView(
        slivers: [
          // App Bar with image
          SliverAppBar(
            expandedHeight: 250.h,
            pinned: true,
            backgroundColor: AppColors.backgroundColor,
            leading: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => Navigator.pop(context),
                borderRadius: BorderRadius.circular(20.r),
                splashColor: Colors.white.withOpacity(0.2),
                highlightColor: Colors.white.withOpacity(0.1),
                child: Container(
                  margin: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 24.sp,
                  ),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(course.imagePath, fit: BoxFit.cover),
              title: Text(
                course.title,
                style: TextStyles.font18WhiteSemiBold.copyWith(
                  shadows: [
                    Shadow(color: Colors.black.withOpacity(0.5), blurRadius: 8),
                  ],
                ),
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Description
                  Text(
                    course.description,
                    style: TextStyles.font16TextSubtleSemiBold,
                  ),
                  verticalSpace(24),

                  // Roadmap Section
                  _buildSection(
                    context: context,
                    title: "Learning Roadmap",
                    icon: Icons.map_outlined,
                    child: _buildRoadmapSection(course.roadmap),
                  ),

                  verticalSpace(24),

                  // Courses Section
                  _buildSection(
                    context: context,
                    title: "Courses You Need to Know",
                    icon: Icons.school_outlined,
                    child: _buildCoursesSection(course.courses),
                  ),

                  verticalSpace(24),

                  // Topics Section
                  _buildSection(
                    context: context,
                    title: "Most Important Topics",
                    icon: Icons.topic_outlined,
                    child: _buildTopicsSection(course.topics),
                  ),

                  verticalSpace(24),

                  // Resources Section
                  _buildSection(
                    context: context,
                    title: "Resources",
                    icon: Icons.library_books_outlined,
                    child: _buildResourcesSection(course.resources),
                  ),

                  verticalSpace(32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required BuildContext context,
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(icon, color: AppColors.primaryColor, size: 24.sp),
            ),
            horizontalSpace(12),
            Text(title, style: TextStyles.font18BlackSemiBold),
          ],
        ),
        verticalSpace(16),
        child,
      ],
    );
  }

  Widget _buildRoadmapSection(List<String> roadmap) {
    return Column(
      children: List.generate(
        roadmap.length,
        (index) => TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: Duration(milliseconds: 300 + (index * 100)),
          curve: Curves.easeOut,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(20 * (1 - value), 0),
                child: child,
              ),
            );
          },
          child: Container(
            margin: EdgeInsets.only(bottom: 12.h),
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      "${index + 1}",
                      style: TextStyles.font16PrimarySemiBold,
                    ),
                  ),
                ),
                horizontalSpace(16),
                Expanded(
                  child: Text(
                    roadmap[index],
                    style: TextStyles.font16TextMainSemiBold,
                  ),
                ),
                if (index < roadmap.length - 1)
                  Icon(
                    Icons.arrow_downward,
                    color: AppColors.primaryColor,
                    size: 20.sp,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCoursesSection(List<String> courses) {
    return Column(
      children: List.generate(
        courses.length,
        (index) => TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: Duration(milliseconds: 300 + (index * 100)),
          curve: Curves.easeOut,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(20 * (1 - value), 0),
                child: child,
              ),
            );
          },
          child: Container(
            margin: EdgeInsets.only(bottom: 12.h),
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: AppColors.primaryColor.withOpacity(0.2),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(
                  Icons.play_circle_outline,
                  color: AppColors.primaryColor,
                  size: 28.sp,
                ),
                horizontalSpace(16),
                Expanded(
                  child: Text(
                    courses[index],
                    style: TextStyles.font16TextMainSemiBold,
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: AppColors.textSubtleColor,
                  size: 24.sp,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopicsSection(List<String> topics) {
    return Wrap(
      spacing: 12.w,
      runSpacing: 12.h,
      children: List.generate(
        topics.length,
        (index) => TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: Duration(milliseconds: 200 + (index * 50)),
          curve: Curves.easeOut,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.scale(scale: 0.8 + (0.2 * value), child: child),
            );
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.circular(24.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryColor.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Text(topics[index], style: TextStyles.font14WhiteSemiBold),
          ),
        ),
      ),
    );
  }

  Widget _buildResourcesSection(List<ResourceModel> resources) {
    return Column(
      children: List.generate(
        resources.length,
        (index) => TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: Duration(milliseconds: 300 + (index * 100)),
          curve: Curves.easeOut,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(20 * (1 - value), 0),
                child: child,
              ),
            );
          },
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                // Handle resource tap (could open URL, etc.)
              },
              borderRadius: BorderRadius.circular(16.r),
              splashColor: AppColors.primaryColor.withOpacity(0.2),
              highlightColor: AppColors.primaryColor.withOpacity(0.1),
              child: Container(
                margin: EdgeInsets.only(bottom: 12.h),
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10.w),
                      decoration: BoxDecoration(
                        color: _getResourceColor(
                          resources[index].type,
                        ).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Icon(
                        _getResourceIcon(resources[index].type),
                        color: _getResourceColor(resources[index].type),
                        size: 24.sp,
                      ),
                    ),
                    horizontalSpace(16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            resources[index].title,
                            style: TextStyles.font16TextMainSemiBold,
                          ),
                          verticalSpace(4),
                          Text(
                            resources[index].type.toUpperCase(),
                            style: TextStyles.font14TextSubtleRegular,
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.open_in_new,
                      color: AppColors.textSubtleColor,
                      size: 20.sp,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  IconData _getResourceIcon(String type) {
    switch (type.toLowerCase()) {
      case 'video':
        return Icons.video_library_outlined;
      case 'article':
        return Icons.article_outlined;
      case 'book':
        return Icons.menu_book_outlined;
      case 'course':
        return Icons.school_outlined;
      default:
        return Icons.link_outlined;
    }
  }

  Color _getResourceColor(String type) {
    switch (type.toLowerCase()) {
      case 'video':
        return Colors.red;
      case 'article':
        return Colors.blue;
      case 'book':
        return Colors.orange;
      case 'course':
        return AppColors.primaryColor;
      default:
        return AppColors.textSubtleColor;
    }
  }
}
