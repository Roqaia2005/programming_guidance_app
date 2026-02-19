import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:programming_guidance_app/core/theming/text_styles.dart';
import 'package:programming_guidance_app/core/theming/colors/app_colors.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key, required this.searchController});
  final SearchController searchController;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SearchBar(
        controller: searchController,
        side: WidgetStateProperty.all(
          BorderSide(
            color: AppColors.textSubtleColor.withOpacity(0.3),
            width: 1.5,
          ),
        ),
        backgroundColor: WidgetStateProperty.all(Colors.white),
        elevation: WidgetStateProperty.all(0),
        leading: Padding(
          padding: EdgeInsets.all(12.w),
          child: Icon(
            FontAwesomeIcons.magnifyingGlass,
            color: AppColors.primaryColor,
            size: 20.sp,
          ),
        ),
        hintText: "What do you want to learn?",
        hintStyle: WidgetStateProperty.all(TextStyles.font14GreyRegular),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
        padding: WidgetStateProperty.all(
          EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        ),
      ),
    );
  }
}
