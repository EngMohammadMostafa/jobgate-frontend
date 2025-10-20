import 'package:equatable/equatable.dart';

/// كيان التقييم - Domain Layer
class ReviewEntity extends Equatable {
  final String id;
  final String consultantId;
  final String userId;
  final String userName;
  final int rating;
  final String comment;
  final String date;

  const ReviewEntity({
    required this.id,
    required this.consultantId,
    required this.userId,
    required this.userName,
    required this.rating,
    required this.comment,
    required this.date,
  });

  @override
  List<Object?> get props => [
        id,
        consultantId,
        userId,
        userName,
        rating,
        comment,
        date,
      ];
}
