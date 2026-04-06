import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:icon_assessment/features/uprooting/domain/entities/uprooting_notification_entity.dart';
import 'package:icon_assessment/features/uprooting/domain/usecases/get_contract_uprooting_notifications_usecase.dart';
import 'package:icon_assessment/features/uprooting/domain/usecases/get_uprooting_notification_details_usecase.dart';
import 'package:icon_assessment/features/uprooting/domain/usecases/get_uprooting_notifications_usecase.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

part 'uprooting_state.dart';

class UprootingCubit extends Cubit<UprootingState> {
  final GetUprootingNotificationsUseCase getUprootingNotificationsUseCase;
  final GetContractUprootingNotificationsUseCase
      getContractUprootingNotificationsUseCase;
  final GetUprootingNotificationDetailsUseCase
      getUprootingNotificationDetailsUseCase;

  UprootingCubit({
    required this.getUprootingNotificationsUseCase,
    required this.getContractUprootingNotificationsUseCase,
    required this.getUprootingNotificationDetailsUseCase,
  }) : super(UprootingInitial());

  late final PagingController<int, UprootingNotificationEntity>
  pagingController = PagingController<int, UprootingNotificationEntity>(
    getNextPageKey: (state) {
      if (state.pages == null || state.pages!.isEmpty) return 0;
      if (state.lastPageIsEmpty) return null;
      return state.nextIntPageKey;
    },
    fetchPage: _fetchNotifications,
  );

  Future<List<UprootingNotificationEntity>> _fetchNotifications(
    int pageKey,
  ) async {
    final result = await getUprootingNotificationsUseCase(
      UprootingParams(page: pageKey, notificationDate: filterDate),
    );
    return result.fold(
      ifLeft: (failure) => throw Exception(failure.message),
      ifRight: (response) => response.content,
    );
  }

  String? filterDate;
  Timer? _searchTimer;

  void updateFilterDate(String? date) {
    filterDate = date;
    if (_searchTimer?.isActive ?? false) _searchTimer!.cancel();
    _searchTimer = Timer(const Duration(milliseconds: 500), () {
      // Only refresh if date is null/empty (resetting) 
      // or if it matches the expected full date format yyyy-mm-dd
      if (date == null ||
          date.isEmpty ||
          RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(date)) {
        pagingController.refresh();
      }
    });
    emit(UprootingFilterChanged());
  }

  List<UprootingNotificationEntity> contractNotifications = [];
  Future<void> getContractNotifications(int contractId) async {
    emit(UprootingLoading());
    final result = await getContractUprootingNotificationsUseCase(contractId);
    result.fold(
      ifLeft: (failure) => emit(UprootingError(failure.message)),
      ifRight: (response) {
        contractNotifications = response;
        emit(UprootingLoaded(notifications: response));
      },
    );
  }

  UprootingNotificationEntity? notificationDetails;
  Future<void> getNotificationDetails(
    int contractId,
    int notificationId,
  ) async {
    emit(UprootingLoading());
    final result = await getUprootingNotificationDetailsUseCase(
      GetUprootingNotificationDetailsParams(
        contractId: contractId,
        notificationId: notificationId,
      ),
    );
    result.fold(
      ifLeft: (failure) => emit(UprootingError(failure.message)),
      ifRight: (response) {
        notificationDetails = response;
        emit(UprootingDetailsLoaded(notification: response));
      },
    );
  }

  @override
  Future<void> close() {
    _searchTimer?.cancel();
    pagingController.dispose();
    return super.close();
  }
}
