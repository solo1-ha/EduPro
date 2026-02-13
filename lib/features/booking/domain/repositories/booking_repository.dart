import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../entities/booking_entity.dart';

abstract class BookingRepository {
  Future<Either<Failure, BookingEntity>> createBooking({
    required String teacherId,
    required DateTime date,
  });
  Future<Either<Failure, List<BookingEntity>>> getUserBookings();
  Future<Either<Failure, void>> cancelBooking(String bookingId);
}
