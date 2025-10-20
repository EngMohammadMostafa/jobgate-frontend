import 'package:get_it/get_it.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/network/dio_client.dart';
import 'core/network/network_info.dart';
import 'features/auth/data/datasources/auth_local_datasource.dart';
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/logout_usecase.dart';
import 'features/auth/domain/usecases/register_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/jobs/data/datasources/job_remote_datasource.dart';
import 'features/jobs/data/repositories/job_repository_impl.dart';
import 'features/jobs/domain/repositories/job_repository.dart';
import 'features/jobs/domain/usecases/apply_job_usecase.dart';
import 'features/jobs/domain/usecases/get_job_details_usecase.dart';
import 'features/jobs/domain/usecases/get_jobs_usecase.dart';
import 'features/jobs/presentation/blocs/apply_job_bloc.dart';
import 'features/jobs/presentation/blocs/job_details_bloc.dart';
import 'features/jobs/presentation/blocs/jobs_list_bloc.dart';
import 'features/courses/data/datasources/course_remote_datasource.dart';
import 'features/courses/data/repositories/course_repository_impl.dart';
import 'features/courses/domain/repositories/course_repository.dart';
import 'features/courses/domain/usecases/enroll_course_usecase.dart';
import 'features/courses/domain/usecases/get_course_details_usecase.dart';
import 'features/courses/domain/usecases/get_courses_usecase.dart';
import 'features/courses/presentation/blocs/course_details_bloc.dart';
import 'features/courses/presentation/blocs/courses_list_bloc.dart';
import 'features/consultations/data/datasources/consultation_remote_datasource.dart';
import 'features/consultations/data/repositories/consultation_repository_impl.dart';
import 'features/consultations/domain/repositories/consultation_repository.dart';
import 'features/consultations/domain/usecases/book_consultation_usecase.dart';
import 'features/consultations/domain/usecases/get_consultant_details_usecase.dart';
import 'features/consultations/domain/usecases/get_consultants_usecase.dart';
import 'features/consultations/domain/usecases/get_my_bookings_usecase.dart';
import 'features/consultations/presentation/blocs/booking_bloc.dart';
import 'features/consultations/presentation/blocs/consultant_details_bloc.dart';
import 'features/consultations/presentation/blocs/consultants_list_bloc.dart';
import 'features/consultations/presentation/blocs/my_bookings_bloc.dart';
import 'features/profile/data/datasources/profile_local_datasource.dart';
import 'features/profile/data/repositories/profile_repository_impl.dart';
import 'features/profile/domain/repositories/profile_repository.dart';
import 'features/profile/domain/usecases/get_profile_usecase.dart';
import 'features/profile/domain/usecases/update_profile_usecase.dart';
import 'features/profile/domain/usecases/logout_usecase.dart' as profile_logout;
import 'features/profile/presentation/bloc/profile_bloc.dart';

/// Service Locator للـ Dependency Injection
final sl = GetIt.instance;

/// تهيئة جميع الـ Dependencies
Future<void> initializeDependencies() async {
  // =====================================================
  // Core
  // =====================================================
  
  // Network Info
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());

  // Dio Client
  sl.registerLazySingleton<DioClient>(() => DioClient(sl()));

  // External Dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  const secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );
  sl.registerLazySingleton<FlutterSecureStorage>(() => secureStorage);

  // =====================================================
  // Features - Auth
  // =====================================================

  // Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(
      secureStorage: sl(),
      sharedPreferences: sl(),
    ),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  // Use Cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));

  // BLoC
  sl.registerFactory(
    () => AuthBloc(
      loginUseCase: sl(),
      registerUseCase: sl(),
      logoutUseCase: sl(),
    ),
  );

  // =====================================================
  // Features - Jobs
  // =====================================================

  // Data Sources
  sl.registerLazySingleton<JobRemoteDataSource>(
    () => JobRemoteDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<JobRepository>(
    () => JobRepositoryImpl(remoteDataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetJobsUseCase(sl()));
  sl.registerLazySingleton(() => GetJobDetailsUseCase(sl()));
  sl.registerLazySingleton(() => ApplyJobUseCase(sl()));

  // BLoCs
  sl.registerFactory(() => JobsListBloc(getJobsUseCase: sl()));
  sl.registerFactory(() => JobDetailsBloc(getJobDetailsUseCase: sl()));
  sl.registerFactory(() => ApplyJobBloc(applyJobUseCase: sl()));

  // =====================================================
  // Features - Courses
  // =====================================================

  // Data Sources
  sl.registerLazySingleton<CourseRemoteDataSource>(
    () => CourseRemoteDataSourceImpl(),
  );

  // Repository
  sl.registerLazySingleton<CourseRepository>(
    () => CourseRepositoryImpl(remoteDataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetCoursesUseCase(sl()));
  sl.registerLazySingleton(() => GetCourseDetailsUseCase(sl()));
  sl.registerLazySingleton(() => EnrollCourseUseCase(sl()));

  // BLoCs
  sl.registerFactory(() => CoursesListBloc(getCoursesUseCase: sl()));
  sl.registerFactory(() => CourseDetailsBloc(
        getCourseDetailsUseCase: sl(),
        enrollCourseUseCase: sl(),
      ));

  // =====================================================
  // Features - Consultations
  // =====================================================

  // Data Sources
  sl.registerLazySingleton<ConsultationRemoteDataSource>(
    () => ConsultationRemoteDataSourceImpl(),
  );

  // Repository
  sl.registerLazySingleton<ConsultationRepository>(
    () => ConsultationRepositoryImpl(remoteDataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetConsultantsUseCase(sl()));
  sl.registerLazySingleton(() => GetConsultantDetailsUseCase(sl()));
  sl.registerLazySingleton(() => BookConsultationUseCase(sl()));
  sl.registerLazySingleton(() => GetMyBookingsUseCase(sl()));

  // BLoCs
  sl.registerFactory(() => ConsultantsListBloc(getConsultantsUseCase: sl()));
  sl.registerFactory(() => ConsultantDetailsBloc(
        getConsultantDetailsUseCase: sl(),
      ));
  sl.registerFactory(() => BookingBloc(bookConsultationUseCase: sl()));
  sl.registerFactory(() => MyBookingsBloc(getMyBookingsUseCase: sl()));

  // =====================================================
  // Features - Profile
  // =====================================================

  // Data Sources
  sl.registerLazySingleton<ProfileLocalDataSource>(
    () => ProfileLocalDataSourceImpl(
      sharedPreferences: sl(),
      secureStorage: sl(),
    ),
  );

  // Repository
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(localDataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetProfileUseCase(sl()));
  sl.registerLazySingleton(() => UpdateProfileUseCase(sl()));
  sl.registerLazySingleton(() => profile_logout.LogoutUseCase(sl()));

  // BLoCs
  sl.registerFactory(() => ProfileBloc(
        getProfileUseCase: sl(),
        updateProfileUseCase: sl(),
        logoutUseCase: sl(),
      ));
  // =====================================================
  // TODO: Add other features here
  // =====================================================
}
