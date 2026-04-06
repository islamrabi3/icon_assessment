
import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/contracts/domain/entities/contract_details_entity.dart';
import 'package:icon_assessment/features/contracts/domain/repositories/contracts_repository.dart';

class GetContractDetailsUsecase extends BaseUsecase<ContractDetailsEntity, int> {
  final ContractsRepository contractsRepository;
  GetContractDetailsUsecase(this.contractsRepository);
  @override
  Future<Either<Failure, ContractDetailsEntity>> call(int id) {
    return contractsRepository.getContractDetails(id);
  }
}