import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/consultation_booking_entity.dart';
import '../repositories/consultation_repository.dart';

/// حالة استخدام: الحصول على حجوزات المستخدم
class GetMyBookingsUseCase {
  final ConsultationRepository repository;

  GetMyBookingsUseCase(this.repository);

  /// تنفيذ حالة الاستخدام
  Future<Either<Failure, List<ConsultationBookingEntity>>> call() async {
    return await repository.getMyBookings();
  }
}
