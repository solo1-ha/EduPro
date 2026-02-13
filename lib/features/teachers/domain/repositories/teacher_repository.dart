import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../entities/teacher_entity.dart';

abstract class TeacherRepository {
  Future<Either<Failure, List<TeacherEntity>>> getTeachers();
  Future<Either<Failure, TeacherEntity>> getTeacherById(String id);
}
