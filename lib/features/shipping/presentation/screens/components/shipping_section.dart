import 'package:flutter/material.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';

class ShippingSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const ShippingSection({
    super.key,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: 5,
            decoration: const BoxDecoration(color: AppColors.blueGreen),
          ),
          const SizedBox(width: AppSizes.paddingL),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.aztecGold,
                    fontSize: AppSizes.paddingL,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppSizes.paddingL),
                ...children,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
