import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/home/domain/entities/customer_entity.dart';
import 'package:icon_assessment/features/home/domain/repositories/home_repository.dart';

class GetCustomersUsecase implements BaseUsecase<CustomersResponse, NoParams> {
  final HomeRepository homeRepository;
  GetCustomersUsecase({required this.homeRepository});
  @override
  Future<Either<Failure, CustomersResponse>> call(NoParams params) async {
    return await homeRepository.getCustomers();
  }
}
