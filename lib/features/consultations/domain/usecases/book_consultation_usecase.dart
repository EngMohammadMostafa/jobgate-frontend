import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/consultation_booking_entity.dart';
import '../repositories/consultation_repository.dart';

/// حالة استخدام: حجز استشارة
class BookConsultationUseCase {
  final ConsultationRepository repository;

  BookConsultationUseCase(this.repository);

  /// تنفيذ حالة الاستخدام
  /// 
  /// [consultantId] معرف الاستشاري
  /// [slot] الموعد المختار
  /// [notes] ملاحظات اختيارية
  Future<Either<Failure, ConsultationBookingEntity>> call({
    required String consultantId,
    required String slot,
    String? notes,
  }) async {
    return await repository.bookConsultation(
      consultantId: consultantId,
      slot: slot,
      notes: notes,
    );
  }
}
