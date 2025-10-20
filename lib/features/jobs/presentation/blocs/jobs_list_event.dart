part of 'jobs_list_bloc.dart';

/// أحداث قائمة الوظائف (Jobs List Events)
abstract class JobsListEvent extends Equatable {
  const JobsListEvent();

  @override
  List<Object?> get props => [];
}

/// حدث تحميل الوظائف
class LoadJobsRequested extends JobsListEvent {
  final int page;
  final int limit;

  const LoadJobsRequested({
    this.page = 1,
    this.limit = 20,
  });

  @override
  List<Object?> get props => [page, limit];
}

/// حدث تحديث الوظائف
class RefreshJobsRequested extends JobsListEvent {
  const RefreshJobsRequested();
}

/// حدث فلترة الوظائف
class FilterJobsRequested extends JobsListEvent {
  final String? location;
  final String? employmentType;

  const FilterJobsRequested({
    this.location,
    this.employmentType,
  });

  @override
  List<Object?> get props => [location, employmentType];
}

/// حدث البحث في الوظائف
class SearchJobsRequested extends JobsListEvent {
  final String query;

  const SearchJobsRequested(this.query);

  @override
  List<Object?> get props => [query];
}
