import 'package:flutter/material.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';
import 'package:icon_assessment/core/widgets/digits.dart';
import 'package:icon_assessment/features/contracts/domain/entities/contract_entity.dart';

class ContractCustomContainer extends StatelessWidget {
  const ContractCustomContainer({super.key, required this.item});

  final Content item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: item.code
                .split('')
                .map((d) => DigitBoxWidget(digit: d))
                .toList(),
          ),
          const SizedBox(height: 12),
          TextWithIconWidget(
            text: '${AppStrings.supplierName}: ${item.farmerName}',
            icon: Icons.person_outline,
          ),
          const SizedBox(height: 8),
          TextWithIconWidget(
            text: '${AppStrings.engineerName}: ${item.agriculturalEngineerName}',
            icon: Icons.engineering_outlined,
          ),
          const SizedBox(height: 8),
          TextWithIconWidget(
            text: '${AppStrings.associationName}: ${item.agriculturalAssociationName}',
            icon: Icons.location_on_outlined,
          ),
        ],
      ),
    );
  }
}

class TextWithIconWidget extends StatelessWidget {
  const TextWithIconWidget({super.key, required this.text, required this.icon});

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.blueGreen, size: 18),
        const SizedBox(width: 8),
        Expanded(child: Text(text)),
      ],
    );
  }
}
