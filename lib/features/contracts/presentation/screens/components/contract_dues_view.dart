import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:icon_assessment/core/constant/app_assets.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/features/contracts/presentation/cubit/contract_cubit.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/components/supply_section_widget.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/components/supply_field_data.dart';
import 'package:open_filex/open_filex.dart';

class ContractDuesView extends StatelessWidget {
  const ContractDuesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          BlocBuilder<ContractCubit, ContractState>(
            buildWhen: (previous, current) =>
                current is GetFinancialDetailsLoadedState ||
                current is GetFinancialDetailsLoadingState ||
                current is GetFinancialDetailsErrorState,
            builder: (context, state) {
              final cubit = context.read<ContractCubit>();
              final financial = cubit.financialEntity;

              if (state is GetFinancialDetailsLoadingState && financial == null) {
                return const Center(child: CupertinoActivityIndicator());
              }

              return SupplySectionWidget(
                title: AppStrings.financialDuesData,
                fields: [
                  SupplyFieldData(
                    label: AppStrings.totalFinancialDues,
                    value: '${financial?.totalFinancialDues ?? 0} ${AppStrings.egp}',
                  ),
                  SupplyFieldData(
                    label: AppStrings.totalDeductions,
                    value: '${financial?.totalDeductions ?? 0} ${AppStrings.egp}',
                  ),
                  SupplyFieldData(
                    label: AppStrings.netAmount,
                    value: '${financial?.netAmount ?? 0} ${AppStrings.egp}',
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 32),
          BlocConsumer<ContractCubit, ContractState>(
            listener: (context, state) {
              if (state is DownloadDisbursementReportSuccessState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text(AppStrings.fileDownloadedSuccessfully)),
                );
                // Open the downloaded file
                OpenFilex.open(state.filePath);
              } else if (state is DownloadDisbursementReportErrorState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${AppStrings.errorOccurred}: ${state.error}')),
                );
              }
            },
            builder: (context, state) {
              final cubit = context.read<ContractCubit>();
              return GestureDetector(
                onTap: () {
                  if (cubit.currentContractDetails != null) {
                    cubit.downloadDisbursementReport(
                      cubit.currentContractDetails!.id,
                    );
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 24,
                    horizontal: 16,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3E5D8),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade400, width: 0.5),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (state is DownloadDisbursementReportLoadingState)
                        const CupertinoActivityIndicator()
                      else ...[
                        const Text(
                          AppStrings.downloadDuesFile,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.blueGreen,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Image.asset(
                          AppAssets.pdfIcon,
                          width: 50,
                          height: 50,
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
