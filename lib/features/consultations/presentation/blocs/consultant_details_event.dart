import 'package:equatable/equatable.dart';

/// أحداث تفاصيل الاستشاري
abstract class ConsultantDetailsEvent extends Equatable {
  const ConsultantDetailsEvent();

  @override
  List<Object?> get props => [];
}

/// حدث: تحميل تفاصيل الاستشاري
class LoadConsultantDetailsRequested extends ConsultantDetailsEvent {
  final String consultantId;

  const LoadConsultantDetailsRequested(this.consultantId);

  @override
  List<Object?> get props => [consultantId];
}
