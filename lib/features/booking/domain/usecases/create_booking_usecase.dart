import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/booking_repository_impl.dart';
import '../../../../core/errors/failures.dart';
import '../entities/booking_entity.dart';
import '../repositories/booking_repository.dart';

part 'create_booking_usecase.g.dart';

@riverpod
CreateBookingUseCase createBookingUseCase(CreateBookingUseCaseRef ref) {
  final repository = ref.watch(bookingRepositoryProvider);
  return CreateBookingUseCase(repository);
}

class CreateBookingUseCase {
  final BookingRepository _repository;

  CreateBookingUseCase(this._repository);

  Future<Either<Failure, BookingEntity>> call({
    required String teacherId,
    required DateTime date,
  }) {
    return _repository.createBooking(teacherId: teacherId, date: date);
  }
}
