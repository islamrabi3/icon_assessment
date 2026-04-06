import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:icon_assessment/features/shipping/domain/entities/shipping_card_entity.dart';
import 'package:icon_assessment/features/shipping/domain/usecases/get_contract_shipping_cards_usecase.dart';
import 'package:icon_assessment/features/shipping/domain/usecases/get_shipping_card_details_usecase.dart';
import 'package:icon_assessment/features/shipping/domain/usecases/get_shipping_cards_usecase.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

part 'shipping_state.dart';

class ShippingCubit extends Cubit<ShippingState> {
  final GetShippingCardsUseCase getShippingCardsUseCase;
  final GetContractShippingCardsUseCase getContractShippingCardsUseCase;
  final GetShippingCardDetailsUseCase getShippingCardDetailsUseCase;

  ShippingCubit({
    required this.getShippingCardsUseCase,
    required this.getContractShippingCardsUseCase,
    required this.getShippingCardDetailsUseCase,
  }) : super(ShippingInitial());

  late final PagingController<int, ShippingCardEntity> pagingController =
      PagingController<int, ShippingCardEntity>(
    getNextPageKey: (state) {
      if (state.pages == null || state.pages!.isEmpty) return 0;
      if (state.lastPageIsEmpty) return null;
      return state.nextIntPageKey;
    },
    fetchPage: (pageKey) => _fetchShippingCards(pageKey),
  );

  int selectedTab = 0;
  String currentFilter = 'ALL';
  int? currentContractId;

  final List<String> tabValues = [
    'ALL',
    'TODAY',
    'DELIVERED',
    'NOT_DELIVERED',
    'CANCELED',
  ];

  void initContractId({int? contractId}) {
    currentContractId = contractId;
  }

  void changeTab(int index) {
    selectedTab = index;
    currentFilter = tabValues[index];
    emit(ChangeSelectedTabState());
    pagingController.refresh();
  }

  Future<List<ShippingCardEntity>> _fetchShippingCards(int pageKey) async {
    if (currentContractId != null) {
      final result = await getContractShippingCardsUseCase(
        GetContractShippingCardsParams(
            contractId: currentContractId!, filter: currentFilter),
      );
      return result.fold(
        ifLeft: (failure) => throw Exception(failure.message),
        ifRight: (response) => response,
      );
    } else {
      final result = await getShippingCardsUseCase(
        GetShippingCardsParams(page: pageKey, filter: currentFilter),
      );
      return result.fold(
        ifLeft: (failure) => throw Exception(failure.message),
        ifRight: (response) => response.content,
      );
    }
  }

  Future<void> getShippingCardDetails(int id) async {
    emit(ShippingCardDetailsLoading());
    final result = await getShippingCardDetailsUseCase(id);
    result.fold(
      ifLeft: (failure) => emit(ShippingCardDetailsFailure(failure.message)),
      ifRight: (data) => emit(ShippingCardDetailsSuccess(data)),
    );
  }

  @override
  Future<void> close() {
    pagingController.dispose();
    return super.close();
  }
}
