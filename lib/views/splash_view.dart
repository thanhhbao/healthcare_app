import 'package:flutter/material.dart';
import 'package:healthcare_app/components/primary_button.dart';
import 'package:healthcare_app/views/auth_option_view.dart.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  int currentPage = 0;

  final List<Map<String, String>> onboardingData = [
    {
      'title': 'Find the best doctors in your vicinity',
      'desc':
          'With the help of our intelligent algorithms, now locate the best doctors around your vicinity at total ease your account',
    },
    {
      'title': 'Get instant appointment booking',
      'desc':
          'Skip the waiting line. Book appointments with top doctors instantly with just a few taps.',
    },
    {
      'title': 'Secure and reliable service',
      'desc':
          'Your health data is encrypted and protected. We care about your privacy and trust.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/splashscreen.png',
              fit: BoxFit.cover,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.45,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,

                        onPageChanged: (index) {
                          setState(() => currentPage = index);
                        },
                        itemCount: onboardingData.length,
                        itemBuilder: (context, index) => Column(
                          children: [
                            Text(
                              onboardingData[index]['title']!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              onboardingData[index]['desc']!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 15,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SmoothPageIndicator(
                      controller: _pageController,
                      count: onboardingData.length,
                      effect: const ExpandingDotsEffect(
                        activeDotColor: Color(0xFF0265F1),
                        dotColor: Colors.grey,
                        dotHeight: 8,
                        dotWidth: 8,
                      ),
                    ),
                    const SizedBox(height: 20),
                    PrimaryButton(
                      label: 'Next',
                      onPressed: () {
                        if (currentPage == onboardingData.length - 1) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Login(),
                            ),
                          );
                        } else {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
