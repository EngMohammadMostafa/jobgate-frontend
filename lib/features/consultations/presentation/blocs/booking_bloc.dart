import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/book_consultation_usecase.dart';
import 'booking_event.dart';
import 'booking_state.dart';

/// BLoC لإدارة حالة الحجز
class BookingBloc extends Bloc<BookingEvent, BookingState> {
  final BookConsultationUseCase bookConsultationUseCase;

  BookingBloc({required this.bookConsultationUseCase})
      : super(const BookingInitial()) {
    on<BookConsultationRequested>(_onBookConsultationRequested);
    on<ResetBookingState>(_onResetBookingState);
  }

  /// معالج حدث: حجز استشارة
  Future<void> _onBookConsultationRequested(
    BookConsultationRequested event,
    Emitter<BookingState> emit,
  ) async {
    emit(const BookingInProgress());

    final result = await bookConsultationUseCase(
      consultantId: event.consultantId,
      slot: event.slot,
      notes: event.notes,
    );

    result.fold(
      (failure) => emit(BookingError(failure.message)),
      (booking) => emit(BookingSuccess(booking)),
    );
  }

  /// معالج حدث: إعادة تعيين الحالة
  void _onResetBookingState(
    ResetBookingState event,
    Emitter<BookingState> emit,
  ) {
    emit(const BookingInitial());
  }
}
