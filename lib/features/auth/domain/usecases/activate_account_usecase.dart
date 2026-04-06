import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/auth/domain/repositories/auth_repository.dart';

class ActivateAccountParams {
  final String key;
  final String username;
  final String password;

  ActivateAccountParams({
    required this.key,
    required this.username,
    required this.password,
  });
}

class ActivateAccountUseCase implements BaseUsecase<String, ActivateAccountParams> {
  final AuthRepository repository;

  ActivateAccountUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(ActivateAccountParams params) {
    return repository.activateAccount(
      key: params.key,
      username: params.username,
      password: params.password,
    );
  }
}
