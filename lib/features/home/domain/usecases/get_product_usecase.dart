
import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/home/domain/entities/products_entity.dart';
import 'package:icon_assessment/features/home/domain/repositories/home_repository.dart';

class GetProductUsecase extends BaseUsecase<ProductsResponse, NoParams> {
  final HomeRepository homeRepository;
  GetProductUsecase({required this.homeRepository});
  @override
  Future<Either<Failure, ProductsResponse>> call(NoParams params) async {
    return await homeRepository.getProducts();
  }
}