part of 'job_details_bloc.dart';

/// أحداث تفاصيل الوظيفة (Job Details Events)
abstract class JobDetailsEvent extends Equatable {
  const JobDetailsEvent();

  @override
  List<Object?> get props => [];
}

/// حدث تحميل تفاصيل الوظيفة
class LoadJobDetailsRequested extends JobDetailsEvent {
  final String jobId;

  const LoadJobDetailsRequested(this.jobId);

  @override
  List<Object?> get props => [jobId];
}
