import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/features/contracts/presentation/cubit/contract_cubit.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/components/supply_section_widget.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/components/supply_field_data.dart';

class ContractSuppliesView extends StatelessWidget {
  const ContractSuppliesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContractCubit, ContractState>(
      builder: (context, state) {
        final cubit = context.read<ContractCubit>();
        if (state is GetContractShippingCardsLoadingState &&
            cubit.shippingCards == null) {
          return const Expanded(
            child: Center(child: CupertinoActivityIndicator()),
          );
        }
        if (state is GetContractShippingCardsErrorState &&
            cubit.shippingCards == null) {
          return Expanded(child: Center(child: Text(state.error)));
        }
        final shippingCards = cubit.shippingCards ?? [];
        if (shippingCards.isEmpty) {
          return const Expanded(
            child: Center(child: Text(AppStrings.noSupplies)),
          );
        }
        return Expanded(
          child: Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: shippingCards.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 24),
                  itemBuilder: (context, index) {
                    final card = shippingCards[index];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SupplySectionWidget(
                          title: AppStrings.shippingCardData,
                          showStatusBadge: true,
                          statusText: card.type ?? AppStrings.notHarvested,
                          fields: [
                            SupplyFieldData(
                              label: AppStrings.cardDate,
                              value: card.supplyDate ?? '---',
                            ),
                            SupplyFieldData(
                              label: AppStrings.farmerName,
                              value: card.farmerName ?? '---',
                            ),
                            SupplyFieldData(
                              label: AppStrings.cardNumber,
                              value: card.cardCode ?? '---',
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SupplySectionWidget(
                          title: AppStrings.transportMeansData,
                          fields: [
                            SupplyFieldData(
                              label: AppStrings.transportMeansType,
                              value: card.vehicleType ?? '---',
                            ),
                            SupplyFieldData(
                              label: AppStrings.plateNumber,
                              value: card.vehicleNumber ?? '---',
                            ),
                            SupplyFieldData(
                              label: AppStrings.driverName,
                              value: card.driverName ?? '---',
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SupplySectionWidget(
                          title: AppStrings.supplyData,
                          fields: [
                            SupplyFieldData(
                              label: AppStrings.netBeetWeight,
                              value: '${card.netWeight?.toString() ?? '0'} ${AppStrings.ton}',
                            ),
                            SupplyFieldData(
                              label: AppStrings.impurityPercentage,
                              value:
                                  '${card.impurityPercentage?.toString() ?? '0'} %',
                            ),
                            SupplyFieldData(
                              label: AppStrings.sugarPercentage,
                              value:
                                  '${card.sugarPercentage?.toString() ?? '0'} %',
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text(
                      AppStrings.harvestMinutes,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25),
            ],
          ),
        );
      },
    );
  }
}
