import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/booking_entity.dart';
import '../../domain/usecases/create_booking_usecase.dart';
import '../../domain/usecases/get_user_bookings_usecase.dart';

part 'booking_controller.g.dart';

@riverpod
class BookingController extends _$BookingController {
  @override
  FutureOr<List<BookingEntity>> build() async {
    return _fetchBookings();
  }

  Future<List<BookingEntity>> _fetchBookings() async {
    final result = await ref.watch(getUserBookingsUseCaseProvider).call();
    return result.fold((failure) => throw failure, (bookings) => bookings);
  }

  Future<void> bookLesson({
    required String teacherId,
    required DateTime date,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(createBookingUseCaseProvider)
        .call(teacherId: teacherId, date: date);

    result.fold((failure) => state = AsyncError(failure, StackTrace.current), (
      booking,
    ) async {
      final currentBookings = state.value ?? [];
      state = AsyncData([booking, ...currentBookings]);
    });
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchBookings());
  }
}
