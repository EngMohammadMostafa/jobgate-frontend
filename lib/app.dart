import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/theme/app_theme.dart';
import 'features/splash/presentation/pages/splash_page.dart';
import 'features/onboarding/presentation/pages/onboarding_page.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/register_page.dart';
import 'features/jobs/presentation/pages/jobs_list_page.dart';
import 'features/courses/presentation/pages/courses_list_page.dart';
import 'features/courses/presentation/pages/course_details_page.dart';
import 'features/consultations/presentation/pages/consultants_list_page.dart';
import 'features/consultations/presentation/pages/consultant_details_page.dart';
import 'features/consultations/presentation/pages/booking_page.dart';
import 'features/consultations/presentation/pages/my_bookings_page.dart';
import 'features/consultations/domain/entities/consultant_entity.dart';
import 'features/jobs/presentation/pages/job_details_page.dart';
import 'features/jobs/presentation/pages/apply_job_page.dart';
import 'layout/main_layout.dart';
import 'core/animations/page_transitions.dart';

class JobGateApp extends StatelessWidget {
  const JobGateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Job Gate',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('ar', 'SA'),
        Locale('en', 'US'),
      ],
      locale: const Locale('ar', 'SA'),
      home: const SplashPage(),
      routes: {
        '/splash': (context) => const SplashPage(),
        '/onboarding': (context) => const OnboardingPage(),
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/jobs': (context) => const JobsListPage(),
        '/courses': (context) => const CoursesListPage(),
        '/consultants': (context) => const ConsultantsListPage(),
        '/my-bookings': (context) => const MyBookingsPage(),
      },
      onGenerateRoute: (settings) {
        // Main Layout with Role
        if (settings.name == '/home') {
          final role = settings.arguments as String? ?? 'job_seeker';
          return PageTransitions.fadeScale(MainLayout(role: role));
        }

        // Job Details
        if (settings.name == '/job-details') {
          final jobId = settings.arguments as String;
          return PageTransitions.slideFromRight(
            JobDetailsPage(jobId: jobId),
          );
        }

        // Apply Job
        if (settings.name == '/apply-job') {
          final args = settings.arguments as Map<String, dynamic>;
          final jobId = args['jobId'] as String;
          final jobTitle = args['jobTitle'] as String;
          return PageTransitions.slideFromBottom(
            ApplyJobPage(
              jobId: jobId,
              jobTitle: jobTitle,
            ),
          );
        }

        // Course Details
        if (settings.name == '/course-details') {
          final courseId = settings.arguments as String;
          return PageTransitions.slideFromRight(
            CourseDetailsPage(courseId: courseId),
          );
        }

        // Consultant Details
        if (settings.name == '/consultant-details') {
          final consultantId = settings.arguments as String;
          return PageTransitions.slideFromRight(
            ConsultantDetailsPage(consultantId: consultantId),
          );
        }

        // Booking Consultation
        if (settings.name == '/book-consultation') {
          final args = settings.arguments as Map<String, dynamic>;
          final consultant = args['consultant'] as ConsultantEntity;
          final slot = args['slot'] as String;
          return PageTransitions.slideFromBottom(
            BookingPage(
              consultant: consultant,
              selectedSlot: slot,
            ),
          );
        }

        return null;
      },
    );
  }
}
