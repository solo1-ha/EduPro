import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/teacher_entity.dart';
import '../../domain/usecases/get_teacher_by_id_usecase.dart';

/// Provides a single teacher by id as AsyncValue for the detail screen.
final teacherDetailProvider =
    FutureProvider.autoDispose.family<TeacherEntity, String>((ref, id) async {
  final useCase = ref.watch(getTeacherByIdUseCaseProvider);
  final result = await useCase.call(id);
  return result.fold((l) => throw l.message, (r) => r);
});
