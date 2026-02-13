import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/teacher_repository_impl.dart';
import '../../../../core/errors/failures.dart';
import '../entities/teacher_entity.dart';
import '../repositories/teacher_repository.dart';

part 'get_teachers_usecase.g.dart';

@riverpod
GetTeachersUseCase getTeachersUseCase(GetTeachersUseCaseRef ref) {
  final repository = ref.watch(teacherRepositoryProvider);
  return GetTeachersUseCase(repository);
}

class GetTeachersUseCase {
  final TeacherRepository _repository;

  GetTeachersUseCase(this._repository);

  Future<Either<Failure, List<TeacherEntity>>> call() {
    return _repository.getTeachers();
  }
}
