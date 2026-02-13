import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/teacher_entity.dart';
import '../../domain/usecases/get_teachers_usecase.dart';

part 'teachers_controller.g.dart';

@riverpod
class TeachersController extends _$TeachersController {
  @override
  FutureOr<List<TeacherEntity>> build() async {
    return _fetchTeachers();
  }

  Future<List<TeacherEntity>> _fetchTeachers() async {
    final result = await ref.watch(getTeachersUseCaseProvider).call();
    return result.fold((failure) => throw failure, (teachers) => teachers);
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchTeachers());
  }
}
