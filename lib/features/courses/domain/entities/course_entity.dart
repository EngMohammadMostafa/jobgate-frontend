import 'package:equatable/equatable.dart';

/// كيان الكورس - Domain Layer
class CourseEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String level;
  final String duration;
  final double price;
  final String imageUrl;
  final bool isEnrolled;

  const CourseEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.level,
    required this.duration,
    required this.price,
    required this.imageUrl,
    required this.isEnrolled,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        level,
        duration,
        price,
        imageUrl,
        isEnrolled,
      ];
}
