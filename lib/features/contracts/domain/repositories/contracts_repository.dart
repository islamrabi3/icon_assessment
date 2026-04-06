import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/features/contracts/domain/entities/contract_details_entity.dart';
import 'package:icon_assessment/features/contracts/domain/entities/contract_entity.dart';
import 'package:icon_assessment/features/contracts/domain/entities/financial_entity.dart';

abstract class ContractsRepository {
  Future<Either<Failure, ContractEntity>> getContracts(
    int page, {
    String? searchKey,
  });

  // Get Contract Details by id
  Future<Either<Failure, ContractDetailsEntity>> getContractDetails(int id);

  // Get Financial Details
  Future<Either<Failure, List<FinancialEntity>>> getFinancialDetails();

  // Download Disbursement Report PDF
  Future<Either<Failure, List<int>>> downloadDisbursementReport(int id);
}
