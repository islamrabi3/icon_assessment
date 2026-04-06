import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/home/domain/entities/certificates_entity.dart';
import 'package:icon_assessment/features/home/domain/repositories/home_repository.dart';

class GetCertificatesUsecase
    extends BaseUsecase<CertificationsResponse, NoParams> {
  final HomeRepository homeRepository;
  GetCertificatesUsecase({required this.homeRepository});
  @override
  Future<Either<Failure, CertificationsResponse>> call(NoParams params) async {
    return await homeRepository.getCertifications();
  }
}
