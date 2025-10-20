import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_consultant_details_usecase.dart';
import 'consultant_details_event.dart';
import 'consultant_details_state.dart';

/// BLoC لإدارة حالة تفاصيل الاستشاري
class ConsultantDetailsBloc
    extends Bloc<ConsultantDetailsEvent, ConsultantDetailsState> {
  final GetConsultantDetailsUseCase getConsultantDetailsUseCase;

  ConsultantDetailsBloc({required this.getConsultantDetailsUseCase})
      : super(const ConsultantDetailsInitial()) {
    on<LoadConsultantDetailsRequested>(_onLoadConsultantDetailsRequested);
  }

  /// معالج حدث: تحميل تفاصيل الاستشاري
  Future<void> _onLoadConsultantDetailsRequested(
    LoadConsultantDetailsRequested event,
    Emitter<ConsultantDetailsState> emit,
  ) async {
    emit(const ConsultantDetailsLoading());

    final result = await getConsultantDetailsUseCase(event.consultantId);

    result.fold(
      (failure) => emit(ConsultantDetailsError(failure.message)),
      (consultant) => emit(ConsultantDetailsLoaded(consultant)),
    );
  }
}
