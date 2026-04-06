import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:icon_assessment/core/constant/app_assets.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';
import 'package:icon_assessment/features/home/domain/entities/home_entity.dart';
import 'package:icon_assessment/features/home/presentation/screens/components/home_stats_section.dart';
import 'package:icon_assessment/routes/app_routes.dart';

class HomeSliverAppBar extends StatelessWidget {
  const HomeSliverAppBar({super.key, required this.homeEntity});

  final HomeEntity homeEntity;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: AppSizes.homeHeaderHeight,
      leadingWidth: AppSizes.homeLeadingWidth,
      backgroundColor: Colors.white,
      leading: Padding(
        padding: const EdgeInsetsDirectional.only(
          start: AppSizes.paddingM,
          top: AppSizes.paddingS,
          bottom: AppSizes.paddingS,
        ),
        child: GestureDetector(
          onTap: () => context.pushNamed(RoutesNames.contractsScreen),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade700.withAlpha(100),
              borderRadius: BorderRadius.circular(AppSizes.radiusM),
            ),
            child: const Icon(
              Icons.notifications_none_outlined,
              color: Colors.white,
              size: AppSizes.iconL,
            ),
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsetsDirectional.only(end: AppSizes.paddingL),
          child: Image.asset(
            AppAssets.homeHeaderLogo,
            height: AppSizes.homeHeaderLogoHeight,
            width: AppSizes.homeHeaderLogoWidth,
            fit: BoxFit.contain,
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: AppSizes.homeHeaderHeight,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(AppSizes.radiusXL),
                  bottomRight: Radius.circular(AppSizes.radiusXL),
                ),
                image: DecorationImage(
                  image: AssetImage(AppAssets.homeHeaderBackground),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: AppSizes.homeHeaderTitleBottom,
              child: Text(
                AppStrings.companyName,
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.headlineMedium?.copyWith(color: Colors.white),
              ),
            ),
            Positioned(
              bottom: AppSizes.homeHeaderStatsBottom,
              left: 0,
              right: 0,
              child: const HomeStatsSection(),
            ),
          ],
        ),
      ),
    );
  }
}
