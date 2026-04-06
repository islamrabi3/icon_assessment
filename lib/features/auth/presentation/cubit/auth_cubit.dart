import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:icon_assessment/core/global.dart';
import 'package:icon_assessment/core/network/cache_helper.dart';
import 'package:icon_assessment/features/auth/domain/usecases/login_params.dart';
import 'package:icon_assessment/features/auth/domain/usecases/login_usecase.dart';
import 'package:icon_assessment/features/auth/domain/usecases/get_account_usecase.dart';
import 'package:icon_assessment/features/auth/domain/usecases/verify_activation_key_usecase.dart';
import 'package:icon_assessment/features/auth/domain/usecases/activate_account_usecase.dart';
import 'package:icon_assessment/features/auth/domain/usecases/logout_usecase.dart';
import 'package:icon_assessment/features/auth/domain/entities/user_account_entity.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final GetAccountUseCase getAccountUseCase;
  final VerifyActivationKeyUseCase verifyActivationKeyUseCase;
  final ActivateAccountUseCase activateAccountUseCase;
  final LogoutUseCase logoutUseCase;

  AuthCubit(
    this.loginUseCase,
    this.getAccountUseCase,
    this.verifyActivationKeyUseCase,
    this.activateAccountUseCase,
    this.logoutUseCase,
  ) : super(AuthInitial());

  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  // Activation controllers
  TextEditingController activateUsernameController = TextEditingController();
  TextEditingController activatePasswordController = TextEditingController();
  TextEditingController activateConfirmPasswordController =
      TextEditingController();

  bool isPasswordHidden = true;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GlobalKey<FormState> activateFormKey = GlobalKey<FormState>();

  UserAccountEntity? currentUser;

  void togglePasswordVisibility() {
    isPasswordHidden = !isPasswordHidden;
    emit(AuthPasswordVisibilityChanged());
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) {
      return;
    }
    emit(LoginLoading());
    final params = LoginParams(
      username: usernameController.text,
      password: passwordController.text,
      rememberMe: true,
    );
    final result = await loginUseCase(params);

    result.fold(
      ifLeft: (failure) => emit(LoginError(failure.message)),
      ifRight: (responseToken) async {
        token = responseToken;
        debugPrint('Token: $token');
        await CacheHelper.saveData(key: 'token', value: responseToken);
        await getAccount();
        emit(LoginSuccess(responseToken));
      },
    );
  }

  Future<void> getAccount() async {
    emit(GetAccountLoading());
    final result = await getAccountUseCase(NoParams());
    result.fold(
      ifLeft: (failure) => emit(GetAccountError(failure.message)),
      ifRight: (user) {
        currentUser = user;
        emit(GetAccountSuccess(user));
      },
    );
  }

  Future<void> verifyActivationKey(String key) async {
    emit(VerifyKeyLoading());
    final result = await verifyActivationKeyUseCase(key);
    result.fold(
      ifLeft: (failure) => emit(VerifyKeyError(failure.message)),
      ifRight: (isValid) {
        if (isValid) {
          debugPrint('Key is valid $isValid');
          debugPrint('Key is valid $key');
          emit(VerifyKeySuccess(key));
        } else {
          emit(const VerifyKeyError('Invalid key'));
        }
      },
    );
  }

  Future<void> activateAccount({required String key}) async {
    if (!activateFormKey.currentState!.validate()) {
      return;
    }
    emit(ActivateAccountLoading());
    final result = await activateAccountUseCase(
      ActivateAccountParams(
        key: key,
        username: activateUsernameController.text.trim(),
        password: activatePasswordController.text,
      ),
    );
    result.fold(
      ifLeft: (failure) => emit(ActivateAccountError(failure.message)),
      ifRight: (responseToken) async {
        token = responseToken;
        await CacheHelper.saveData(key: 'token', value: responseToken);
        await getAccount();
        emit(ActivateAccountSuccess());
      },
    );
  }

  Future<void> logout() async {
    emit(LogoutLoading());
    await logoutUseCase(NoParams());
    // Regardless of the server response, we clear local session for a smooth UX
    token = '';
    currentUser = null;
    await CacheHelper.removeData(key: 'token');
    emit(LogoutSuccess());
  }
}
