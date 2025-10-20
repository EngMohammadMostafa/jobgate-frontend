import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/job_entity.dart';

part 'job_model.freezed.dart';
part 'job_model.g.dart';

/// نموذج الوظيفة (Job Model)
/// يستخدم لتحويل البيانات من/إلى JSON
@freezed
class JobModel with _$JobModel {
  const JobModel._();

  const factory JobModel({
    required String id,
    required String title,
    required String description,
    required List<String> requirements,
    required String location,
    String? salary,
    @JsonKey(name: 'company_name') required String companyName,
    @JsonKey(name: 'company_logo') String? companyLogo,
    @JsonKey(name: 'posted_at') required DateTime postedAt,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'employment_type') String? employmentType,
    @JsonKey(name: 'experience_level') String? experienceLevel,
    List<String>? skills,
    @JsonKey(name: 'applicants_count') int? applicantsCount,
  }) = _JobModel;

  factory JobModel.fromJson(Map<String, dynamic> json) =>
      _$JobModelFromJson(json);

  /// تحويل النموذج إلى كيان
  JobEntity toEntity() {
    return JobEntity(
      id: id,
      title: title,
      description: description,
      requirements: requirements,
      location: location,
      salary: salary,
      companyName: companyName,
      companyLogo: companyLogo,
      postedAt: postedAt,
      isActive: isActive,
      employmentType: employmentType,
      experienceLevel: experienceLevel,
      skills: skills,
      applicantsCount: applicantsCount,
    );
  }

  /// إنشاء نموذج من كيان
  factory JobModel.fromEntity(JobEntity entity) {
    return JobModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      requirements: entity.requirements,
      location: entity.location,
      salary: entity.salary,
      companyName: entity.companyName,
      companyLogo: entity.companyLogo,
      postedAt: entity.postedAt,
      isActive: entity.isActive,
      employmentType: entity.employmentType,
      experienceLevel: entity.experienceLevel,
      skills: entity.skills,
      applicantsCount: entity.applicantsCount,
    );
  }
}
