import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:zikola_project/Core/routing/app_routes.dart';
import 'package:zikola_project/Core/utils/app_text_styles.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CustomOnboardingFooter extends StatelessWidget {
  final PageController controller;
  final int currentIndex;

  const CustomOnboardingFooter({
    super.key,
    required this.controller,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Visibility(
            visible: currentIndex != 0,
            maintainSize: true,
            maintainAnimation: true,
            maintainState: true,
            child: TextButton(
              onPressed: () {
                controller.previousPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeIn,
                );
              },
              child: Text("Prev", style: AppTextStyles.semiBold18Grey),
            ),
          ),

          SmoothPageIndicator(
            controller: controller,
            count: 3,
            effect: ExpandingDotsEffect(
              dotHeight: 8.h,
              dotWidth: 8.w,
              activeDotColor: const Color(0xFF17223B),
              dotColor: const Color(0xFFC4C4C4),
              expansionFactor: 4,
              spacing: 5.w,
            ),
          ),

          TextButton(
            onPressed: () {
              if (currentIndex < 2) {
                controller.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeIn,
                );
              } else {
                GoRouter.of(context).pushReplacement(AppRoutes.kLoginView);
              }
            },
            child: Text(
              currentIndex == 2 ? "Get Started" : "Next",
              style: AppTextStyles.semiBold18Red,
            ),
          ),
        ],
      ),
    );
  }
}
