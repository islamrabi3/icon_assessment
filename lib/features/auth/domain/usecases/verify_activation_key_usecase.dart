import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/auth/domain/repositories/auth_repository.dart';

class VerifyActivationKeyUseCase implements BaseUsecase<bool, String> {
  final AuthRepository repository;

  VerifyActivationKeyUseCase(this.repository);

  @override
  Future<Either<Failure, bool>> call(String key) {
    return repository.verifyActivationKey(key);
  }
}
