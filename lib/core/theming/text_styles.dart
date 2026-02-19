import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:programming_guidance_app/core/helpers/fontweight_helper.dart';
import 'package:programming_guidance_app/core/theming/colors/app_colors.dart';

class TextStyles {
  static TextStyle font32MainBold = TextStyle(
    fontSize: 32.sp,
    fontWeight: FontWeightHelper.fromString('bold'),
    color: AppColors.textMainColor,
  );
  static TextStyle font22MainBold = TextStyle(
    fontSize: 22.sp,
    fontWeight: FontWeightHelper.fromString('bold'),
    color: AppColors.textMainColor,
  );
  static TextStyle font16TextSubtleSemiBold = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeightHelper.fromString("semiBold"),
    color: AppColors.textSubtleColor,
  );
  static TextStyle font14TextSubtleRegular = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeightHelper.fromString("regular"),
    color: AppColors.textSubtleColor,
  );
  static TextStyle font16TextMainSemiBold = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeightHelper.fromString("semiBold"),
    color: AppColors.textMainColor,
  );
  static TextStyle font16TextMainBold = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeightHelper.fromString("bold"),
    color: AppColors.textMainColor,
  );
  static TextStyle font14WhiteSemiBold = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeightHelper.fromString("semiBold"),
    color: Colors.white,
  );
  static TextStyle font14PrimarySemiBold = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeightHelper.fromString("semiBold"),
    color: AppColors.primaryColor,
  );
  static TextStyle font18BlackSemiBold = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeightHelper.fromString("semiBold"),
    color: Colors.black,
  );
  static TextStyle font18WhiteSemiBold = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeightHelper.fromString("semiBold"),
    color: Colors.white,
  );
  static TextStyle font16PrimarySemiBold = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeightHelper.fromString("semiBold"),
    color: AppColors.primaryColor,
  );
  static TextStyle font16BlackBold = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeightHelper.fromString("Bold"),
    color: Colors.black,
  );
  static TextStyle font16BlackRegular = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeightHelper.fromString("regular"),
    color: Colors.black,
  );
  static TextStyle font16WhiteBold = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeightHelper.fromString("Bold"),
    color: Colors.white,
  );
  static TextStyle font16WhiteRegular = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeightHelper.fromString("regular"),
    color: Colors.white,
  );
  static TextStyle font14WhiteRegular = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeightHelper.fromString("regular"),
    color: Colors.white,
  );
  static TextStyle font20WhiteBold = TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeightHelper.fromString("Bold"),
    color: Colors.white,
  );
  static TextStyle font14GreyRegular = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeightHelper.fromString("regular"),

    color: Colors.grey,
  );
}
