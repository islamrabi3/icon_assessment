part of 'auth_cubit.dart';

sealed class AuthState {
  const AuthState();
}

final class AuthInitial extends AuthState {}

final class LoginLoading extends AuthState {}

final class LoginSuccess extends AuthState {
  final String token;
  const LoginSuccess(this.token);
}

final class LoginError extends AuthState {
  final String message;
  const LoginError(this.message);
}

final class AuthPasswordVisibilityChanged extends AuthState {}

// Get Account
final class GetAccountLoading extends AuthState {}

final class GetAccountSuccess extends AuthState {
  final UserAccountEntity user;
  const GetAccountSuccess(this.user);
}

final class GetAccountError extends AuthState {
  final String message;
  const GetAccountError(this.message);
}

// Verify Key
final class VerifyKeyLoading extends AuthState {}

final class VerifyKeySuccess extends AuthState {
  final String key;
  const VerifyKeySuccess(this.key);
}

final class VerifyKeyError extends AuthState {
  final String message;
  const VerifyKeyError(this.message);
}

// Activate Account
final class ActivateAccountLoading extends AuthState {}

final class ActivateAccountSuccess extends AuthState {}

final class ActivateAccountError extends AuthState {
  final String message;
  const ActivateAccountError(this.message);
}

// Logout
final class LogoutLoading extends AuthState {}

final class LogoutSuccess extends AuthState {}

final class LogoutError extends AuthState {
  final String message;
  const LogoutError(this.message);
}
