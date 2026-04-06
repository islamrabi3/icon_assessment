import 'package:icon_assessment/features/shipping/domain/entities/shipping_card_response_entity.dart';
import 'package:icon_assessment/features/shipping/data/models/shipping_card_model.dart';

class ShippingCardResponseModel extends ShippingCardResponseEntity {
  ShippingCardResponseModel({
    required super.content,
    required super.last,
    required super.totalElements,
    required super.totalPages,
    required super.size,
    required super.number,
    required super.first,
    required super.numberOfElements,
    required super.empty,
  });

  factory ShippingCardResponseModel.fromJson(Map<String, dynamic> json) {
    return ShippingCardResponseModel(
      content: (json['content'] as List)
          .map((e) => ShippingCardModel.fromJson(e))
          .toList(),
      last: json['last'] ?? false,
      totalElements: json['totalElements'] ?? 0,
      totalPages: json['totalPages'] ?? 0,
      size: json['size'] ?? 0,
      number: json['number'] ?? 0,
      first: json['first'] ?? false,
      numberOfElements: json['numberOfElements'] ?? 0,
      empty: json['empty'] ?? true,
    );
  }

  ShippingCardResponseEntity toEntity() {
    return ShippingCardResponseEntity(
      content: content.map((model) => (model as ShippingCardModel).toEntity()).toList(),
      last: last,
      totalElements: totalElements,
      totalPages: totalPages,
      size: size,
      number: number,
      first: first,
      numberOfElements: numberOfElements,
      empty: empty,
    );
  }
}
