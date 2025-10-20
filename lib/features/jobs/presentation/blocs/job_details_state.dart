part of 'job_details_bloc.dart';

/// حالات تفاصيل الوظيفة (Job Details States)
abstract class JobDetailsState extends Equatable {
  const JobDetailsState();

  @override
  List<Object?> get props => [];
}

/// الحالة الأولية
class JobDetailsInitial extends JobDetailsState {}

/// حالة التحميل
class JobDetailsLoading extends JobDetailsState {}

/// حالة التحميل الناجح
class JobDetailsLoaded extends JobDetailsState {
  final JobEntity job;

  const JobDetailsLoaded(this.job);

  @override
  List<Object?> get props => [job];
}

/// حالة الخطأ
class JobDetailsError extends JobDetailsState {
  final String message;

  const JobDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}
