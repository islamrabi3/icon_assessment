import 'package:flutter/material.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';

class ExpensesResourcesView extends StatelessWidget {
  const ExpensesResourcesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        itemCount: 3, // Display 3 cards as per the design
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          return const ExpenseCard();
        },
      ),
    );
  }
}

class ExpenseCard extends StatelessWidget {
  const ExpenseCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            color: AppColors.blueGreen,
            padding: const EdgeInsets.symmetric(vertical: 10),
            alignment: Alignment.center,
            child: const Text(
              '23/5/2025',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          // Body
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              children: [
                const ExpenseRow(
                  title: AppStrings.placeholderText,
                  value: '15 ${AppStrings.kg}',
                ),
                Divider(color: Colors.grey.shade100, height: 24, thickness: 1),
                const ExpenseRow(
                  title: AppStrings.placeholderText,
                  value: '52 ${AppStrings.kg}',
                ),
                Divider(color: Colors.grey.shade100, height: 24, thickness: 1),
                const ExpenseRow(
                  title: AppStrings.placeholderText,
                  value: '32 ${AppStrings.kg}',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ExpenseRow extends StatelessWidget {
  final String title;
  final String value;

  const ExpenseRow({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
