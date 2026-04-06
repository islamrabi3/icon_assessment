import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/widgets/back_arrow_widget.dart';
import 'package:icon_assessment/core/widgets/custom_tab_button.dart';
import 'package:icon_assessment/core/widgets/digits.dart';
import 'package:icon_assessment/features/contracts/presentation/cubit/contract_cubit.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/components/contract_data_view.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/components/expenses_resources_view.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/components/contract_notifications_view.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/components/contract_supplies_view.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/components/contract_dues_view.dart';

class ContactDetailsScreen extends StatefulWidget {
  final int id;
  const ContactDetailsScreen({super.key, required this.id});

  @override
  State<ContactDetailsScreen> createState() => _ContactDetailsScreenState();
}

class _ContactDetailsScreenState extends State<ContactDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    context.read<ContractCubit>().getContractDetails(widget.id);

    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFFF2F2F7),
      appBar: AppBar(leading: BackArrowWidget()),
      body: BlocBuilder<ContractCubit, ContractState>(
        builder: (context, state) {
          if (state is GetContractDetailsLoadingState) {
            return const Center(child: CupertinoActivityIndicator());
          }
          if (state is GetContractDetailsErrorState) {
            return Center(child: Text(state.error));
          }
          final details = context.read<ContractCubit>().currentContractDetails;
          if (details == null) {
            return const SizedBox.shrink();
          }
          final cubit = context.read<ContractCubit>();
          return Column(
            children: [
              // Contract number
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: details.code
                      .split('')
                      .map(
                        (d) => DigitBoxWidget(
                          digit: d,
                          fontSize: 16,
                          height: 40,
                          width: 40,
                        ),
                      )
                      .toList(),
                ),
              ),

              // Tabs
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      TabButton(
                        label: AppStrings.contractDataTab,
                        selected: cubit.selectedTab == 0,
                        onTap: () => cubit.changeSelectedTab(0),
                      ),
                      const SizedBox(width: 8),
                      TabButton(
                        label: AppStrings.spentMaterialsTab,
                        selected: cubit.selectedTab == 1,
                        onTap: () => cubit.changeSelectedTab(1),
                      ),
                      const SizedBox(width: 8),
                      TabButton(
                        label: AppStrings.notificationsTab,
                        selected: cubit.selectedTab == 2,
                        onTap: () => cubit.changeSelectedTab(2),
                      ),
                      const SizedBox(width: 8),
                      TabButton(
                        label: AppStrings.shippingsTab,
                        selected: cubit.selectedTab == 3,
                        onTap: () => cubit.changeSelectedTab(3),
                      ),
                      const SizedBox(width: 8),
                      TabButton(
                        label: AppStrings.duesTab,
                        selected: cubit.selectedTab == 4,
                        onTap: () => cubit.changeSelectedTab(4),
                      ),
                    ],
                  ),
                ),
              ),
              // Scrollable content
              if (cubit.selectedTab == 0) ContractDataView(details: details),
              if (cubit.selectedTab == 1) ExpensesResourcesView(),
              if (cubit.selectedTab == 2) ContractNotificationsView(),
              if (cubit.selectedTab == 3) ContractSuppliesView(),
              if (cubit.selectedTab == 4) ContractDuesView(),
            ],
          );
        },
      ),
    );
  }
}
