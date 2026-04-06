import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';
import 'package:icon_assessment/features/home/presentation/cubit/home_cubit.dart';

class HomeCustomersSection extends StatelessWidget {
  const HomeCustomersSection({super.key, required this.cubit});

  final HomeCubit cubit;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.homeLogoStripHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return CachedNetworkImage(
            errorWidget: (context, url, error) =>
                Center(child: Icon(Icons.error)),
            placeholder: (context, url) => Container(),
            height: AppSizes.homeLogoImageSize,
            width: AppSizes.homeLogoImageSize,
            imageUrl: cubit
                .customersResponse!
                .data
                .customers[index]
                .customers[index] // Double check this data structure in cubit
                .image,
          );
        },
        separatorBuilder: (context, index) => const SizedBox(),
        itemCount: cubit.customersResponse!.data.customers.length,
      ),
    );
  }
}
