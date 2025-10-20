part of 'jobs_list_bloc.dart';

/// حالات قائمة الوظائف (Jobs List States)
abstract class JobsListState extends Equatable {
  const JobsListState();

  @override
  List<Object?> get props => [];
}

/// الحالة الأولية
class JobsListInitial extends JobsListState {}

/// حالة التحميل
class JobsListLoading extends JobsListState {}

/// حالة التحميل الناجح
class JobsListLoaded extends JobsListState {
  final List<JobEntity> jobs;

  const JobsListLoaded(this.jobs);

  @override
  List<Object?> get props => [jobs];
}

/// حالة الخطأ
class JobsListError extends JobsListState {
  final String message;

  const JobsListError(this.message);

  @override
  List<Object?> get props => [message];
}
