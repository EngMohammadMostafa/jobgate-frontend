import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/animated_background.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../auth/presentation/widgets/primary_button.dart';

/// شاشة التعريف بالتطبيق (Onboarding)
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _autoScrollTimer;

  final List<OnboardingItem> _onboardingItems = [
    OnboardingItem(
      imagePath: 'assets/images/onbor1.png',
      title: 'اكتشف آلاف الوظائف',
      description:
          'استكشف آلاف الوظائف في مختلف القطاعات، واختر ما يناسب خبراتك وطموحك بخطوات بسيطة وسريعة',
      color: AppColors.primary,
    ),
    OnboardingItem(
      imagePath: 'assets/images/onbor2.png',
      title: 'طور مهاراتك',
      description:
          'انضم إلى دورات تدريبية احترافية تساعدك على بناء مهارات جديدة وتحسين سيرتك الذاتية',
      color: AppColors.accent,
    ),
    OnboardingItem(
      imagePath: 'assets/images/onbor3.png',
      title: 'استشارات مهنية',
      description:
          'تواصل مع خبراء واستشاريين في مجالك، واحصل على نصائح ذكية تساعدك في تطوير مسارك المهني بثقة',
      color: AppColors.info,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (_currentPage < _onboardingItems.length - 1) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      } else {
        // إيقاف التمرير التلقائي عند الوصول للصفحة الأخيرة
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(StorageConstants.onboardingCompleted, true);

    if (!mounted) return;

    Navigator.pushReplacementNamed(context, '/login');
  }

  void _skipOnboarding() {
    _autoScrollTimer?.cancel();
    _completeOnboarding();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Skip Button
              Align(
                alignment: Alignment.topLeft,
                child: TextButton(
                  onPressed: _skipOnboarding,
                  child: Text('تخطي', style: AppTextStyles.labelMedium),
                ),
              ),

              // PageView
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemCount: _onboardingItems.length,
                  itemBuilder: (context, index) {
                    return _buildOnboardingItem(_onboardingItems[index]);
                  },
                ),
              ),

              // Page Indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _onboardingItems.length,
                  (index) => _buildPageIndicator(index),
                ),
              ),
              const SizedBox(height: 32),

              // Action Buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    if (_currentPage == _onboardingItems.length - 1)
                      PrimaryButton(
                        text: 'ابدأ الآن',
                        onPressed: _completeOnboarding,
                      )
                    else
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                _autoScrollTimer?.cancel();
                                _pageController.previousPage(
                                  duration: const Duration(milliseconds: 400),
                                  curve: Curves.easeInOut,
                                );
                                _startAutoScroll();
                              },
                              child: const Text('السابق'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: PrimaryButton(
                              text: 'التالي',
                              onPressed: () {
                                _autoScrollTimer?.cancel();
                                _pageController.nextPage(
                                  duration: const Duration(milliseconds: 400),
                                  curve: Curves.easeInOut,
                                );
                                _startAutoScroll();
                              },
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOnboardingItem(OnboardingItem item) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Image
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 5,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                item.imagePath,
                height: 350,
                width: 350,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 48),

          // Title
          Text(
            item.title,
            style: AppTextStyles.headlineLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),

          // Description
          Text(
            item.description,
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildPageIndicator(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: _currentPage == index ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: _currentPage == index ? AppColors.primary : AppColors.border,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

/// نموذج عنصر Onboarding
class OnboardingItem {
  final String imagePath;
  final String title;
  final String description;
  final Color color;

  OnboardingItem({
    required this.imagePath,
    required this.title,
    required this.description,
    required this.color,
  });
}
