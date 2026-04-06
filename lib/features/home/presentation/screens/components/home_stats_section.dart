import 'package:flutter/material.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';
import 'package:icon_assessment/features/home/presentation/screens/components/home_stat_card.dart';

class HomeStatsSection extends StatelessWidget {
  const HomeStatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        HomeStatCard(
          title: AppStrings.sugarProduction,
          value: AppStrings.annualAmountSugar,
          color: Color(0xFF1E4C9A), // Blue
          bgColor: Color(0xFFF2F7FF), // Light Blue
        ),
        SizedBox(width: AppSizes.paddingS),
        HomeStatCard(
          title: AppStrings.molassesProduction,
          value: AppStrings.annualAmountMolasses,
          color: Color(0xFF7D5933), // Brown
          bgColor: Color(0xFFF1FFF9), // Light Mint
        ),
        SizedBox(width: AppSizes.paddingS),
        HomeStatCard(
          title: AppStrings.fodderProduction,
          value: AppStrings.annualAmountFodder,
          color: Color(0xFF7D5933), // Brown
          bgColor: Color(0xFFFFFBF2), // Light Cream
        ),
      ],
    );
  }
}
