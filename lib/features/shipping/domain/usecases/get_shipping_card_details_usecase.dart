import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/shipping/domain/entities/shipping_card_entity.dart';
import 'package:icon_assessment/features/shipping/domain/repositories/shipping_repository.dart';

class GetShippingCardDetailsUseCase
    implements BaseUsecase<ShippingCardEntity, int> {
  final ShippingRepository repository;

  GetShippingCardDetailsUseCase(this.repository);

  @override
  Future<Either<Failure, ShippingCardEntity>> call(int id) async {
    return await repository.getShippingCardDetails(id);
  }
}
