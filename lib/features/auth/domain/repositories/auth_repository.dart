import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/features/auth/domain/usecases/login_params.dart';
import 'package:icon_assessment/features/auth/domain/entities/user_account_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, String>> login(LoginParams params);
  Future<Either<Failure, UserAccountEntity>> getAccount();
  Future<Either<Failure, bool>> verifyActivationKey(String key);
  Future<Either<Failure, String>> activateAccount({
    required String key,
    required String username,
    required String password,
  });
  Future<Either<Failure, void>> logout();
}
