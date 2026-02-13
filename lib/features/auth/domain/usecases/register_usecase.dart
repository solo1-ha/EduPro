import 'package:fpdart/fpdart.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'register_usecase.g.dart';

@riverpod
RegisterUseCase registerUseCase(RegisterUseCaseRef ref) {
  final repository = ref.watch(authRepositoryProvider);
  return RegisterUseCase(repository);
}

class RegisterUseCase {
  final AuthRepository _repository;

  RegisterUseCase(this._repository);

  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String password,
    required String role,
    String? fullName,
  }) {
    return _repository.registerWithEmailPassword(
      email: email,
      password: password,
      role: role,
      fullName: fullName,
    );
  }
}
