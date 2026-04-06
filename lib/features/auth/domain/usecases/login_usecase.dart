import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/auth/domain/repositories/auth_repository.dart';
import 'package:icon_assessment/features/auth/domain/usecases/login_params.dart';

class LoginUseCase extends BaseUsecase<String, LoginParams> {
  final AuthRepository authRepository;
  LoginUseCase(this.authRepository);

  @override
  Future<Either<Failure, String>> call(LoginParams params) async {
    return await authRepository.login(params);
  }
}
