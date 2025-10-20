import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_consultants_usecase.dart';
import 'consultants_list_event.dart';
import 'consultants_list_state.dart';

/// BLoC لإدارة حالة قائمة الاستشاريين
class ConsultantsListBloc
    extends Bloc<ConsultantsListEvent, ConsultantsListState> {
  final GetConsultantsUseCase getConsultantsUseCase;

  ConsultantsListBloc({required this.getConsultantsUseCase})
      : super(const ConsultantsListInitial()) {
    on<LoadConsultantsRequested>(_onLoadConsultantsRequested);
    on<RefreshConsultantsRequested>(_onRefreshConsultantsRequested);
  }

  /// معالج حدث: تحميل الاستشاريين
  Future<void> _onLoadConsultantsRequested(
    LoadConsultantsRequested event,
    Emitter<ConsultantsListState> emit,
  ) async {
    emit(const ConsultantsListLoading());

    final result = await getConsultantsUseCase();

    result.fold(
      (failure) => emit(ConsultantsListError(failure.message)),
      (consultants) => emit(ConsultantsListLoaded(consultants)),
    );
  }

  /// معالج حدث: تحديث الاستشاريين
  Future<void> _onRefreshConsultantsRequested(
    RefreshConsultantsRequested event,
    Emitter<ConsultantsListState> emit,
  ) async {
    // لا نعرض Loading عند التحديث
    final result = await getConsultantsUseCase();

    result.fold(
      (failure) => emit(ConsultantsListError(failure.message)),
      (consultants) => emit(ConsultantsListLoaded(consultants)),
    );
  }
}
