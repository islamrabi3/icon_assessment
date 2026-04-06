class FinancialEntity {
  final int? id;
  final String? code;
  final String? agriculturalEngineerName;
  final num totalFinancialDues;
  final num totalDeductions;
  final num netAmount;

  const FinancialEntity({
    this.id,
    this.code,
    this.agriculturalEngineerName,
    required this.totalFinancialDues,
    required this.totalDeductions,
    required this.netAmount,
  });
}