import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:icon_assessment/core/constant/app_assets.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';
import 'package:icon_assessment/core/widgets/back_arrow_widget.dart';
import 'package:icon_assessment/core/widgets/custom_bottom_nav.dart';
import 'package:icon_assessment/features/home/presentation/cubit/home_cubit.dart';
import 'package:icon_assessment/routes/app_routes.dart';

class ContractsDataScreen extends StatelessWidget {
  const ContractsDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        title: const Text(AppStrings.contractData),
        leading: BackArrowWidget(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingS),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: AppSizes.paddingXL),
              BorderedListTile(
                onTap: () => context.pushNamed(RoutesNames.contractScreen),
                image: AppAssets.contractsIcon,
                title: AppStrings.contracts,
              ),
              const SizedBox(height: AppSizes.paddingXL),
              BorderedListTile(
                onTap: () => context.pushNamed(RoutesNames.uprootingScreen),
                image: AppAssets.notificationsIcon,
                title: AppStrings.notifications,
              ),
              const SizedBox(height: AppSizes.paddingXL),
              BorderedListTile(
                onTap: () => context.pushNamed(RoutesNames.shippingsScreen),
                image: AppAssets.shippingsIcon,
                title: AppStrings.shippings,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final cubit = context.read<HomeCubit>();
          return CustomBottomNavBar(
            currentIndex: cubit.currentIndex,
            onTap: (index) {
              cubit.changeIndex(index);
              context.goNamed(RoutesNames.homeLayout);
            },
          );
        },
      ),
    );
  }
}

class BorderedListTile extends StatelessWidget {
  const BorderedListTile({
    super.key,
    required this.image,
    required this.title,
    required this.onTap,
  });
  final String image;
  final String title;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
      ),
      child: ListTile(
        onTap: onTap,
        title: Text(title, style: TextStyle(color: AppColors.blueGreen)),

        trailing: Image.asset(
          image,
          height: AppSizes.iconXL,
          width: AppSizes.iconXL,
        ),
      ),
    );
  }
}
