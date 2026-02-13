import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/booking_repository_impl.dart';
import '../../../../core/errors/failures.dart';
import '../entities/booking_entity.dart';
import '../repositories/booking_repository.dart';

part 'get_user_bookings_usecase.g.dart';

@riverpod
GetUserBookingsUseCase getUserBookingsUseCase(GetUserBookingsUseCaseRef ref) {
  final repository = ref.watch(bookingRepositoryProvider);
  return GetUserBookingsUseCase(repository);
}

class GetUserBookingsUseCase {
  final BookingRepository _repository;

  GetUserBookingsUseCase(this._repository);

  Future<Either<Failure, List<BookingEntity>>> call() {
    return _repository.getUserBookings();
  }
}
