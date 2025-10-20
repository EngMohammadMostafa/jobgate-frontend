import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/consultant_entity.dart';
import '../../domain/entities/consultation_booking_entity.dart';
import '../../domain/repositories/consultation_repository.dart';
import '../datasources/consultation_remote_datasource.dart';

/// تنفيذ مستودع الاستشارات - Data Layer
class ConsultationRepositoryImpl implements ConsultationRepository {
  final ConsultationRemoteDataSource remoteDataSource;

  ConsultationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ConsultantEntity>>> getConsultants() async {
    try {
      final consultants = await remoteDataSource.getConsultants();
      final entities = consultants.map((model) => model.toEntity()).toList();
      return Right(entities);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on ConnectionException catch (e) {
      return Left(ConnectionFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('حدث خطأ غير متوقع: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, ConsultantEntity>> getConsultantDetails(
      String id) async {
    try {
      final consultant = await remoteDataSource.getConsultantDetails(id);
      return Right(consultant.toEntity());
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on ConnectionException catch (e) {
      return Left(ConnectionFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('حدث خطأ غير متوقع: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, ConsultationBookingEntity>> bookConsultation({
    required String consultantId,
    required String slot,
    String? notes,
  }) async {
    try {
      final booking = await remoteDataSource.bookConsultation(
        consultantId: consultantId,
        slot: slot,
        notes: notes,
      );
      return Right(booking.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on ConnectionException catch (e) {
      return Left(ConnectionFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('حدث خطأ غير متوقع: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<ConsultationBookingEntity>>>
      getMyBookings() async {
    try {
      final bookings = await remoteDataSource.getMyBookings();
      final entities = bookings.map((model) => model.toEntity()).toList();
      return Right(entities);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on ConnectionException catch (e) {
      return Left(ConnectionFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('حدث خطأ غير متوقع: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> cancelBooking(String bookingId) async {
    try {
      await remoteDataSource.cancelBooking(bookingId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on ConnectionException catch (e) {
      return Left(ConnectionFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('حدث خطأ غير متوقع: ${e.toString()}'));
    }
  }
}
