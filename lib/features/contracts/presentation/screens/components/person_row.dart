import 'package:flutter/material.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';

class PersonRow extends StatelessWidget {
  final String sectionTitle;
  final String nameLabel;
  final String name;
  final String phoneLabel;
  final String phone;
  final IconData icon;
  final bool isLast;
  final Color iconColor;

  const PersonRow({
    super.key,
    required this.sectionTitle,
    required this.nameLabel,
    required this.name,
    required this.phoneLabel,
    required this.phone,
    required this.icon,
    required this.isLast,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Icon strip (Renders on the Right in RTL)
          Container(
            width: MediaQuery.of(context).size.width * 0.18,
            color: iconColor,
            child: Icon(icon, color: Colors.white, size: 26),
          ),
          // Content
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: isLast
                    ? null
                    : Border(bottom: BorderSide(color: Colors.grey.shade100)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sectionTitle,
                    style: const TextStyle(
                      color: AppColors.orange,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    nameLabel,
                    style: const TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    phoneLabel,
                    style: const TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                  Text(
                    phone,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
