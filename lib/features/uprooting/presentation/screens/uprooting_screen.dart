import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';
import 'package:icon_assessment/core/widgets/app_error_widget.dart';
import 'package:icon_assessment/core/widgets/back_arrow_widget.dart';
import 'package:icon_assessment/core/widgets/bottom_nav_bar_with_cubit.dart';
import 'package:icon_assessment/core/widgets/not_found.dart';
import 'package:icon_assessment/di.dart';
import 'package:icon_assessment/features/uprooting/domain/entities/uprooting_notification_entity.dart';
import 'package:icon_assessment/features/uprooting/presentation/cubit/uprooting_cubit.dart';
import 'package:icon_assessment/features/uprooting/presentation/screens/components/date_search_bar.dart';
import 'package:icon_assessment/features/uprooting/presentation/screens/components/notification_card.dart';
import 'package:icon_assessment/routes/app_routes.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class UprootingScreen extends StatelessWidget {
  const UprootingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<UprootingCubit>(),
      child: Builder(
        builder: (context) {
          final cubit = context.read<UprootingCubit>();
          return Scaffold(
            appBar: AppBar(
              title: const Text(AppStrings.notifications),
              leading: const BackArrowWidget(),
            ),
            body: BlocBuilder<UprootingCubit, UprootingState>(
              builder: (context, state) {
                return Column(
                  children: [
                    DateSearchBar(
                      onDateChanged: (date) => cubit.updateFilterDate(date),
                    ),
                    Expanded(
                      child: PagingListener<int, UprootingNotificationEntity>(
                        controller: cubit.pagingController,
                        builder: (context, pagingState, fetchNextPage) =>
                            PagedListView<
                              int,
                              UprootingNotificationEntity
                            >.separated(
                              state: pagingState,
                              fetchNextPage: fetchNextPage,
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSizes.paddingL,
                                vertical: AppSizes.paddingS,
                              ),
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: AppSizes.paddingL),
                              builderDelegate:
                                  PagedChildBuilderDelegate<
                                    UprootingNotificationEntity
                                  >(
                                    itemBuilder: (context, item, index) {
                                      return NotificationCard(
                                        onTap: () => context.pushNamed(
                                          RoutesNames.uprootingDetails,
                                          pathParameters: {
                                            'contractId': (item.contractId ?? 0)
                                                .toString(),
                                            'id': item.id.toString(),
                                          },
                                        ),
                                        digits: item.serial ?? '',
                                        number: item.id.toString(),
                                        date: item.notificationDate ?? '',
                                        name: item.farmerName ?? '',
                                      );
                                    },
                                    firstPageErrorIndicatorBuilder: (context) =>
                                        AppErrorWidget(
                                          errorMessage: AppStrings.unknownError,
                                          onRetry: () =>
                                              cubit.pagingController.refresh(),
                                        ),
                                    noItemsFoundIndicatorBuilder: (context) =>
                                        NotFoundWidget(
                                          message: AppStrings.noNotifications,
                                        ),
                                    firstPageProgressIndicatorBuilder: (context) =>
                                        const Center(
                                          child: CupertinoActivityIndicator(),
                                        ),
                                    newPageProgressIndicatorBuilder: (context) =>
                                        const Center(
                                          child: CupertinoActivityIndicator(),
                                        ),
                                  ),
                            ),
                      ),
                    ),
                  ],
                );
              },
            ),
            bottomNavigationBar: BottomNavBarWrapedWithCubit(),
            extendBody: true,
          );
        },
      ),
    );
  }
}
