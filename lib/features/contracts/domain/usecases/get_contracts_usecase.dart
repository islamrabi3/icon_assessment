import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/contracts/domain/entities/contract_entity.dart';
import 'package:icon_assessment/features/contracts/domain/repositories/contracts_repository.dart';

class GetContractsUsecase extends BaseUsecase<ContractEntity, ContractsParams> {
  final ContractsRepository contractsRepository;
  GetContractsUsecase(this.contractsRepository);
  @override
  Future<Either<Failure, ContractEntity>> call(ContractsParams params) {
    return contractsRepository.getContracts(
      params.page,
      searchKey: params.searchKey,
    );
  }
}

class ContractsParams {
  final int page;
  final String? searchKey;
  ContractsParams({required this.page, this.searchKey});
}
