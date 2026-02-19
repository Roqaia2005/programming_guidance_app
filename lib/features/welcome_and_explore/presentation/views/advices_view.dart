import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:programming_guidance_app/core/routing/routes.dart';
import 'package:programming_guidance_app/core/helpers/constants.dart';
import 'package:programming_guidance_app/core/helpers/extensions.dart';
import 'package:programming_guidance_app/core/theming/text_styles.dart';
import 'package:programming_guidance_app/core/theming/colors/app_colors.dart';
import 'package:programming_guidance_app/features/welcome_and_explore/presentation/widgets/advice_item.dart';

class AdvicesView extends StatelessWidget {
  const AdvicesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        leading: BackButton(color: AppColors.primaryColor),

        centerTitle: true,
        title: Text('Before You Start', style: TextStyles.font22MainBold),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: ListView.builder(
          itemBuilder: (context, index) {
            return TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: Duration(milliseconds: 400 + (index * 100)),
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
              child: AdviceItem(
                icon: advices[index].icon,
                title: advices[index].title,
                description: advices[index].description,
              ),
            );
          },
          itemCount: advices.length,
        ),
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
                color: AppColors.textMainColor.withOpacity(0.3),
                blurRadius: 12,
                spreadRadius: 0,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.textMainColor,
              padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28.r),
              ),
              elevation: 0,
            ),
            onPressed: () {
              context.pushNamed(Routes.signup);
            },
            child: Text("Lets go", style: TextStyles.font16WhiteBold),
          ),
        ),
      ),
    );
  }
}
