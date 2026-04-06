import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/contracts/domain/entities/contract_details_entity.dart';
import 'package:icon_assessment/features/contracts/domain/entities/contract_entity.dart';
import 'package:icon_assessment/features/contracts/domain/entities/financial_entity.dart';
import 'package:icon_assessment/features/contracts/domain/usecases/download_disbursement_report_usecase.dart';
import 'package:icon_assessment/features/contracts/domain/usecases/get_contract_details_usecase.dart';
import 'package:icon_assessment/features/contracts/domain/usecases/get_contracts_usecase.dart';
import 'package:icon_assessment/features/contracts/domain/usecases/get_financial_usecase.dart';
import 'package:icon_assessment/features/shipping/domain/entities/shipping_card_entity.dart';
import 'package:icon_assessment/features/shipping/domain/usecases/get_contract_shipping_cards_usecase.dart';
import 'package:icon_assessment/features/uprooting/domain/entities/uprooting_notification_entity.dart';
import 'package:icon_assessment/features/uprooting/domain/usecases/get_contract_uprooting_notifications_usecase.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:path_provider/path_provider.dart';

part 'contract_state.dart';

class ContractCubit extends Cubit<ContractState> {
  ContractCubit(
    this.getContractsUsecase,
    this.getContractDetailsUsecase,
    this.downloadDisbursementReportUseCase,
    this.getContractUprootingNotificationsUseCase,
    this.getContractShippingCardsUseCase,
    this.getFinancialUseCase,
  ) : super(ContractInitial());

  final GetContractsUsecase getContractsUsecase;
  final GetContractDetailsUsecase getContractDetailsUsecase;
  final DownloadDisbursementReportUseCase downloadDisbursementReportUseCase;
  final GetContractUprootingNotificationsUseCase
  getContractUprootingNotificationsUseCase;
  final GetContractShippingCardsUseCase getContractShippingCardsUseCase;
  final GetFinancialUseCase getFinancialUseCase;

  ContractDetailsEntity? currentContractDetails;
  int selectedTab = 0;
  String searchQuery = '';
  List<UprootingNotificationEntity>? notifications;
  List<ShippingCardEntity>? shippingCards;
  FinancialEntity? financialEntity;

  late final PagingController<int, Content> pagingController =
      PagingController<int, Content>(
        getNextPageKey: (state) {
          if (state.pages == null || state.pages!.isEmpty) return 0;
          if (state.lastPageIsEmpty) return null;
          return state.nextIntPageKey;
        },
        fetchPage: _fetchPage,
      );

  Future<List<Content>> _fetchPage(int pageKey) async {
    final result = await getContractsUsecase(
      ContractsParams(page: pageKey, searchKey: searchQuery),
    );
    return result.fold(
      ifLeft: (failure) => throw Exception(failure.message),
      ifRight: (contractEntity) => contractEntity.content,
    );
  }

  Future<void> getContractDetails(int id) async {
    // Reset cached data for the new contract
    notifications = null;
    shippingCards = null;
    financialEntity = null;
    selectedTab = 0;

    emit(GetContractDetailsLoadingState());
    final result = await getContractDetailsUsecase(id);
    result.fold(
      ifLeft: (failure) {
        emit(GetContractDetailsErrorState(error: failure.message));
      },
      ifRight: (contractDetailsEntity) {
        debugPrint(contractDetailsEntity.toString());
        currentContractDetails = contractDetailsEntity;
        emit(
          GetContractDetailsLoadedState(
            contractDetailsEntity: contractDetailsEntity,
          ),
        );
      },
    );
  }

  void changeSelectedTab(int tab) {
    selectedTab = tab;
    emit(ChangeSelectedTabState());
    if (tab == 2 && notifications == null) {
      if (currentContractDetails != null) {
        getContractNotifications(currentContractDetails!.id);
      }
    } else if (tab == 3 && shippingCards == null) {
      if (currentContractDetails != null) {
        getContractShippingCards(currentContractDetails!.id);
      }
    } else if (tab == 4 && financialEntity == null) {
      getFinancialDetails();
    }
  }

  void updateSearchQuery(String query) {
    searchQuery = query;
    pagingController.refresh();
    emit(ContractSearchQueryChanged());
  }

  Future<void> downloadDisbursementReport(int id) async {
    emit(DownloadDisbursementReportLoadingState());
    final result = await downloadDisbursementReportUseCase(id);
    await result.fold(
      ifLeft: (failure) async {
        emit(DownloadDisbursementReportErrorState(error: failure.message));
      },
      ifRight: (bytes) async {
        try {
          final directory = await getApplicationDocumentsDirectory();
          final filePath = '${directory.path}/disbursement_report_$id.pdf';
          final file = File(filePath);
          await file.writeAsBytes(bytes);
          emit(DownloadDisbursementReportSuccessState(filePath: filePath));
        } catch (e) {
          emit(DownloadDisbursementReportErrorState(error: e.toString()));
        }
      },
    );
  }

  Future<void> getContractNotifications(int id) async {
    emit(GetContractNotificationsLoadingState());
    final result = await getContractUprootingNotificationsUseCase(id);
    result.fold(
      ifLeft: (failure) {
        emit(GetContractNotificationsErrorState(error: failure.message));
      },
      ifRight: (notifications) {
        this.notifications = notifications;
        emit(GetContractNotificationsLoadedState(notifications: notifications));
      },
    );
  }

  Future<void> getContractShippingCards(int id) async {
    emit(GetContractShippingCardsLoadingState());
    final result = await getContractShippingCardsUseCase(
      GetContractShippingCardsParams(contractId: id, filter: ''),
    );
    result.fold(
      ifLeft: (failure) {
        emit(GetContractShippingCardsErrorState(error: failure.message));
      },
      ifRight: (shippingCards) {
        this.shippingCards = shippingCards;
        emit(GetContractShippingCardsLoadedState(shippingCards: shippingCards));
      },
    );
  }

  Future<void> getFinancialDetails() async {
    emit(GetFinancialDetailsLoadingState());
    final result = await getFinancialUseCase(NoParams());
    result.fold(
      ifLeft: (failure) {
        emit(GetFinancialDetailsErrorState(error: failure.message));
      },
      ifRight: (list) {
        // Filter the list to find the financial details for the current contract
        if (currentContractDetails != null) {
          try {
            financialEntity = list.firstWhere(
              (element) => element.id == currentContractDetails!.id,
            );
          } catch (_) {
            // If not found in the list, provide a fallback or null
            financialEntity = null;
          }
        } else {
          financialEntity = list.isNotEmpty ? list.first : null;
        }
        
        if (financialEntity != null) {
          emit(GetFinancialDetailsLoadedState(financialEntity: financialEntity!));
        } else {
          emit(GetFinancialDetailsErrorState(error: AppStrings.failedToLoadData));
        }
      },
    );
  }
  Future<void> close() {
    pagingController.dispose();
    return super.close();
  }
}
