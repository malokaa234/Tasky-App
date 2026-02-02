import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:todo_app/screens/auth/views/login_screen.dart';

class OnboarrdingScreen extends StatefulWidget {
  const OnboarrdingScreen({super.key});
  static const String routeName = 'OnboarrdingScreen';

  @override
  State<OnboarrdingScreen> createState() => _OnboarrdingScreenState();
}

class _OnboarrdingScreenState extends State<OnboarrdingScreen> {
  final List<OnboardingData> onboardingList = fillOnboardingData();
  int index = 0;
  final PageController controller = PageController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 260,
                child: PageView.builder(
                  controller: controller,
                  itemCount: onboardingList.length, // <<< مهم جداً
                  onPageChanged: (value) {
                    setState(() {
                      index = value;
                    });
                  },
                  itemBuilder: (context, pageIndex) {
                    return CustomAnimatedWidget(
                      index: pageIndex,
                      delay: 200 + (pageIndex * 100),
                      child: Image.asset(onboardingList[pageIndex].imagePath),
                    );
                  },
                ),
              ),
              const SizedBox(height: 35),
              SmoothPageIndicator(
                controller: controller,
                count: onboardingList.length,
                effect: const ExpandingDotsEffect(
                  dotHeight: 6,
                  dotWidth: 6,
                  expansionFactor: 3,
                  spacing: 8,
                ),
              ),
              const SizedBox(height: 50),
              CustomAnimatedWidget(
                index: index,
                delay: 200,
                child: Text(
                  onboardingList[index].title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 32,
                    color: Color(0xff24252C),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              CustomAnimatedWidget(
                index: index,
                delay: 300,
                child: Text(
                  onboardingList[index].describtion,
                  style: const TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                    color: Color(0xff6E6A7C),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: MaterialButton(
                    height: 48,
                    onPressed: () {
                      if (index < onboardingList.length - 1) {
                        controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      } else {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      }
                    },
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), // <<< صحّحت هنا
                    ),
                    color: const Color(0xff5F33E1),
                    child: Text(
                      (index < onboardingList.length - 1)
                          ? 'Next'
                          : 'Get started',
                      style: const TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        color: Color(0xffffffff),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OnboardingData {
  String title;
  String imagePath;
  String describtion;
  OnboardingData({
    required this.title,
    required this.imagePath,
    required this.describtion,
  });
}

List<OnboardingData> fillOnboardingData() {
  return [
    OnboardingData(
      title: 'Manage your tasks',
      imagePath: 'assets/images/onboarding1.png',
      describtion:
          'You can easily manage all of your daily tasks in DoMe for free',
    ),
    OnboardingData(
      title: 'Create daily routine',
      imagePath: 'assets/images/onboarding2.png',
      describtion:
          'In Tasky you can create your personalized routine to stay productive',
    ),
    OnboardingData(
      title: 'Organize your tasks',
      imagePath: 'assets/images/onboarding3.png',
      describtion:
          'You can organize your daily tasks by adding your tasks into separate categories',
    ),
  ];
}

class CustomAnimatedWidget extends StatelessWidget {
  const CustomAnimatedWidget({
    super.key,
    required this.child,
    required this.delay,
    required this.index,
  });
  final int index;
  final int delay;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    // استخدمت delay كـ duration للتأثير، ولكن لا تجعليه صفر
    final dur = Duration(milliseconds: delay);
    if (index == 1) {
      return FadeInDown(duration: dur, child: child);
    }
    return FadeInUp(duration: dur, child: child);
  }
}
