import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:programming_guidance_app/core/routing/routes.dart';
import 'package:programming_guidance_app/core/helpers/spacing.dart';
import 'package:programming_guidance_app/core/helpers/extensions.dart';
import 'package:programming_guidance_app/core/theming/text_styles.dart';
import 'package:programming_guidance_app/core/theming/colors/app_colors.dart';
import 'package:programming_guidance_app/features/auth/presentation/widgets/build_option_card.dart';

class CareerSelectionView extends StatelessWidget {
  const CareerSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              verticalSpace(40),

              // Welcome message with animation
              TweenAnimationBuilder<double>(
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
                child: Column(
                  children: [
                    Text(
                      "Welcome! 👋",
                      style: TextStyles.font32MainBold,
                      textAlign: TextAlign.center,
                    ),
                    verticalSpace(12),
                    Text(
                      "Let's help you find your perfect career path",
                      style: TextStyles.font16TextSubtleSemiBold,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              verticalSpace(48),

              // Choose Career Option Card
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 1000),
                curve: Curves.easeOut,
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 30 * (1 - value)),
                      child: child,
                    ),
                  );
                },
                child: BuildOptionCard(
                  context: context,
                  icon: Icons.work_outline,
                  title: "Choose Your Career",
                  description: "I already know what I want to learn",
                  color: AppColors.primaryColor,
                  onTap: () {
                    context.pushReplacementNamed(Routes.explore);
                  },
                ),
              ),

              verticalSpace(24),

              // Take Quiz Option Card
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 1200),
                curve: Curves.easeOut,
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 30 * (1 - value)),
                      child: child,
                    ),
                  );
                },
                child: BuildOptionCard(
                  context: context,
                  icon: Icons.quiz_outlined,
                  title: "Take Quiz",
                  description: "Discover what's most suitable for you",
                  color: AppColors.accentColor,
                  onTap: () {
                    context.pushNamed(Routes.careerQuiz);
                  },
                ),
              ),

              verticalSpace(40),
            ],
          ),
        ),
      ),
    );
  }


}
