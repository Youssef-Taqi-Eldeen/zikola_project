import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:zikola_project/Core/routing/app_routes.dart';
import 'package:zikola_project/Core/utils/app_text_styles.dart';

class CustomOnboardingHeader extends StatelessWidget {
  final int currentIndex;
  const CustomOnboardingHeader({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.0.w),
      child: Row(
        children: [
          Text("${currentIndex + 1}", style: AppTextStyles.semiBold18Black),
          Text("/3", style: AppTextStyles.semiBold18Grey),
          Spacer(),
          TextButton(
            onPressed: () {
              GoRouter.of(context).pushReplacement(AppRoutes.kLoginView);
            },
            child: Text("Skip", style: AppTextStyles.semiBold18Black),
          ),
        ],
      ),
    );
  }
}
