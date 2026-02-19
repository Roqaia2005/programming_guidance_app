import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:programming_guidance_app/core/routing/routes.dart';
import 'package:programming_guidance_app/core/helpers/spacing.dart';
import 'package:programming_guidance_app/core/helpers/extensions.dart';
import 'package:programming_guidance_app/core/theming/text_styles.dart';
import 'package:programming_guidance_app/core/theming/colors/app_colors.dart';
import 'package:programming_guidance_app/core/widgets/custom_search_bar.dart';
import 'package:programming_guidance_app/features/welcome_and_explore/presentation/widgets/course_grid_view.dart';
import 'package:programming_guidance_app/features/welcome_and_explore/presentation/widgets/categoreis_list_view.dart';

class ExploreTracksView extends StatefulWidget {
  const ExploreTracksView({super.key});

  @override
  State<ExploreTracksView> createState() => _ExploreTracksViewState();
}

class _ExploreTracksViewState extends State<ExploreTracksView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.backgroundColor,
          elevation: 0,
          centerTitle: true,
          title: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, 10 * (1 - value)),
                  child: child,
                ),
              );
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    Icons.explore,
                    color: AppColors.primaryColor,
                    size: 20.sp,
                  ),
                ),
                horizontalSpace(12),
                Text("Explore Tracks", style: TextStyles.font18BlackSemiBold),
              ],
            ),
          ),
          actions: [
            Padding(
              padding: EdgeInsetsDirectional.only(end: 16.w),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    context.pushNamed(Routes.login);
                  },
                  splashColor: AppColors.primaryColor.withOpacity(0.2),
                  highlightColor: AppColors.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8.r),
                  radius: 20.r,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 8.h,
                    ),
                    child: Text(
                      "Login",
                      style: TextStyles.font16PrimarySemiBold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.backgroundColor,
        body: CustomScrollView(
          slivers: [
            // Header section with welcome message
            SliverToBoxAdapter(
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeOut,
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 20 * (1 - value)),
                      child: child,
                    ),
                  );
                },
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Discover Your Path 🚀",
                        style: TextStyles.font32MainBold,
                      ),
                      verticalSpace(8),
                      Text(
                        "Explore our curated learning tracks and find what suits you best",
                        style: TextStyles.font16TextSubtleSemiBold,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Search bar
            SliverToBoxAdapter(
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 1000),
                curve: Curves.easeOut,
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 20 * (1 - value)),
                      child: child,
                    ),
                  );
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.h,
                  ),
                  child: SearchAnchor(
                    builder: (context, controller) {
                      return CustomSearchBar(searchController: controller);
                    },
                    suggestionsBuilder: (context, controller) {
                      return List.generate(5, (index) {
                        final item = 'item $index';
                        return ListTile(
                          title: Text(item),
                          onTap: () {
                            controller.closeView(item);
                          },
                        );
                      });
                    },
                  ),
                ),
              ),
            ),

            // Categories section
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
                    child: Row(
                      children: [
                        Icon(
                          Icons.category_outlined,
                          color: AppColors.primaryColor,
                          size: 24.sp,
                        ),
                        horizontalSpace(8),
                        Text(
                          "Categories",
                          style: TextStyles.font18BlackSemiBold,
                        ),
                      ],
                    ),
                  ),
                  CategoriesListView(),
                  verticalSpace(8),
                ],
              ),
            ),

            // Courses section
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 12.h),
                    child: Row(
                      children: [
                        Icon(
                          Icons.school_outlined,
                          color: AppColors.primaryColor,
                          size: 24.sp,
                        ),
                        horizontalSpace(8),
                        Text(
                          "Popular Tracks",
                          style: TextStyles.font18BlackSemiBold,
                        ),
                      ],
                    ),
                  ),
                  CoursesGridView(),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: AppColors.backgroundColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accentColor.withOpacity(0.3),
                  blurRadius: 12,
                  spreadRadius: 0,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentColor,
                padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 20.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28.r),
                ),
                elevation: 0,
              ),
              onPressed: () {
                context.pushNamed(Routes.advices);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.person_add_alt_1, color: Colors.black),
                  horizontalSpace(8.w),
                  Text(
                    "Sign up to save progress!",
                    style: TextStyles.font16BlackBold,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
