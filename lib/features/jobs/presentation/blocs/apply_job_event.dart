part of 'apply_job_bloc.dart';

/// أحداث التقديم على الوظيفة (Apply Job Events)
abstract class ApplyJobEvent extends Equatable {
  const ApplyJobEvent();

  @override
  List<Object?> get props => [];
}

/// حدث تقديم الطلب
class SubmitApplicationRequested extends ApplyJobEvent {
  final String jobId;
  final String cvUrl;
  final String? coverLetter;

  const SubmitApplicationRequested({
    required this.jobId,
    required this.cvUrl,
    this.coverLetter,
  });

  @override
  List<Object?> get props => [jobId, cvUrl, coverLetter];
}

/// حدث إعادة تعيين الحالة
class ResetApplyJobState extends ApplyJobEvent {
  const ResetApplyJobState();
}
