import 'package:equatable/equatable.dart';

/// كيان الوظيفة (Job Entity)
/// يمثل بيانات الوظيفة في طبقة Domain
class JobEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final List<String> requirements;
  final String location;
  final String? salary;
  final String companyName;
  final String? companyLogo;
  final DateTime postedAt;
  final bool isActive;
  final String? employmentType; // full-time, part-time, contract, etc.
  final String? experienceLevel; // entry, mid, senior
  final List<String>? skills;
  final int? applicantsCount;

  const JobEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.requirements,
    required this.location,
    this.salary,
    required this.companyName,
    this.companyLogo,
    required this.postedAt,
    required this.isActive,
    this.employmentType,
    this.experienceLevel,
    this.skills,
    this.applicantsCount,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        requirements,
        location,
        salary,
        companyName,
        companyLogo,
        postedAt,
        isActive,
        employmentType,
        experienceLevel,
        skills,
        applicantsCount,
      ];
}
