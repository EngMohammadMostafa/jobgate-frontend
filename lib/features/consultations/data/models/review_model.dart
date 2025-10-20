import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/review_entity.dart';

part 'review_model.freezed.dart';
part 'review_model.g.dart';

/// نموذج التقييم - Data Layer
@freezed
class ReviewModel with _$ReviewModel {
  const ReviewModel._();

  const factory ReviewModel({
    required String id,
    required String consultantId,
    required String userId,
    required String userName,
    required int rating,
    required String comment,
    required String date,
  }) = _ReviewModel;

  /// تحويل من JSON
  factory ReviewModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewModelFromJson(json);

  /// تحويل إلى Entity
  ReviewEntity toEntity() {
    return ReviewEntity(
      id: id,
      consultantId: consultantId,
      userId: userId,
      userName: userName,
      rating: rating,
      comment: comment,
      date: date,
    );
  }

  /// إنشاء Model من Entity
  factory ReviewModel.fromEntity(ReviewEntity entity) {
    return ReviewModel(
      id: entity.id,
      consultantId: entity.consultantId,
      userId: entity.userId,
      userName: entity.userName,
      rating: entity.rating,
      comment: entity.comment,
      date: entity.date,
    );
  }
}
