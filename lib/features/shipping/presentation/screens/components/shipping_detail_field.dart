import 'package:flutter/material.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';

class ShippingDetailField extends StatelessWidget {
  final String label;
  final String value;
  final bool isBoldValue;

  const ShippingDetailField({
    super.key,
    required this.label,
    required this.value,
    this.isBoldValue = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: AppSizes.smallFontSize,
            fontWeight: FontWeight.w400,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: AppSizes.paddingS / 2),
        Text(
          value,
          style: TextStyle(
            fontSize: AppSizes.bodyFontSize,
            fontWeight: isBoldValue ? FontWeight.bold : FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: AppSizes.paddingM),
      ],
    );
  }
}
