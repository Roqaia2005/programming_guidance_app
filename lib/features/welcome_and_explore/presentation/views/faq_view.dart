import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:programming_guidance_app/core/helpers/spacing.dart';
import 'package:programming_guidance_app/core/theming/text_styles.dart';
import 'package:programming_guidance_app/core/theming/colors/app_colors.dart';
import 'package:programming_guidance_app/features/welcome_and_explore/presentation/widgets/question_item.dart';

class Faq extends StatefulWidget {
  const Faq({super.key});

  @override
  State<Faq> createState() => _FaqState();
}

class _FaqState extends State<Faq> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: Text("FAQ", style: TextStyles.font22MainBold),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: Column(
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 400),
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
              child: QuestionItem(
                question: "What is LearnIt?",
                answer:
                    "LearnIt is an app designed to help users learn programming from scratch. It offers structured learning paths, interactive lessons, and practical exercises to make coding accessible and enjoyable for everyone.",
              ),
            ),
            verticalSpace(16.h),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 500),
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
              child: QuestionItem(
                question: "Do I need any prior programming experience?",
                answer:
                    "Not at all! LearnIt is build for absolute beginners. Our 'Introduction to programming' track is the perfect starting point if you've never written a line of code before.",
              ),
            ),
            verticalSpace(16.h),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 600),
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
              child: QuestionItem(
                question: "How are the learning paths structured?",
                answer:
                    "Each learning path is divided into modules that cover specific topics. Each module includes lessons, quizzes, and practical exercises to reinforce your understanding.",
              ),
            ),
            verticalSpace(16.h),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 700),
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
              child: QuestionItem(
                question: "Can I use LearnIt for free?",
                answer:
                    "Yes, LearnIt offers a free tier that provides access to a variety of learning paths and resources. We also have a premium subscription that unlocks additional features and content for a more comprehensive learning experience.",
              ),
            ),
            verticalSpace(24.h),
          ],
        ),
      ),
    );
  }
}
