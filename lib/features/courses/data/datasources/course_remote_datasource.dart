import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/error/exceptions.dart';
import '../models/course_model.dart';

/// مصدر البيانات البعيد للكورسات
abstract class CourseRemoteDataSource {
  /// الحصول على قائمة الكورسات
  Future<List<CourseModel>> getCourses();

  /// الحصول على تفاصيل كورس محدد
  Future<CourseModel> getCourseDetails(String id);

  /// التسجيل في كورس
  Future<void> enrollInCourse(String id);
}

/// تنفيذ مصدر البيانات البعيد
class CourseRemoteDataSourceImpl implements CourseRemoteDataSource {
  // في المستقبل سيتم استخدام DioClient للـ API الحقيقي
  // final DioClient dioClient;
  // CourseRemoteDataSourceImpl(this.dioClient);

  // قائمة محلية لتخزين حالة التسجيل (مؤقتة)
  final List<String> _enrolledCourses = [];

  @override
  Future<List<CourseModel>> getCourses() async {
    try {
      // قراءة البيانات من ملف Mock JSON
      final String response =
          await rootBundle.loadString('assets/mock/courses_mock.json');
      final List<dynamic> data = json.decode(response);

      // تحويل JSON إلى List<CourseModel>
      final courses = data.map((json) {
        final course = CourseModel.fromJson(json);
        // تحديث حالة التسجيل من القائمة المحلية
        return course.copyWith(isEnrolled: _enrolledCourses.contains(course.id));
      }).toList();

      return courses;

      // ====== الكود الحقيقي للـ API (معطل حالياً) ======
      // final response = await dioClient.get(ApiConstants.coursesEndpoint);
      // final List<dynamic> data = response.data['data'];
      // return data.map((json) => CourseModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException('فشل في تحميل الكورسات: ${e.toString()}');
    }
  }

  @override
  Future<CourseModel> getCourseDetails(String id) async {
    try {
      // قراءة البيانات من ملف Mock JSON
      final String response =
          await rootBundle.loadString('assets/mock/courses_mock.json');
      final List<dynamic> data = json.decode(response);

      // البحث عن الكورس بالـ ID
      final courseJson = data.firstWhere(
        (json) => json['id'] == id,
        orElse: () => throw const NotFoundException('الكورس غير موجود'),
      );

      final course = CourseModel.fromJson(courseJson);
      // تحديث حالة التسجيل
      return course.copyWith(isEnrolled: _enrolledCourses.contains(id));

      // ====== الكود الحقيقي للـ API (معطل حالياً) ======
      // final response = await dioClient.get('${ApiConstants.coursesEndpoint}/$id');
      // return CourseModel.fromJson(response.data['data']);
    } catch (e) {
      if (e is NotFoundException) rethrow;
      throw ServerException('فشل في تحميل تفاصيل الكورس: ${e.toString()}');
    }
  }

  @override
  Future<void> enrollInCourse(String id) async {
    try {
      // محاكاة التسجيل في الكورس
      await Future.delayed(const Duration(seconds: 1));

      // إضافة الكورس للقائمة المحلية
      if (!_enrolledCourses.contains(id)) {
        _enrolledCourses.add(id);
      }

      // ====== الكود الحقيقي للـ API (معطل حالياً) ======
      // await dioClient.post(
      //   '${ApiConstants.coursesEndpoint}/$id/enroll',
      //   data: {'userId': currentUserId},
      // );
    } catch (e) {
      throw ServerException('فشل في التسجيل في الكورس: ${e.toString()}');
    }
  }
}
