class OnboardingModel {
  final String image;
  final String title;
  final String subTitle;

  OnboardingModel({
    required this.image,
    required this.title,
    required this.subTitle,
  });
}

List<OnboardingModel> onboardingList = [
  OnboardingModel(
    image: "assets/images/onboarding1.png",
    title: "Choose Products",
    subTitle:
        "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.",
  ),
  OnboardingModel(
    image: "assets/images/onboarding2.png",
    title: "Make Payment",
    subTitle:
        "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.",
  ),
  OnboardingModel(
    image: "assets/images/onboarding3.png",
    title: "Get Your Order",
    subTitle:
        "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.",
  ),
];
