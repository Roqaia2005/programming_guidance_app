import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:programming_guidance_app/core/routing/routes.dart';
import 'package:programming_guidance_app/core/helpers/spacing.dart';
import 'package:programming_guidance_app/core/helpers/extensions.dart';
import 'package:programming_guidance_app/core/theming/text_styles.dart';
import 'package:programming_guidance_app/core/widgets/custom_button.dart';
import 'package:programming_guidance_app/core/theming/colors/app_colors.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                verticalSpace(40.h),
                // Logo with animation
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeOut,
                  builder: (context, value, child) {
                    return Opacity(
                      opacity: value,
                      child: Transform.scale(
                        scale: 0.8 + (0.2 * value),
                        child: child,
                      ),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset("assets/images/logo.png"),
                      horizontalSpace(8.w),
                      Text("LearnIt", style: TextStyles.font32MainBold),
                    ],
                  ),
                ),

                verticalSpace(32.h),

                // Welcome image with shadow
                TweenAnimationBuilder<double>(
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
                  child: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryColor.withOpacity(0.15),
                          blurRadius: 20,
                          spreadRadius: 2,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(30.r),
                      child: Image.asset("assets/images/welcome.png"),
                    ),
                  ),
                ),

                verticalSpace(32.h),

                // Welcome text
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 800),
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
                  child: Column(
                    children: [
                      Text(
                        textAlign: TextAlign.center,
                        "Welcome to LearnIt",
                        style: TextStyles.font32MainBold,
                      ),
                      verticalSpace(12.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Text(
                          textAlign: TextAlign.center,
                          "Your personal Guide to the world of programming and AI",
                          style: TextStyles.font16TextSubtleSemiBold,
                        ),
                      ),
                    ],
                  ),
                ),

                verticalSpace(40.h),

                // Enhanced buttons
                TweenAnimationBuilder<double>(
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
                  child: Column(
                    children: [
                      // Primary button with elevation
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28.r),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryColor.withOpacity(0.3),
                              blurRadius: 12,
                              spreadRadius: 0,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: CustomButton(
                          onPressed: () {
                            context.pushNamed(Routes.explore);
                          },
                          text: 'Explore LearnIt',
                          textStyle: TextStyles.font14WhiteSemiBold,
                          backgroundColor: AppColors.primaryColor,
                          borderRadius: 28,
                        ),
                      ),
                      verticalSpace(16.h),
                      // Secondary button with border
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28.r),
                          border: Border.all(
                            color: AppColors.primaryColor,
                            width: 2,
                          ),
                        ),
                        child: CustomButton(
                          onPressed: () {
                            context.pushNamed(Routes.login);
                          },
                          horizontalPadding: 94.w,
                          text: 'Login or Register',
                          textStyle: TextStyles.font14PrimarySemiBold,
                          backgroundColor: AppColors.backgroundColor,
                          borderRadius: 28,
                        ),
                      ),
                    ],
                  ),
                ),
                verticalSpace(40.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
