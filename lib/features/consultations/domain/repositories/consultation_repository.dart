import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/consultant_entity.dart';
import '../entities/consultation_booking_entity.dart';

/// واجهة مستودع الاستشارات - Domain Layer
abstract class ConsultationRepository {
  /// الحصول على قائمة الاستشاريين
  Future<Either<Failure, List<ConsultantEntity>>> getConsultants();

  /// الحصول على تفاصيل استشاري محدد
  Future<Either<Failure, ConsultantEntity>> getConsultantDetails(String id);

  /// حجز استشارة
  Future<Either<Failure, ConsultationBookingEntity>> bookConsultation({
    required String consultantId,
    required String slot,
    String? notes,
  });

  /// الحصول على حجوزات المستخدم
  Future<Either<Failure, List<ConsultationBookingEntity>>> getMyBookings();

  /// إلغاء حجز
  Future<Either<Failure, void>> cancelBooking(String bookingId);
}
