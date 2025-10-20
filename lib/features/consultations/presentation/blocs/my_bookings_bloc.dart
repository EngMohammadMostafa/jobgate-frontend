import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_my_bookings_usecase.dart';
import 'my_bookings_event.dart';
import 'my_bookings_state.dart';

/// BLoC لإدارة حالة حجوزاتي
class MyBookingsBloc extends Bloc<MyBookingsEvent, MyBookingsState> {
  final GetMyBookingsUseCase getMyBookingsUseCase;

  MyBookingsBloc({required this.getMyBookingsUseCase})
      : super(const MyBookingsInitial()) {
    on<LoadMyBookingsRequested>(_onLoadMyBookingsRequested);
    on<RefreshMyBookingsRequested>(_onRefreshMyBookingsRequested);
  }

  /// معالج حدث: تحميل الحجوزات
  Future<void> _onLoadMyBookingsRequested(
    LoadMyBookingsRequested event,
    Emitter<MyBookingsState> emit,
  ) async {
    emit(const MyBookingsLoading());

    final result = await getMyBookingsUseCase();

    result.fold(
      (failure) => emit(MyBookingsError(failure.message)),
      (bookings) => emit(MyBookingsLoaded(bookings)),
    );
  }

  /// معالج حدث: تحديث الحجوزات
  Future<void> _onRefreshMyBookingsRequested(
    RefreshMyBookingsRequested event,
    Emitter<MyBookingsState> emit,
  ) async {
    final result = await getMyBookingsUseCase();

    result.fold(
      (failure) => emit(MyBookingsError(failure.message)),
      (bookings) => emit(MyBookingsLoaded(bookings)),
    );
  }
}
