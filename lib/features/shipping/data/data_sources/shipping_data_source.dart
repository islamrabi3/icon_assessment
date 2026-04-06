import 'package:icon_assessment/core/constant/api_endpoints.dart';
import 'package:icon_assessment/core/network/dio_helper.dart';
import 'package:icon_assessment/features/shipping/data/models/shipping_card_model.dart';
import 'package:icon_assessment/features/shipping/data/models/shipping_card_response_model.dart';

abstract class ShippingDataSource {
  Future<ShippingCardResponseModel> getShippingCards(int page, String filter);
  Future<List<ShippingCardModel>> getContractShippingCards(int contractId, String filter);
  Future<ShippingCardModel> getShippingCardDetails(int id);
}

class ShippingDataSourceImpl implements ShippingDataSource {
  @override
  Future<ShippingCardResponseModel> getShippingCards(int page, String filter) async {
    final response = await DioHelper.getData(
      url: ApiEndpoints.shippingCards,
      queryParameters: {'page': page, 'size': 10, 'filter': filter},
    );
    return ShippingCardResponseModel.fromJson(response.data);
  }

  @override
  Future<List<ShippingCardModel>> getContractShippingCards(int contractId, String filter) async {
    final response = await DioHelper.getData(
        url: ApiEndpoints.contractShippingCards(contractId),
        queryParameters: {'filter': filter},
    );
    return (response.data as List)
        .map((e) => ShippingCardModel.fromJson(e))
        .toList();
  }

  @override
  Future<ShippingCardModel> getShippingCardDetails(int id) async {
    final response = await DioHelper.getData(
      url: ApiEndpoints.shippingCardDetails(id),
    );
    return ShippingCardModel.fromJson(response.data);
  }
}