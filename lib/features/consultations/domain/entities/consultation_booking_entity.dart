import 'package:equatable/equatable.dart';

/// كيان حجز الاستشارة - Domain Layer
class ConsultationBookingEntity extends Equatable {
  final String id;
  final String consultantId;
  final String consultantName;
  final String userId;
  final String dateTime;
  final String status; // pending, confirmed, cancelled, completed
  final double price;
  final String? notes;

  const ConsultationBookingEntity({
    required this.id,
    required this.consultantId,
    required this.consultantName,
    required this.userId,
    required this.dateTime,
    required this.status,
    required this.price,
    this.notes,
  });

  @override
  List<Object?> get props => [
        id,
        consultantId,
        consultantName,
        userId,
        dateTime,
        status,
        price,
        notes,
      ];
}
