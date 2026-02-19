import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:programming_guidance_app/core/helpers/spacing.dart';
import 'package:programming_guidance_app/core/theming/text_styles.dart';


class BuildOptionCard extends StatelessWidget {
    final BuildContext context;
    final IconData icon;
    final String title;
    final String description;
    final Color color;
    final VoidCallback onTap;
    const BuildOptionCard({super.key,
    required this.context,
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
    required this.onTap,
  });
  
    @override
    Widget build(BuildContext context) {
      return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24.r),
        splashColor: color.withOpacity(0.2),
        highlightColor: color.withOpacity(0.1),
        child: Container(
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24.r),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.2),
                blurRadius: 20,
                spreadRadius: 2,
                offset: const Offset(0, 8),
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                spreadRadius: 0,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Icon(icon, color: color, size: 32.sp),
              ),
              horizontalSpace(20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: TextStyles.font18BlackSemiBold),
                    verticalSpace(6),
                    Text(
                      description,
                      style: TextStyles.font14TextSubtleRegular,
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: color, size: 20.sp),
            ],
          ),
        ),
      ),
    );
    }
  
   
  }