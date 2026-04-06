import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/shipping/domain/entities/shipping_card_response_entity.dart';
import 'package:icon_assessment/features/shipping/domain/repositories/shipping_repository.dart';

class GetShippingCardsUseCase
    implements BaseUsecase<ShippingCardResponseEntity, GetShippingCardsParams> {
  final ShippingRepository repository;

  GetShippingCardsUseCase(this.repository);

  @override
  Future<Either<Failure, ShippingCardResponseEntity>> call(
      GetShippingCardsParams params) async {
    return await repository.getShippingCards(params.page, params.filter);
  }
}

class GetShippingCardsParams {
  final int page;
  final String filter;

  GetShippingCardsParams({required this.page, required this.filter});
}
