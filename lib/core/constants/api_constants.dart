/// ثوابت API المستخدمة في التطبيق
class ApiConstants {
  ApiConstants._(); // Private constructor

  // Base URLs
  static const String baseUrl = 'https://api.jobgate.com'; // TODO: استبدل بالـ URL الحقيقي
  static const String apiVersion = '/api/v1';
  static const String fullBaseUrl = '$baseUrl$apiVersion';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // Auth Endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String verifyEmail = '/auth/verify-email';

  // User Endpoints
  static const String profile = '/user/profile';
  static const String updateProfile = '/user/profile/update';
  static const String uploadResume = '/user/resume/upload';
  static const String deleteAccount = '/user/delete';

  // Jobs Endpoints
  static const String jobs = '/jobs';
  static const String jobDetails = '/jobs/:id';
  static const String applyJob = '/jobs/:id/apply';
  static const String savedJobs = '/jobs/saved';
  static const String appliedJobs = '/jobs/applied';

  // Company Endpoints
  static const String companies = '/companies';
  static const String companyDetails = '/companies/:id';
  static const String companyJobs = '/companies/:id/jobs';
  static const String postJob = '/companies/jobs/post';

  // Consultant Endpoints
  static const String consultants = '/consultants';
  static const String consultantDetails = '/consultants/:id';
  static const String bookConsultation = '/consultants/:id/book';
  static const String myConsultations = '/consultations/my';

  // Courses Endpoints
  static const String courses = '/courses';
  static const String courseDetails = '/courses/:id';
  static const String enrollCourse = '/courses/:id/enroll';
  static const String myCourses = '/courses/my';

  // AI Assistant Endpoints
  static const String aiChat = '/ai/chat';
  static const String generateCoverLetter = '/ai/cover-letter';
  static const String jobRecommendations = '/ai/recommendations/jobs';
  static const String courseRecommendations = '/ai/recommendations/courses';

  // Notifications Endpoints
  static const String notifications = '/notifications';
  static const String markNotificationRead = '/notifications/:id/read';
  static const String markAllNotificationsRead = '/notifications/read-all';

  // Search Endpoints
  static const String searchJobs = '/search/jobs';
  static const String searchCompanies = '/search/companies';
  static const String searchConsultants = '/search/consultants';
  static const String searchCourses = '/search/courses';
}
