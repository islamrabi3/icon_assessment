import 'package:dart_either/dart_either.dart';
import 'package:dio/dio.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/features/auth/domain/repositories/auth_repository.dart';
import 'package:icon_assessment/features/auth/data/data_sources/auth_data_source.dart';
import 'package:icon_assessment/features/auth/domain/usecases/login_params.dart';
import 'package:icon_assessment/features/auth/domain/entities/user_account_entity.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;
  AuthRepositoryImpl(this.authRemoteDataSource);

  @override
  Future<Either<Failure, String>> login(LoginParams params) async {
    try {
      final result = await authRemoteDataSource.login(params);
      return Right(result);
    } on DioException catch (e) {
      return Left(
        ServerFailure(
          e.response?.statusCode == 401
              ? AppStrings.invalidCredentials
              : AppStrings.somethingWentWrong,
        ),
      );
    }
  }

  @override
  Future<Either<Failure, UserAccountEntity>> getAccount() async {
    try {
      final result = await authRemoteDataSource.getAccount();
      return Right(result);
    } on DioException catch (e) {
      return Left(
        ServerFailure(e.message ?? AppStrings.failedToGetAccountInfo),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> verifyActivationKey(String key) async {
    try {
      final result = await authRemoteDataSource.verifyActivationKey(key);
      return Right(result);
    } on DioException catch (e) {
      return Left(
        ServerFailure(
          e.response?.data?['message'] ?? AppStrings.invalidActivationKey,
        ),
      );
    }
  }

  @override
  Future<Either<Failure, String>> activateAccount({
    required String key,
    required String username,
    required String password,
  }) async {
    try {
      final token = await authRemoteDataSource.activateAccount(
        key: key,
        username: username,
        password: password,
      );
      return Right(token);
    } on DioException catch (e) {
      final msg =
          e.response?.data?['message'] ??
          e.message ??
          AppStrings.failedToActivateAccount;
      return Left(ServerFailure(msg));
    } catch (e) {
      return Left(ServerFailure(e.toString().replaceFirst('Exception: ', '')));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await authRemoteDataSource.logout();
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? AppStrings.somethingWentWrong));
    }
  }
}
