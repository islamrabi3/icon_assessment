import 'package:flutter/material.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';
import 'package:icon_assessment/core/widgets/bottom_nav_item.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    required this.currentIndex,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 70,
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingL,
        vertical: AppSizes.paddingL,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(20),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          BottomNavItem(
            index: 0,
            label: AppStrings.home,
            icon: Iconsax.home_2_copy,
            isActive: currentIndex == 0,
            onTap: () => onTap(0),
          ),
          BottomNavItem(
            index: 1,
            label: AppStrings.ourProducts,
            icon: Iconsax.box_1_copy,
            isActive: currentIndex == 1,
            onTap: () => onTap(1),
          ),
          BottomNavItem(
            index: 2,
            label: AppStrings.contactUs,
            icon: Icons.phone_outlined,
            isActive: currentIndex == 2,
            onTap: () => onTap(2),
          ),
          BottomNavItem(
            index: 3,
            label: AppStrings.more,
            icon: Icons.more_horiz,
            isActive: currentIndex == 3,
            onTap: () => onTap(3),
          ),
        ],
      ),
    );
  }
}
