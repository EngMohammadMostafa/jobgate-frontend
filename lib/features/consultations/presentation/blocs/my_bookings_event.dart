import 'package:equatable/equatable.dart';

/// أحداث حجوزاتي
abstract class MyBookingsEvent extends Equatable {
  const MyBookingsEvent();

  @override
  List<Object?> get props => [];
}

/// حدث: تحميل حجوزاتي
class LoadMyBookingsRequested extends MyBookingsEvent {
  const LoadMyBookingsRequested();
}

/// حدث: تحديث الحجوزات
class RefreshMyBookingsRequested extends MyBookingsEvent {
  const RefreshMyBookingsRequested();
}
