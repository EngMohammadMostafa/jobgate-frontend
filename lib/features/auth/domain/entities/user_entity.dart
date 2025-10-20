import 'package:equatable/equatable.dart';

/// كيان المستخدم (User Entity)
/// يمثل بيانات المستخدم في طبقة Domain
class UserEntity extends Equatable {
  final String id;
  final String email;
  final String name;
  final String? phone;
  final String? avatar;
  final String role; // job_seeker, employer, consultant, admin
  final bool isEmailVerified;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const UserEntity({
    required this.id,
    required this.email,
    required this.name,
    this.phone,
    this.avatar,
    required this.role,
    required this.isEmailVerified,
    required this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        email,
        name,
        phone,
        avatar,
        role,
        isEmailVerified,
        createdAt,
        updatedAt,
      ];
}
