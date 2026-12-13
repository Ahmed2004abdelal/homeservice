class OnboardingModel {
  final String image;
  final String title;
  final String description;

  const OnboardingModel({
    required this.image,
    required this.title,
    required this.description,
  });
}

const List<OnboardingModel> onboardingData = [
  OnboardingModel(
    image: 'assets/images/onboarding1.png',
    title: 'Find best solution for your home',
    description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fringilla in sed risus sit.',
  ),
  OnboardingModel(
    image: 'assets/images/onboarding2.png',
    title: 'Provide best quality service in budget',
    description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fringilla in sed risus sit.',
  ),
  OnboardingModel(
    image: 'assets/images/onboarding1.png',
    title: 'Get best service experience with us',
    description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fringilla in sed risus sit.',
  ),
];
