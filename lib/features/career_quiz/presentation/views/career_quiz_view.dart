import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:programming_guidance_app/core/routing/routes.dart';
import 'package:programming_guidance_app/core/helpers/spacing.dart';
import 'package:programming_guidance_app/core/helpers/constants.dart';
import 'package:programming_guidance_app/core/helpers/extensions.dart';
import 'package:programming_guidance_app/core/theming/text_styles.dart';
import 'package:programming_guidance_app/core/theming/colors/app_colors.dart';
import 'package:programming_guidance_app/features/career_quiz/presentation/widgets/option_card.dart';
import 'package:programming_guidance_app/features/career_quiz/presentation/widgets/quiz_progress_bar.dart';

class CareerQuizScreen extends StatefulWidget {
  const CareerQuizScreen({super.key});

  @override
  State<CareerQuizScreen> createState() => _CareerQuizScreenState();
}

class _CareerQuizScreenState extends State<CareerQuizScreen> {
  int currentQuestionIndex = 0;
  late List<int> selectedOptions;

  @override
  void initState() {
    super.initState();
    selectedOptions = List.filled(questions.length, -1);
  }

  void _nextQuestion() {
    if (currentQuestionIndex < questions.length - 1) {
      setState(() => currentQuestionIndex++);
    }
  }

  void _calculateResult() {
    Map<String, int> scores = {};

    for (int i = 0; i < questions.length; i++) {
      String track = questions[i]['track'];
      int score = selectedOptions[i]; // Using index as weight (0 to 4)
      scores[track] = (scores[track] ?? 0) + score;
    }

    // Sort to find the highest score
    var sortedKeys = scores.keys.toList(growable: false)
      ..sort((k1, k2) => scores[k2]!.compareTo(scores[k1]!));

    String winner = sortedKeys.first;

    // Show enhanced dialog with the result
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _buildResultDialog(winner),
    );
  }

  Widget _buildResultDialog(String winner) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
      child: Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Success icon
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.celebration,
                color: AppColors.primaryColor,
                size: 48.sp,
              ),
            ),
            verticalSpace(20),
            // Title
            Text(
              "Quiz Complete! 🎉",
              style: TextStyles.font22MainBold,
              textAlign: TextAlign.center,
            ),
            verticalSpace(12),
            // Result text
            Text(
              "Based on your interests, you should explore:",
              style: TextStyles.font16TextSubtleSemiBold,
              textAlign: TextAlign.center,
            ),
            verticalSpace(16),
            // Winner card
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: AppColors.primaryColor.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Text(
                winner,
                style: TextStyles.font18BlackSemiBold.copyWith(
                  color: AppColors.primaryColor,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            verticalSpace(24),
            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      setState(() {
                        currentQuestionIndex = 0;
                        selectedOptions = List.filled(questions.length, -1);
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      side: BorderSide(color: AppColors.primaryColor, width: 2),
                    ),
                    child: Text(
                      "Retake",
                      style: TextStyles.font16PrimarySemiBold,
                    ),
                  ),
                ),
                horizontalSpace(12),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryColor.withOpacity(0.3),
                          blurRadius: 12,
                          spreadRadius: 0,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        context.pushReplacementNamed(Routes.explore);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        elevation: 0,
                      ),
                      child: Text("Explore", style: TextStyles.font16WhiteBold),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[currentQuestionIndex];
    final bool isLastQuestion = currentQuestionIndex == questions.length - 1;

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        elevation: 0,
        centerTitle: true,
        leading: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => Navigator.pop(context),
            borderRadius: BorderRadius.circular(20.r),
            splashColor: AppColors.primaryColor.withOpacity(0.2),
            highlightColor: AppColors.primaryColor.withOpacity(0.1),
            child: Padding(
              padding: EdgeInsets.all(8.w),
              child: Icon(
                Icons.chevron_left,
                color: AppColors.primaryColor,
                size: 28.sp,
              ),
            ),
          ),
        ),
        title: Text("Career Quiz", style: TextStyles.font18BlackSemiBold),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              verticalSpace(16),
              QuizProgressBar(
                current: currentQuestionIndex + 1,
                total: questions.length,
              ),
              verticalSpace(32),

              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                        return SlideTransition(
                          position:
                              Tween<Offset>(
                                begin: const Offset(0.3, 0),
                                end: Offset.zero,
                              ).animate(
                                CurvedAnimation(
                                  parent: animation,
                                  curve: Curves.easeOutCubic,
                                ),
                              ),
                          child: FadeTransition(
                            opacity: animation,
                            child: child,
                          ),
                        );
                      },
                  child: Column(
                    key: ValueKey<int>(currentQuestionIndex),
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Question number badge
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          "Question ${currentQuestionIndex + 1}",
                          style: TextStyles.font14PrimarySemiBold,
                        ),
                      ),
                      verticalSpace(16),
                      // Question text
                      Text(
                        currentQuestion["question"],
                        style: TextStyles.font22MainBold.copyWith(height: 1.4),
                      ),
                      verticalSpace(32),
                      // Options list
                      Expanded(
                        child: ListView.builder(
                          itemCount: currentQuestion["options"].length,
                          itemBuilder: (context, index) {
                            return TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0.0, end: 1.0),
                              duration: Duration(
                                milliseconds: 300 + (index * 100),
                              ),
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
                              child: OptionCard(
                                label: currentQuestion["options"][index],
                                isSelected:
                                    selectedOptions[currentQuestionIndex] ==
                                    index,
                                onTap: () {
                                  setState(() {
                                    selectedOptions[currentQuestionIndex] =
                                        index;
                                  });
                                },
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              _buildFooter(isLastQuestion),
              verticalSpace(20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(bool isLastQuestion) {
    return Container(
      padding: EdgeInsetsDirectional.only(top: 16.h),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (currentQuestionIndex > 0)
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => setState(() => currentQuestionIndex--),
                borderRadius: BorderRadius.circular(12.r),
                splashColor: AppColors.primaryColor.withOpacity(0.2),
                highlightColor: AppColors.primaryColor.withOpacity(0.1),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 12.h,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: Colors.grey.shade300, width: 1.5),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.arrow_back,
                        color: Colors.grey.shade600,
                        size: 18.sp,
                      ),
                      horizontalSpace(8),
                      Text("Back", style: TextStyles.font16TextSubtleSemiBold),
                    ],
                  ),
                ),
              ),
            )
          else
            const SizedBox.shrink(),

          if (!isLastQuestion && selectedOptions[currentQuestionIndex] != -1)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryColor.withOpacity(0.3),
                    blurRadius: 12,
                    spreadRadius: 0,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: () => _nextQuestion(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  padding: EdgeInsets.symmetric(
                    horizontal: 32.w,
                    vertical: 14.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("Next", style: TextStyles.font16WhiteBold),
                    horizontalSpace(8),
                    Icon(Icons.arrow_forward, color: Colors.white, size: 20.sp),
                  ],
                ),
              ),
            ),

          if (isLastQuestion)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: selectedOptions[currentQuestionIndex] != -1
                    ? [
                        BoxShadow(
                          color: AppColors.primaryColor.withOpacity(0.3),
                          blurRadius: 12,
                          spreadRadius: 0,
                          offset: const Offset(0, 6),
                        ),
                      ]
                    : null,
              ),
              child: ElevatedButton(
                onPressed: selectedOptions[currentQuestionIndex] != -1
                    ? _calculateResult
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  padding: EdgeInsets.symmetric(
                    horizontal: 32.w,
                    vertical: 14.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("Finish Quiz", style: TextStyles.font16WhiteBold),
                    horizontalSpace(8),
                    Icon(
                      Icons.check_circle_outline,
                      color: Colors.white,
                      size: 20.sp,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
