import 'package:icon_assessment/features/auth/domain/entities/user_account_entity.dart';

class UserAccountModel extends UserAccountEntity {
  UserAccountModel({
    required super.name,
    required super.role,
    required super.mobile,
    required super.nationalId,
    required super.cityName,
  });

  factory UserAccountModel.fromJson(Map<String, dynamic> json) {
    return UserAccountModel(
      name: json['name'] ?? '',
      role: json['role'] ?? '',
      mobile: json['mobile'] ?? '',
      nationalId: json['nationalId'] ?? '',
      cityName: json['cityName'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'role': role,
      'mobile': mobile,
      'nationalId': nationalId,
      'cityName': cityName,
    };
  }
}
