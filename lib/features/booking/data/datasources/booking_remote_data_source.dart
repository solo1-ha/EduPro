import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/booking_model.dart';

part 'booking_remote_data_source.g.dart';

@riverpod
BookingRemoteDataSource bookingRemoteDataSource(
  BookingRemoteDataSourceRef ref,
) {
  return BookingRemoteDataSource(Supabase.instance.client);
}

class BookingRemoteDataSource {
  final SupabaseClient _client;

  BookingRemoteDataSource(this._client);

  Future<BookingModel> createBooking({
    required String teacherId,
    required DateTime date,
  }) async {
    final response = await _client
        .from('bookings')
        .insert({
          'teacher_id': teacherId,
          'student_id': _client.auth.currentUser!.id,
          'scheduled_at': date.toIso8601String(),
          'status': 'pending',
        })
        .select('*, teachers_profiles(full_name)')
        .single();

    return BookingModel.fromJson(response);
  }

  Future<List<BookingModel>> getUserBookings() async {
    final response = await _client
        .from('bookings')
        .select('*, teachers_profiles(full_name)')
        .eq('student_id', _client.auth.currentUser!.id)
        .order('scheduled_at', ascending: false);

    return (response as List)
        .map((json) => BookingModel.fromJson(json))
        .toList();
  }

  Future<void> cancelBooking(String bookingId) async {
    await _client
        .from('bookings')
        .update({'status': 'cancelled'})
        .eq('id', bookingId);
  }
}
