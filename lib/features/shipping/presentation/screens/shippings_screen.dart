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
import 'package:icon_assessment/features/shipping/presentation/cubit/shipping_cubit.dart';
import 'package:icon_assessment/features/shipping/domain/entities/shipping_card_entity.dart';
import 'package:icon_assessment/features/shipping/presentation/screens/components/shipping_card.dart';
import 'package:icon_assessment/features/shipping/presentation/screens/components/shipping_filter_tabs.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:icon_assessment/routes/app_routes.dart';
import 'package:icon_assessment/di.dart';

class ShippingsScreen extends StatelessWidget {
  final int? contractId;
  const ShippingsScreen({super.key, this.contractId});

  static const List<String> _tabs = [
    AppStrings.all,
    AppStrings.today,
    AppStrings.supplied,
    AppStrings.notSupplied,
    AppStrings.cancelled,
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          sl<ShippingCubit>()..initContractId(contractId: contractId),
      child: Builder(
        builder: (context) {
          final cubit = context.read<ShippingCubit>();
          return Scaffold(
            backgroundColor: const Color(0xFFF7F7F7),
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              centerTitle: true,
              leading: const BackArrowWidget(),
              title: const Text(
                AppStrings.shippings,
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.w600,
                  fontSize: AppSizes.titleFontSize,
                ),
              ),
            ),
            body: Column(
              children: [
                const SizedBox(height: AppSizes.paddingL),
                BlocBuilder<ShippingCubit, ShippingState>(
                  builder: (context, state) {
                    return ShippingFilterTabs(
                      tabs: _tabs,
                      selectedIndex: cubit.selectedTab,
                      onTabSelected: (index) {
                        cubit.changeTab(index);
                      },
                    );
                  },
                ),
                const SizedBox(height: AppSizes.paddingL),
                Expanded(
                  child: PagingListener<int, ShippingCardEntity>(
                    controller: cubit.pagingController,
                    builder: (context, state, fetchNextPage) =>
                        PagedListView<int, ShippingCardEntity>.separated(
                          state: state,
                          fetchNextPage: fetchNextPage,
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSizes.paddingL,
                            vertical: AppSizes.paddingS,
                          ),
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: AppSizes.paddingL),
                          builderDelegate:
                              PagedChildBuilderDelegate<ShippingCardEntity>(
                                itemBuilder: (context, item, index) {
                                  return ShippingCard(
                                    digits: item.contractCode ?? '---',
                                    cardNumber: item.cardCode ?? '---',
                                    date: item.supplyDate ?? '---',
                                    supplierName: item.farmerName ?? '---',
                                    isJoined: item.displayOnMobileApp == true,
                                    onDetailsTap: () {
                                      context.pushNamed(
                                        RoutesNames.shippingsDetails,
                                        pathParameters: {
                                          'id': item.id.toString(),
                                        },
                                      );
                                    },
                                    onJoinTap: () {
                                      // Handle join tap
                                    },
                                  );
                                },
                                firstPageErrorIndicatorBuilder: (context) =>
                                    AppErrorWidget(
                                      errorMessage: AppStrings.unknownError,
                                      onRetry: () =>
                                          cubit.pagingController.refresh(),
                                    ),
                                firstPageProgressIndicatorBuilder: (context) =>
                                    const Center(
                                      child: CupertinoActivityIndicator(),
                                    ),
                                noItemsFoundIndicatorBuilder: (context) =>
                                    NotFoundWidget(
                                      message: AppStrings.noShippings,
                                    ),
                                newPageErrorIndicatorBuilder: (context) =>
                                    Padding(
                                      padding: const EdgeInsets.all(
                                        AppSizes.paddingL,
                                      ),
                                      child: ElevatedButton(
                                        onPressed: () =>
                                            cubit.pagingController.refresh(),
                                        child: const Text(AppStrings.retry),
                                      ),
                                    ),
                              ),
                        ),
                  ),
                ),
              ],
            ),
            bottomNavigationBar: BottomNavBarWrapedWithCubit(),
            extendBody: true,
          );
        },
      ),
    );
  }
}
