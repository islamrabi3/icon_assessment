class LoginParams {
  final String username;
  final String password;
  final bool? rememberMe;

  LoginParams({
    required this.username,
    required this.password,
    this.rememberMe,
  });
}
