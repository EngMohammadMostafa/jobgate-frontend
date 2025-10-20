import 'package:equatable/equatable.dart';
import '../../domain/entities/consultation_booking_entity.dart';

/// حالات حجوزاتي
abstract class MyBookingsState extends Equatable {
  const MyBookingsState();

  @override
  List<Object?> get props => [];
}

/// الحالة الأولية
class MyBookingsInitial extends MyBookingsState {
  const MyBookingsInitial();
}

/// حالة التحميل
class MyBookingsLoading extends MyBookingsState {
  const MyBookingsLoading();
}

/// حالة النجاح - تم تحميل الحجوزات
class MyBookingsLoaded extends MyBookingsState {
  final List<ConsultationBookingEntity> bookings;

  const MyBookingsLoaded(this.bookings);

  @override
  List<Object?> get props => [bookings];
}

/// حالة الخطأ
class MyBookingsError extends MyBookingsState {
  final String message;

  const MyBookingsError(this.message);

  @override
  List<Object?> get props => [message];
}
