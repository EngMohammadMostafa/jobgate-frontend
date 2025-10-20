import 'package:equatable/equatable.dart';

/// أحداث قائمة الاستشاريين
abstract class ConsultantsListEvent extends Equatable {
  const ConsultantsListEvent();

  @override
  List<Object?> get props => [];
}

/// حدث: تحميل قائمة الاستشاريين
class LoadConsultantsRequested extends ConsultantsListEvent {
  const LoadConsultantsRequested();
}

/// حدث: تحديث قائمة الاستشاريين (Pull to Refresh)
class RefreshConsultantsRequested extends ConsultantsListEvent {
  const RefreshConsultantsRequested();
}
