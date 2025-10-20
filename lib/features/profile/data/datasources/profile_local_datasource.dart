import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/profile_model.dart';

abstract class ProfileLocalDataSource {
  Future<ProfileModel> getProfile();
  Future<ProfileModel> updateProfile(ProfileModel profile);
  Future<void> clearProfile();
}

class ProfileLocalDataSourceImpl implements ProfileLocalDataSource {
  final SharedPreferences sharedPreferences;
  final FlutterSecureStorage secureStorage;

  ProfileLocalDataSourceImpl({
    required this.sharedPreferences,
    required this.secureStorage,
  });

  @override
  Future<ProfileModel> getProfile() async {
    try {
      final profileJson = sharedPreferences.getString(StorageConstants.cachedProfile);
      
      if (profileJson == null) {
        throw const CacheException('No profile data found');
      }
      
      return ProfileModel.fromJson(jsonDecode(profileJson));
    } catch (e) {
      throw const CacheException('Failed to get profile');
    }
  }

  @override
  Future<ProfileModel> updateProfile(ProfileModel profile) async {
    try {
      await sharedPreferences.setString(
        StorageConstants.cachedProfile,
        jsonEncode(profile.toJson()),
      );
      
      await sharedPreferences.setString(
        StorageConstants.userName,
        profile.name,
      );
      
      if (profile.phone != null) {
        await sharedPreferences.setString(
          StorageConstants.userPhone,
          profile.phone!,
        );
      }
      
      if (profile.avatar != null) {
        await sharedPreferences.setString(
          StorageConstants.userAvatar,
          profile.avatar!,
        );
      }
      
      return profile;
    } catch (e) {
      throw const CacheException('Failed to update profile');
    }
  }

  @override
  Future<void> clearProfile() async {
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
      throw const CacheException('Failed to clear profile');
    }
  }
}
