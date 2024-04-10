import 'package:services_app/utils/resources.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  int onboardingIndex = 0;
  int oddIndex = 0;
  int evenIndex = 0;
  List<String> imageAssets = [
    'assets/icons/logo.png',
    'assets/icons/onboarding/onboarding_two.png',
    'assets/icons/onboarding/onboarding_four.png',
  ];
  List<String> onboardingTexts = [
    AppConstants.onboardingText1,
    AppConstants.onboardingText2,
    AppConstants.onboardingText3,
  ];
  @override
  void initState() {
    super.initState();
    setOnboardingData();
  }

  setOnboardingData() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(AppConstants.isOnboardingDone, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedCrossFade(
        crossFadeState: onboardingIndex.isOdd
            ? CrossFadeState.showFirst
            : CrossFadeState.showSecond,
        duration: const Duration(milliseconds: 500),
        sizeCurve: Curves.decelerate,
        firstCurve: Curves.decelerate,
        firstChild: OnboardingPageBody(
          imageAsset: imageAssets[oddIndex],
          text: onboardingTexts[oddIndex],
          pageIndex: oddIndex,
          totalPage: onboardingTexts.length,
          onTap: () {
            if (onboardingIndex == onboardingTexts.length - 1) {
              RouterHelper()
                  .pushReplacement(context, const RegisterOnboarding());
            } else {
              setState(() {
                onboardingIndex += 1;
                evenIndex = oddIndex + 1;
              });
            }
          },
        ),
        secondChild: OnboardingPageBody(
          imageAsset: imageAssets[evenIndex],
          text: onboardingTexts[evenIndex],
          pageIndex: evenIndex,
          totalPage: onboardingTexts.length,
          onTap: () {
            if (onboardingIndex == onboardingTexts.length - 1) {
              RouterHelper()
                  .pushReplacement(context, const RegisterOnboarding());
            } else {
              setState(() {
                onboardingIndex += 1;
                oddIndex = evenIndex + 1;
              });
            }
          },
        ),
      ),
    );
  }
}
