import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zikola_project/Core/utils/app_text_styles.dart';
import 'package:zikola_project/Features/onboarding/data/models/onboarding_model.dart';

class OnboardingItem extends StatelessWidget {
  final OnboardingModel model;
  const OnboardingItem({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(model.image, height: 300.h),
          SizedBox(height: 30.h),
          Text(model.title, style: AppTextStyles.bold24Black),
          SizedBox(height: 16.h),
          Text(
            model.subTitle,
            style: AppTextStyles.semiBold14Grey,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
