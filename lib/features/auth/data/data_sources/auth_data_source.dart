import 'package:dio/dio.dart';
import 'package:icon_assessment/core/constant/api_endpoints.dart';
import 'package:icon_assessment/core/network/dio_helper.dart';
import 'package:icon_assessment/features/auth/domain/usecases/login_params.dart';

import 'package:icon_assessment/features/auth/data/models/user_account_model.dart';

abstract class AuthRemoteDataSource {
  Future<String> login(LoginParams params);
  Future<UserAccountModel> getAccount();
  Future<bool> verifyActivationKey(String key);
  Future<String> activateAccount({
    required String key,
    required String username,
    required String password,
  });
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<String> login(LoginParams params) async {
    final response = await DioHelper.postData(
      url: ApiEndpoints.login,
      data: {
        'username': params.username,
        'password': params.password,
        'rememberMe': params.rememberMe,
      },
    );
    return response.data['id_token'];
  }

  @override
  Future<UserAccountModel> getAccount() async {
    final response = await DioHelper.getData(url: ApiEndpoints.account);
    return UserAccountModel.fromJson(response.data);
  }

  @override
  Future<bool> verifyActivationKey(String key) async {
    final response = await DioHelper.getData(url: ApiEndpoints.activate(key));
    // If it returns 200 or 201 without error, it's valid
    return response.statusCode == 200 || response.statusCode == 201;
  }

  @override
  Future<String> activateAccount({
    required String key,
    required String username,
    required String password,
  }) async {
    final response = await DioHelper.postData(
      url: ApiEndpoints.activate(key),
      data: {'username': username, 'password': password},
    );
    final status = response.statusCode ?? 0;
    if (status < 200 || status >= 300) {
      final msg = response.data?['message'] ?? 'فشل تفعيل الحساب';
      throw Exception(msg);
    }
    return response.data['id_token'];
  }

  @override
  Future<void> logout() async {
    await DioHelper.postData(
      url: ApiEndpoints.logout,
      data: '',
      options: Options(headers: {'Accept': '*/*'}),
    );
  }
}
