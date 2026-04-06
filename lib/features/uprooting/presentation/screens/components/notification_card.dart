import 'package:flutter/material.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';
import 'package:icon_assessment/core/widgets/digits.dart';
import 'package:icon_assessment/features/uprooting/presentation/screens/components/info_row.dart';

class NotificationCard extends StatelessWidget {
  final String digits;
  final String number;
  final String date;
  final String name;
  final VoidCallback onTap;

  const NotificationCard({
    super.key,
    required this.digits,
    required this.number,
    required this.date,
    required this.name,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: digits
                  .split('')
                  .map(
                    (d) => DigitBoxWidget(
                      digit: d,
                      width: 24,
                      height: 24,
                      fontSize: 14,
                      borderColor: AppColors.blueGreen,
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 16),
            InfoRow(label: 'رقم الإخطار:', value: number),
            const SizedBox(height: 12),
            InfoRow(label: 'تاريخ الإخطار:', value: date),
            const SizedBox(height: 12),
            InfoRow(label: 'اسم المورد:', value: name),
          ],
        ),
      ),
    );
  }
}
