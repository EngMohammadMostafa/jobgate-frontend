import 'package:equatable/equatable.dart';
import '../../domain/entities/consultant_entity.dart';

/// حالات قائمة الاستشاريين
abstract class ConsultantsListState extends Equatable {
  const ConsultantsListState();

  @override
  List<Object?> get props => [];
}

/// الحالة الأولية
class ConsultantsListInitial extends ConsultantsListState {
  const ConsultantsListInitial();
}

/// حالة التحميل
class ConsultantsListLoading extends ConsultantsListState {
  const ConsultantsListLoading();
}

/// حالة النجاح - تم تحميل الاستشاريين
class ConsultantsListLoaded extends ConsultantsListState {
  final List<ConsultantEntity> consultants;

  const ConsultantsListLoaded(this.consultants);

  @override
  List<Object?> get props => [consultants];
}

/// حالة الخطأ
class ConsultantsListError extends ConsultantsListState {
  final String message;

  const ConsultantsListError(this.message);

  @override
  List<Object?> get props => [message];
}
