import 'package:equatable/equatable.dart';
import '../../domain/entities/consultant_entity.dart';

/// حالات تفاصيل الاستشاري
abstract class ConsultantDetailsState extends Equatable {
  const ConsultantDetailsState();

  @override
  List<Object?> get props => [];
}

/// الحالة الأولية
class ConsultantDetailsInitial extends ConsultantDetailsState {
  const ConsultantDetailsInitial();
}

/// حالة التحميل
class ConsultantDetailsLoading extends ConsultantDetailsState {
  const ConsultantDetailsLoading();
}

/// حالة النجاح - تم تحميل التفاصيل
class ConsultantDetailsLoaded extends ConsultantDetailsState {
  final ConsultantEntity consultant;

  const ConsultantDetailsLoaded(this.consultant);

  @override
  List<Object?> get props => [consultant];
}

/// حالة الخطأ
class ConsultantDetailsError extends ConsultantDetailsState {
  final String message;

  const ConsultantDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}
