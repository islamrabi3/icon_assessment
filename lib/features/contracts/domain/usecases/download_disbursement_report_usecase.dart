import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/contracts/domain/repositories/contracts_repository.dart';

class DownloadDisbursementReportUseCase extends BaseUsecase<List<int>, int> {
  final ContractsRepository repository;

  DownloadDisbursementReportUseCase({required this.repository});

  @override
  Future<Either<Failure, List<int>>> call(int params) {
    return repository.downloadDisbursementReport(params);
  }
}
