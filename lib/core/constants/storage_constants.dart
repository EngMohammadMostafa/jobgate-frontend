/// ثوابت التخزين المحلي
class StorageConstants {
  StorageConstants._(); // Private constructor

  // Secure Storage Keys (للبيانات الحساسة)
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String userPassword = 'user_password';

  // Shared Preferences Keys
  static const String userId = 'user_id';
  static const String userEmail = 'user_email';
  static const String userName = 'user_name';
  static const String userRole = 'user_role'; // job_seeker, employer, consultant
  static const String userPhone = 'user_phone';
  static const String userAvatar = 'user_avatar';
  
  // App Settings
  static const String isFirstTime = 'is_first_time';
  static const String language = 'language'; // ar, en
  static const String themeMode = 'theme_mode'; // light, dark, system
  static const String notificationsEnabled = 'notifications_enabled';
  
  // Onboarding
  static const String onboardingCompleted = 'onboarding_completed';
  
  // Cache
  static const String lastSyncTime = 'last_sync_time';
  static const String cachedJobs = 'cached_jobs';
  static const String cachedProfile = 'cached_profile';
}
