import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/course_entity.dart';

part 'course_model.freezed.dart';
part 'course_model.g.dart';

/// نموذج الكورس - Data Layer
/// يستخدم Freezed لتوليد الكود تلقائياً
@freezed
class CourseModel with _$CourseModel {
  const CourseModel._();

  const factory CourseModel({
    required String id,
    required String title,
    required String description,
    required String level,
    required String duration,
    required double price,
    required String imageUrl,
    @Default(false) bool isEnrolled,
  }) = _CourseModel;

  /// تحويل من JSON
  factory CourseModel.fromJson(Map<String, dynamic> json) =>
      _$CourseModelFromJson(json);

  /// تحويل إلى Entity
  CourseEntity toEntity() {
    return CourseEntity(
      id: id,
      title: title,
      description: description,
      level: level,
      duration: duration,
      price: price,
      imageUrl: imageUrl,
      isEnrolled: isEnrolled,
    );
  }

  /// إنشاء Model من Entity
  factory CourseModel.fromEntity(CourseEntity entity) {
    return CourseModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      level: entity.level,
      duration: entity.duration,
      price: entity.price,
      imageUrl: entity.imageUrl,
      isEnrolled: entity.isEnrolled,
    );
  }
}
