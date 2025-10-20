import 'package:equatable/equatable.dart';

/// كيان الاستشاري - Domain Layer
class ConsultantEntity extends Equatable {
  final String id;
  final String name;
  final String specialization;
  final double rating;
  final int experienceYears;
  final double pricePerHour;
  final List<String> availableSlots;
  final String imageUrl;
  final String bio;
  final int totalConsultations;

  const ConsultantEntity({
    required this.id,
    required this.name,
    required this.specialization,
    required this.rating,
    required this.experienceYears,
    required this.pricePerHour,
    required this.availableSlots,
    required this.imageUrl,
    this.bio = '',
    this.totalConsultations = 0,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        specialization,
        rating,
        experienceYears,
        pricePerHour,
        availableSlots,
        imageUrl,
        bio,
        totalConsultations,
      ];
}
