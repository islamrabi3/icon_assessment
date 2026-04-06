import 'package:flutter/material.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';
import 'package:icon_assessment/features/contracts/domain/entities/contract_details_entity.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/components/land_row.dart';

class LandRowColumn extends StatelessWidget {
  const LandRowColumn({
    super.key,
    required this.details,
  });

  final ContractDetailsEntity? details;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LandRow(
          label: 'الجمعية',
          value: details!.agriculturalAssociationName,
          icon: Icons.location_on_outlined,
          color: AppColors.blueGreen.withAlpha(180),
        ),
        LandRow(
          label: 'تاريخ الزراعة',
          value: details!.plantingDate,
          icon: Icons.calendar_today_outlined,
          color: AppColors.blueGreen.withAlpha(170),
        ),
        LandRow(
          label: 'تاريخ الحصاد',
          value: details!.harvestDate,
          icon: Icons.calendar_month_outlined,
          color: AppColors.blueGreen.withAlpha(160),
        ),
        LandRow(
          label: 'الكمية البذر المتوقعة',
          value: '${details!.expectedQuantity} طن',
          icon: Icons.balance_outlined,
          color: AppColors.blueGreen.withAlpha(120),
        ),
        LandRow(
          label: 'مساحة الارض',
          value: '${details!.agriculturalArea} فدان',
          icon: Icons.crop_free_outlined,
          color: AppColors.blueGreen.withAlpha(110),
        ),
        LandRow(
          label: 'موقع الارض',
          value: 'لايوجد احداثيات للموقع',
          icon: Icons.map_outlined,
          color: AppColors.blueGreen.withAlpha(100),
        ),
      ],
    );
  }
}
