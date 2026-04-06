import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/widgets/back_arrow_widget.dart';
import 'package:icon_assessment/core/widgets/bottom_nav_bar_with_cubit.dart';
import 'package:icon_assessment/di.dart';
import 'package:icon_assessment/features/uprooting/presentation/cubit/uprooting_cubit.dart';
import 'package:icon_assessment/features/uprooting/presentation/screens/components/uprooting_data_card.dart';

class UprootingDetails extends StatelessWidget {
  final int contractId;
  final int id;

  const UprootingDetails({
    super.key,
    required this.contractId,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          sl<UprootingCubit>()..getNotificationDetails(contractId, id),
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F7F7),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          leading: const BackArrowWidget(),
          title: const Text(
            AppStrings.notificationData,
            style: TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.w600,
              fontSize: 22,
            ),
          ),
        ),
        body: BlocBuilder<UprootingCubit, UprootingState>(
          builder: (context, state) {
            if (state is UprootingLoading) {
              return const Center(child: CupertinoActivityIndicator());
            } else if (state is UprootingError) {
              return Center(child: Text(state.message));
            } else if (state is UprootingDetailsLoaded) {
              final notification = state.notification;
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    UprootingDataCard(
                      statusText: notification.status ?? AppStrings.pending,
                      fields: [
                        UprootingFieldData(
                          label: AppStrings.farmerNameLabel,
                          value: notification.farmerName ?? AppStrings.unknown,
                        ),
                        UprootingFieldData(
                          label: AppStrings.contractCodeLabel,
                          value:
                              notification.contractCode ??
                              AppStrings.notAvailable,
                        ),
                        UprootingFieldData(
                          label: AppStrings.notificationSerialLabel,
                          value: notification.serial ?? AppStrings.notAvailable,
                        ),
                        UprootingFieldData(
                          label: AppStrings.notificationDateLabel,
                          value:
                              notification.notificationDate ??
                              AppStrings.notSpecified,
                        ),
                        UprootingFieldData(
                          label: AppStrings.shippingStartDateLabel,
                          value:
                              notification.shippingStartDate ??
                              AppStrings.notSpecified,
                        ),
                        UprootingFieldData(
                          label: AppStrings.agriculturalAreaLabel,
                          value:
                              '${notification.agriculturalArea ?? 0} ${AppStrings.faldan}',
                        ),
                        UprootingFieldData(
                          label: AppStrings.numberOfMovesLabel,
                          value: notification.numberOfMoves?.toString() ?? '0',
                        ),
                        UprootingFieldData(
                          label: AppStrings.totalQuantityLabel,
                          value:
                              '${notification.totalQuantity ?? 0} ${AppStrings.ton}',
                        ),
                        UprootingFieldData(
                          label: AppStrings.agriculturalEngineerLabel,
                          value:
                              notification.agriculturalEngineerName ??
                              AppStrings.unknown,
                        ),
                        UprootingFieldData(
                          label: AppStrings.engineerMobileLabel,
                          value:
                              notification.agriculturalEngineerMobile ??
                              AppStrings.notAvailable,
                        ),
                      ],
                    ),
                    const SizedBox(height: 100),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
        bottomNavigationBar: BottomNavBarWrapedWithCubit(),
        extendBody: true,
      ),
    );
  }
}
