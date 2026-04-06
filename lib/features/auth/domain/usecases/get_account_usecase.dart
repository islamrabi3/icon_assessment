import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/auth/domain/entities/user_account_entity.dart';
import 'package:icon_assessment/features/auth/domain/repositories/auth_repository.dart';

class GetAccountUseCase implements BaseUsecase<UserAccountEntity, NoParams> {
  final AuthRepository repository;

  GetAccountUseCase(this.repository);

  @override
  Future<Either<Failure, UserAccountEntity>> call(NoParams params) {
    return repository.getAccount();
  }
}
