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
import 'package:icon_assessment/features/contracts/domain/entities/contract_entity.dart';
import 'package:icon_assessment/features/contracts/presentation/cubit/contract_cubit.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/components/contract_custom_container.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/components/search_field.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:icon_assessment/routes/app_routes.dart';

import 'package:icon_assessment/di.dart';

class ContractsScreen extends StatelessWidget {
  const ContractsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ContractCubit>(),
      child: Builder(
        builder: (context) {
          final cubit = context.read<ContractCubit>();
          return Scaffold(
            extendBody: true,
            backgroundColor: const Color(0xFFF2F2F7),
            appBar: AppBar(
              title: const Text(AppStrings.contracts),
              leading: const BackArrowWidget(),
            ),
            body: Column(
              children: [
                SearchField(
                  onChanged: (value) => cubit.updateSearchQuery(value),
                ),
                Expanded(
                  child: PagingListener<int, Content>(
                    controller: cubit.pagingController,
                    builder: (context, state, fetchNextPage) =>
                        PagedListView<int, Content>.separated(
                          state: state,
                          fetchNextPage: fetchNextPage,
                          padding: const EdgeInsets.all(AppSizes.paddingL),
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: AppSizes.paddingM),
                          builderDelegate: PagedChildBuilderDelegate<Content>(
                            itemBuilder: (context, item, index) {
                              return GestureDetector(
                                onTap: () => context.pushNamed(
                                  RoutesNames.contactDetailsScreen,
                                  pathParameters: {'id': item.id.toString()},
                                ),
                                child: ContractCustomContainer(item: item),
                              );
                            },
                            firstPageProgressIndicatorBuilder: (context) =>
                                const Center(
                                  child: CupertinoActivityIndicator(),
                                ),
                            firstPageErrorIndicatorBuilder: (context) =>
                                AppErrorWidget(
                                  errorMessage: AppStrings.unknownError,
                                  onRetry: () =>
                                      cubit.pagingController.refresh(),
                                ),
                            newPageProgressIndicatorBuilder: (_) =>
                                const Center(
                                  child: CupertinoActivityIndicator(),
                                ),
                            noItemsFoundIndicatorBuilder: (_) =>
                                NotFoundWidget(message: AppStrings.noContracts),
                            newPageErrorIndicatorBuilder: (_) => Center(
                              child: ElevatedButton(
                                onPressed: cubit.pagingController.refresh,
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
          );
        },
      ),
    );
  }
}
