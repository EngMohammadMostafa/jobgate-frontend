import 'package:equatable/equatable.dart';

/// أحداث الحجز
abstract class BookingEvent extends Equatable {
  const BookingEvent();

  @override
  List<Object?> get props => [];
}

/// حدث: حجز استشارة
class BookConsultationRequested extends BookingEvent {
  final String consultantId;
  final String slot;
  final String? notes;

  const BookConsultationRequested({
    required this.consultantId,
    required this.slot,
    this.notes,
  });

  @override
  List<Object?> get props => [consultantId, slot, notes];
}

/// حدث: إعادة تعيين حالة الحجز
class ResetBookingState extends BookingEvent {
  const ResetBookingState();
}
