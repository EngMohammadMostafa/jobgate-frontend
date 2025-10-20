import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/user_model.dart';
import 'dart:convert';

/// مصدر البيانات المحلي للمصادقة (Auth Local Data Source)
abstract class AuthLocalDataSource {
  Future<void> saveAuthTokens({
    required String accessToken,
    required String refreshToken,
  });

  Future<String?> getAccessToken();

  Future<String?> getRefreshToken();

  Future<void> saveUser(UserModel user);

  Future<UserModel?> getUser();

  Future<void> clearAuthData();

  Future<bool> isLoggedIn();
}

/// تنفيذ مصدر البيانات المحلي
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage secureStorage;
  final SharedPreferences sharedPreferences;

  AuthLocalDataSourceImpl({
    required this.secureStorage,
    required this.sharedPreferences,
  });

  @override
  Future<void> saveAuthTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    try {
      await secureStorage.write(
        key: StorageConstants.accessToken,
        value: accessToken,
      );
      await secureStorage.write(
        key: StorageConstants.refreshToken,
        value: refreshToken,
      );
    } catch (e) {
      throw const CacheException('Failed to save tokens');
    }
  }

  @override
  Future<String?> getAccessToken() async {
    try {
      return await secureStorage.read(key: StorageConstants.accessToken);
    } catch (e) {
      throw const CacheException('Failed to get access token');
    }
  }

  @override
  Future<String?> getRefreshToken() async {
    try {
      return await secureStorage.read(key: StorageConstants.refreshToken);
    } catch (e) {
      throw const CacheException('Failed to get refresh token');
    }
  }

  @override
  Future<void> saveUser(UserModel user) async {
    try {
      await sharedPreferences.setString(
        StorageConstants.userId,
        user.id,
      );
      await sharedPreferences.setString(
        StorageConstants.userEmail,
        user.email,
      );
      await sharedPreferences.setString(
        StorageConstants.userName,
        user.name,
      );
      await sharedPreferences.setString(
        StorageConstants.userRole,
        user.role,
      );
      if (user.phone != null) {
        await sharedPreferences.setString(
          StorageConstants.userPhone,
          user.phone!,
        );
      }
      if (user.avatar != null) {
        await sharedPreferences.setString(
          StorageConstants.userAvatar,
          user.avatar!,
        );
      }
      // حفظ بيانات المستخدم الكاملة كـ JSON
      await sharedPreferences.setString(
        StorageConstants.cachedProfile,
        jsonEncode(user.toJson()),
      );
    } catch (e) {
      throw const CacheException('Failed to save user');
    }
  }

  @override
  Future<UserModel?> getUser() async {
    try {
      final userJson = sharedPreferences.getString(StorageConstants.cachedProfile);
      if (userJson != null) {
        return UserModel.fromJson(jsonDecode(userJson));
      }
      return null;
    } catch (e) {
      throw const CacheException('Failed to get user');
    }
  }

  @override
  Future<void> clearAuthData() async {
    try {
      await secureStorage.delete(key: StorageConstants.accessToken);
      await secureStorage.delete(key: StorageConstants.refreshToken);
      await sharedPreferences.remove(StorageConstants.userId);
      await sharedPreferences.remove(StorageConstants.userEmail);
      await sharedPreferences.remove(StorageConstants.userName);
      await sharedPreferences.remove(StorageConstants.userRole);
      await sharedPreferences.remove(StorageConstants.userPhone);
      await sharedPreferences.remove(StorageConstants.userAvatar);
      await sharedPreferences.remove(StorageConstants.cachedProfile);
    } catch (e) {
      throw const CacheException('Failed to clear auth data');
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      final accessToken = await getAccessToken();
      return accessToken != null && accessToken.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}
