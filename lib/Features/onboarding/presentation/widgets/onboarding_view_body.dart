import 'package:flutter/material.dart';
import 'package:zikola_project/Features/onboarding/data/models/onboarding_model.dart';
import 'custom_onboarding_footer.dart';
import 'custom_onboarding_header.dart';
import 'onboarding_item.dart';

class OnboardingViewBody extends StatefulWidget {
  const OnboardingViewBody({super.key});

  @override
  State<OnboardingViewBody> createState() => _OnboardingViewBodyState();
}

class _OnboardingViewBodyState extends State<OnboardingViewBody> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomOnboardingHeader(currentIndex: currentIndex),
        Expanded(
          child: PageView.builder(
            controller: _controller,
            onPageChanged: (index) => setState(() => currentIndex = index),
            itemCount: onboardingList.length,
            itemBuilder: (context, index) {
              return OnboardingItem(model: onboardingList[index]);
            },
          ),
        ),
        CustomOnboardingFooter(
          controller: _controller,
          currentIndex: currentIndex,
        ),
      ],
    );
  }
}
