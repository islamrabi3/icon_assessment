part of 'contract_cubit.dart';

sealed class ContractState {}

final class ContractInitial extends ContractState {}

final class GetContractsLoadingState extends ContractState {}

final class GetContractsLoadedState extends ContractState {
  final ContractEntity contractEntity;
  GetContractsLoadedState({required this.contractEntity});
}

final class GetContractsErrorState extends ContractState {
  final String error;
  GetContractsErrorState({required this.error});
}

final class GetContractDetailsLoadingState extends ContractState {}

final class GetContractDetailsLoadedState extends ContractState {
  final ContractDetailsEntity contractDetailsEntity;
  GetContractDetailsLoadedState({required this.contractDetailsEntity});
}

final class GetContractDetailsErrorState extends ContractState {
  final String error;
  GetContractDetailsErrorState({required this.error});
}

final class ChangeSelectedTabState extends ContractState {}

final class DownloadDisbursementReportLoadingState extends ContractState {}

final class DownloadDisbursementReportSuccessState extends ContractState {
  final String filePath;
  DownloadDisbursementReportSuccessState({required this.filePath});
}

final class DownloadDisbursementReportErrorState extends ContractState {
  final String error;
  DownloadDisbursementReportErrorState({required this.error});
}

final class ContractSearchQueryChanged extends ContractState {}

final class GetContractNotificationsLoadingState extends ContractState {}

final class GetContractNotificationsLoadedState extends ContractState {
  final List<UprootingNotificationEntity> notifications;
  GetContractNotificationsLoadedState({required this.notifications});
}

final class GetContractNotificationsErrorState extends ContractState {
  final String error;
  GetContractNotificationsErrorState({required this.error});
}

final class GetContractShippingCardsLoadingState extends ContractState {}

final class GetContractShippingCardsLoadedState extends ContractState {
  final List<ShippingCardEntity> shippingCards;
  GetContractShippingCardsLoadedState({required this.shippingCards});
}

final class GetContractShippingCardsErrorState extends ContractState {
  final String error;
  GetContractShippingCardsErrorState({required this.error});
}

final class GetFinancialDetailsLoadingState extends ContractState {}

final class GetFinancialDetailsLoadedState extends ContractState {
  final FinancialEntity financialEntity;
  GetFinancialDetailsLoadedState({required this.financialEntity});
}

final class GetFinancialDetailsErrorState extends ContractState {
  final String error;
  GetFinancialDetailsErrorState({required this.error});
}
