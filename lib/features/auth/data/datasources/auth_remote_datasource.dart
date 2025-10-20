import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../models/auth_response_model.dart';
import '../models/user_model.dart';

/// مصدر البيانات البعيد للمصادقة (Auth Remote Data Source)
abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  });

  Future<AuthResponseModel> register({
    required String email,
    required String password,
    required String name,
    required String role,
    String? phone,
  });

  Future<void> logout();

  Future<AuthResponseModel> refreshToken(String refreshToken);

  Future<void> forgotPassword(String email);

  Future<void> resetPassword({
    required String token,
    required String newPassword,
  });

  Future<void> verifyEmail(String token);

  Future<UserModel> getCurrentUser();
}

/// تنفيذ مصدر البيانات البعيد
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient dioClient;

  AuthRemoteDataSourceImpl(this.dioClient);

  @override
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    try {
      // TODO: استبدل هذا بالطلب الحقيقي عندما يكون API جاهزاً
      // Mock Authentication
      await Future.delayed(const Duration(seconds: 2));

      // التحقق من بيانات الدخول
      if (password.length < 6) {
        throw const AuthenticationException(
          'كلمة المرور يجب أن تكون 6 أحرف على الأقل',
        );
      }

      // إنشاء مستخدم وهمي
      final mockUser = UserModel(
        id: '1',
        email: email,
        name: email.split('@')[0],
        role: 'job_seeker',
        isEmailVerified: true,
        createdAt: DateTime.now(),
      );

      return AuthResponseModel(
        user: mockUser,
        accessToken:
            'mock_access_token_${DateTime.now().millisecondsSinceEpoch}',
        refreshToken:
            'mock_refresh_token_${DateTime.now().millisecondsSinceEpoch}',
        expiresAt: DateTime.now().add(const Duration(days: 7)),
      );

      /* الكود الحقيقي للـ API:
      final response = await dioClient.post(
        ApiConstants.login,
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        return AuthResponseModel.fromJson(response.data['data']);
      } else {
        throw const ServerException('Login failed');
      }
      */
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException('Login failed');
    }
  }

  @override
  Future<AuthResponseModel> register({
    required String email,
    required String password,
    required String name,
    required String role,
    String? phone,
  }) async {
    try {
      // TODO: استبدل هذا بالطلب الحقيقي عندما يكون API جاهزاً
      // Mock Registration
      await Future.delayed(const Duration(seconds: 2));

      // التحقق من البيانات
      if (password.length < 6) {
        throw const ValidationException(
          'كلمة المرور يجب أن تكون 6 أحرف على الأقل',
        );
      }

      if (name.length < 3) {
        throw const ValidationException('الاسم يجب أن يكون 3 أحرف على الأقل');
      }

      // إنشاء مستخدم جديد
      final mockUser = UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        name: name,
        role: role,
        phone: phone,
        isEmailVerified: false,
        createdAt: DateTime.now(),
      );

      return AuthResponseModel(
        user: mockUser,
        accessToken:
            'mock_access_token_${DateTime.now().millisecondsSinceEpoch}',
        refreshToken:
            'mock_refresh_token_${DateTime.now().millisecondsSinceEpoch}',
        expiresAt: DateTime.now().add(const Duration(days: 7)),
      );

      /* الكود الحقيقي للـ API:
      final response = await dioClient.post(
        ApiConstants.register,
        data: {
          'email': email,
          'password': password,
          'name': name,
          'role': role,
          if (phone != null) 'phone': phone,
        },
      );

      if (response.statusCode == 201 && response.data != null) {
        return AuthResponseModel.fromJson(response.data['data']);
      } else {
        throw const ServerException('Registration failed');
      }
      */
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException('Registration failed');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await dioClient.post(ApiConstants.logout);
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException('Logout failed');
    }
  }

  @override
  Future<AuthResponseModel> refreshToken(String refreshToken) async {
    try {
      final response = await dioClient.post(
        ApiConstants.refreshToken,
        data: {'refresh_token': refreshToken},
      );

      if (response.statusCode == 200 && response.data != null) {
        return AuthResponseModel.fromJson(response.data['data']);
      } else {
        throw const ServerException('Token refresh failed');
      }
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException('Token refresh failed');
    }
  }

  @override
  Future<void> forgotPassword(String email) async {
    try {
      await dioClient.post(ApiConstants.forgotPassword, data: {'email': email});
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException('Forgot password failed');
    }
  }

  @override
  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    try {
      await dioClient.post(
        ApiConstants.resetPassword,
        data: {'token': token, 'password': newPassword},
      );
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException('Reset password failed');
    }
  }

  @override
  Future<void> verifyEmail(String token) async {
    try {
      await dioClient.post(ApiConstants.verifyEmail, data: {'token': token});
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException('Email verification failed');
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final response = await dioClient.get(ApiConstants.profile);

      if (response.statusCode == 200 && response.data != null) {
        return UserModel.fromJson(response.data['data']);
      } else {
        throw const ServerException('Failed to get user');
      }
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException('Failed to get user');
    }
  }
}
