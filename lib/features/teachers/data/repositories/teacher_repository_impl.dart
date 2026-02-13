import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/teacher_entity.dart';
import '../../domain/repositories/teacher_repository.dart';
import '../datasources/teacher_remote_data_source.dart';

part 'teacher_repository_impl.g.dart';

class TeacherRepositoryImpl implements TeacherRepository {
  final TeacherRemoteDataSource _remoteDataSource;

  TeacherRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<TeacherEntity>>> getTeachers() async {
    try {
      final teachers = await _remoteDataSource.getTeachers();
      return Right(teachers);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, TeacherEntity>> getTeacherById(String id) async {
    try {
      final teacher = await _remoteDataSource.getTeacherById(id);
      return Right(teacher);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}

@riverpod
TeacherRepository teacherRepository(TeacherRepositoryRef ref) {
  final remoteDataSource = ref.watch(teacherRemoteDataSourceProvider);
  return TeacherRepositoryImpl(remoteDataSource);
}
