import 'package:flutter/material.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/components/notification_row.dart';

class NotificationCard extends StatelessWidget {
  final String notificationNumber;
  final String notificationDate;
  final String cardsCount;
  final String irrigationStopDate;
  final String expectedHarvestQuantity;
  final String status;
  final bool isConfirmed;

  const NotificationCard({
    super.key,
    required this.notificationNumber,
    required this.notificationDate,
    required this.cardsCount,
    required this.irrigationStopDate,
    required this.expectedHarvestQuantity,
    required this.status,
    required this.isConfirmed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade100),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        children: [
          NotificationRow(title: AppStrings.notificationSerialLabel, value: notificationNumber),
          Divider(color: Colors.grey.shade100, height: 20, thickness: 1),
          NotificationRow(title: AppStrings.notificationDateLabel, value: notificationDate),
          Divider(color: Colors.grey.shade100, height: 20, thickness: 1),
          NotificationRow(title: AppStrings.cardsCountLabel, value: cardsCount),
          Divider(color: Colors.grey.shade100, height: 20, thickness: 1),
          NotificationRow(title: AppStrings.irrigationStopDateLabel, value: irrigationStopDate),
          Divider(color: Colors.grey.shade100, height: 20, thickness: 1),
          NotificationRow(
            title: AppStrings.expectedQuantityLabel,
            value: expectedHarvestQuantity,
          ),
          Divider(color: Colors.grey.shade100, height: 20, thickness: 1),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                AppStrings.statusLabel,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blueGreen,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isConfirmed
                      ? const Color(0xFF4ADE80)
                      : const Color(0xFFFF7B89),
                ),
                child: Text(
                  status,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
