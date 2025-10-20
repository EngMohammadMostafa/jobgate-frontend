import 'package:equatable/equatable.dart';
import '../../domain/entities/consultation_booking_entity.dart';

/// حالات الحجز
abstract class BookingState extends Equatable {
  const BookingState();

  @override
  List<Object?> get props => [];
}

/// الحالة الأولية
class BookingInitial extends BookingState {
  const BookingInitial();
}

/// حالة الحجز (Loading)
class BookingInProgress extends BookingState {
  const BookingInProgress();
}

/// حالة نجاح الحجز
class BookingSuccess extends BookingState {
  final ConsultationBookingEntity booking;

  const BookingSuccess(this.booking);

  @override
  List<Object?> get props => [booking];
}

/// حالة الخطأ
class BookingError extends BookingState {
  final String message;

  const BookingError(this.message);

  @override
  List<Object?> get props => [message];
}
