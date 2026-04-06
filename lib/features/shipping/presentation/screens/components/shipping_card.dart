import 'package:flutter/material.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';
import 'package:icon_assessment/core/widgets/digits.dart';
import 'package:icon_assessment/features/uprooting/presentation/screens/components/info_row.dart';

class ShippingCard extends StatelessWidget {
  final String digits;
  final String cardNumber;
  final String date;
  final String supplierName;
  final bool isJoined;
  final VoidCallback onDetailsTap;
  final VoidCallback onJoinTap;

  const ShippingCard({
    super.key,
    required this.digits,
    required this.cardNumber,
    required this.date,
    required this.supplierName,
    required this.isJoined,
    required this.onDetailsTap,
    required this.onJoinTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusS),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            offset: const Offset(0, 2),
            blurRadius: 4,
          ),
        ],
      ),
      padding: const EdgeInsets.all(AppSizes.paddingL),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header Digits
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: digits
                .split('')
                .map(
                  (e) => DigitBoxWidget(
                    digit: e,
                    borderColor: AppColors.blueGreen,
                    textColor: Colors.black,
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: AppSizes.paddingL),
          // Info Rows
          InfoRow(label: AppStrings.supplyCardNumberLabel, value: cardNumber),
          const SizedBox(height: AppSizes.paddingS),
          InfoRow(label: AppStrings.supplyDate + ':', value: date),
          const SizedBox(height: AppSizes.paddingS),
          InfoRow(label: AppStrings.farmerName + ':', value: supplierName),
          const SizedBox(height: AppSizes.paddingL),
          // Action Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: isJoined ? null : onJoinTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isJoined
                        ? Colors.grey.shade400
                        : AppColors.blueGreen,
                    disabledBackgroundColor: Colors.grey.shade400,
                    foregroundColor: Colors.white,
                    disabledForegroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.radiusS),
                    ),
                  ),
                  child: Text(isJoined ? AppStrings.joined : AppStrings.annexationMinutes),
                ),
              ),
              const SizedBox(width: AppSizes.paddingS),
              Expanded(
                child: ElevatedButton(
                  onPressed: onDetailsTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.blueGreen,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.radiusS),
                    ),
                  ),
                  child: const Text(AppStrings.shippingDetails),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
