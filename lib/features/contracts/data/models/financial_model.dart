import 'package:icon_assessment/features/contracts/domain/entities/financial_entity.dart';

class FinancialModel extends FinancialEntity {
  FinancialModel({
    super.id,
    super.code,
    super.agriculturalEngineerName,
    required super.totalFinancialDues,
    required super.totalDeductions,
    required super.netAmount,
  });

  factory FinancialModel.fromJson(Map<String, dynamic> json) {
    return FinancialModel(
      id: json['id'],
      code: json['code'],
      agriculturalEngineerName: json['agriculturalEngineerName'],
      totalFinancialDues: json['totalFinancialDues'] ?? 0,
      totalDeductions: json['totalDeductions'] ?? 0,
      netAmount: json['netAmount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'code': code,
      'agriculturalEngineerName': agriculturalEngineerName,
      'totalFinancialDues': totalFinancialDues,
      'totalDeductions': totalDeductions,
      'netAmount': netAmount,
    };
  }
}
