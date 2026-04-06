part of 'shipping_cubit.dart';

sealed class ShippingState {}

final class ShippingInitial extends ShippingState {}

final class ShippingCardDetailsLoading extends ShippingState {}

final class ShippingCardDetailsSuccess extends ShippingState {
  final ShippingCardEntity card;
  ShippingCardDetailsSuccess(this.card);
}

final class ShippingCardDetailsFailure extends ShippingState {
  final String message;
  ShippingCardDetailsFailure(this.message);
}

final class ChangeSelectedTabState extends ShippingState {}
