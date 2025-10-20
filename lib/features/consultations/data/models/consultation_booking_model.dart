import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/consultation_booking_entity.dart';

part 'consultation_booking_model.freezed.dart';
part 'consultation_booking_model.g.dart';

/// نموذج حجز الاستشارة - Data Layer
@freezed
class ConsultationBookingModel with _$ConsultationBookingModel {
  const ConsultationBookingModel._();

  const factory ConsultationBookingModel({
    required String id,
    required String consultantId,
    required String consultantName,
    required String userId,
    required String dateTime,
    required String status,
    required double price,
    String? notes,
  }) = _ConsultationBookingModel;

  /// تحويل من JSON
  factory ConsultationBookingModel.fromJson(Map<String, dynamic> json) =>
      _$ConsultationBookingModelFromJson(json);

  /// تحويل إلى Entity
  ConsultationBookingEntity toEntity() {
    return ConsultationBookingEntity(
      id: id,
      consultantId: consultantId,
      consultantName: consultantName,
      userId: userId,
      dateTime: dateTime,
      status: status,
      price: price,
      notes: notes,
    );
  }

  /// إنشاء Model من Entity
  factory ConsultationBookingModel.fromEntity(ConsultationBookingEntity entity) {
    return ConsultationBookingModel(
      id: entity.id,
      consultantId: entity.consultantId,
      consultantName: entity.consultantName,
      userId: entity.userId,
      dateTime: entity.dateTime,
      status: entity.status,
      price: entity.price,
      notes: entity.notes,
    );
  }
}
