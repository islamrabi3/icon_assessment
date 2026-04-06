import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/contracts/domain/entities/financial_entity.dart';
import 'package:icon_assessment/features/contracts/domain/repositories/contracts_repository.dart';

class GetFinancialUseCase extends BaseUsecase<List<FinancialEntity>, NoParams> {
  final ContractsRepository repository;

  GetFinancialUseCase({required this.repository});

  @override
  Future<Either<Failure, List<FinancialEntity>>> call(NoParams params) {
    return repository.getFinancialDetails();
  }
}
