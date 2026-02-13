import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/teacher_repository_impl.dart';
import '../../../../core/errors/failures.dart';
import '../entities/teacher_entity.dart';
import '../repositories/teacher_repository.dart';

part 'get_teacher_by_id_usecase.g.dart';

@riverpod
GetTeacherByIdUseCase getTeacherByIdUseCase(GetTeacherByIdUseCaseRef ref) {
  final repository = ref.watch(teacherRepositoryProvider);
  return GetTeacherByIdUseCase(repository);
}

class GetTeacherByIdUseCase {
  final TeacherRepository _repository;

  GetTeacherByIdUseCase(this._repository);

  Future<Either<Failure, TeacherEntity>> call(String id) {
    return _repository.getTeacherById(id);
  }
}
