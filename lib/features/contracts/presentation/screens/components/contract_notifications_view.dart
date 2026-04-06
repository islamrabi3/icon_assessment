import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/features/contracts/presentation/cubit/contract_cubit.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/components/notification_card.dart';

class ContractNotificationsView extends StatelessWidget {
  const ContractNotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContractCubit, ContractState>(
      builder: (context, state) {
        final cubit = context.read<ContractCubit>();
        if (state is GetContractNotificationsLoadingState &&
            cubit.notifications == null) {
          return const Expanded(
            child: Center(child: CupertinoActivityIndicator()),
          );
        }
        if (state is GetContractNotificationsErrorState &&
            cubit.notifications == null) {
          return Expanded(child: Center(child: Text(state.error)));
        }
        final notificationsList = cubit.notifications ?? [];
        if (notificationsList.isEmpty) {
          return const Expanded(
            child: Center(child: Text(AppStrings.noNotifications)),
          );
        }
        return Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            itemCount: notificationsList.length,
            separatorBuilder: (_, __) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final notification = notificationsList[index];
              return NotificationCard(
                notificationNumber: notification.serial ?? '---',
                notificationDate: notification.notificationDate ?? '---',
                cardsCount:
                    '${notification.numberOfMoves?.toString() ?? '0'} ${AppStrings.card}',
                irrigationStopDate: notification.shippingStartDate ?? '---',
                expectedHarvestQuantity:
                    '${notification.totalQuantity?.toString() ?? '0'} ${AppStrings.ton}',
                status: notification.status ?? '---',
                isConfirmed: notification.status == AppStrings.confirmedByFarmer,
              );
            },
          ),
        );
      },
    );
  }
}
