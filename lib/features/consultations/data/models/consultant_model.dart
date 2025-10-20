import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/consultant_entity.dart';

part 'consultant_model.freezed.dart';
part 'consultant_model.g.dart';

/// نموذج الاستشاري - Data Layer
/// يستخدم Freezed لتوليد الكود تلقائياً
@freezed
class ConsultantModel with _$ConsultantModel {
  const ConsultantModel._();

  const factory ConsultantModel({
    required String id,
    required String name,
    required String specialization,
    required double rating,
    required int experienceYears,
    required double pricePerHour,
    required List<String> availableSlots,
    required String imageUrl,
    @Default('') String bio,
    @Default(0) int totalConsultations,
  }) = _ConsultantModel;

  /// تحويل من JSON
  factory ConsultantModel.fromJson(Map<String, dynamic> json) =>
      _$ConsultantModelFromJson(json);

  /// تحويل إلى Entity
  ConsultantEntity toEntity() {
    return ConsultantEntity(
      id: id,
      name: name,
      specialization: specialization,
      rating: rating,
      experienceYears: experienceYears,
      pricePerHour: pricePerHour,
      availableSlots: availableSlots,
      imageUrl: imageUrl,
      bio: bio,
      totalConsultations: totalConsultations,
    );
  }

  /// إنشاء Model من Entity
  factory ConsultantModel.fromEntity(ConsultantEntity entity) {
    return ConsultantModel(
      id: entity.id,
      name: entity.name,
      specialization: entity.specialization,
      rating: entity.rating,
      experienceYears: entity.experienceYears,
      pricePerHour: entity.pricePerHour,
      availableSlots: entity.availableSlots,
      imageUrl: entity.imageUrl,
      bio: entity.bio,
      totalConsultations: entity.totalConsultations,
    );
  }
}
