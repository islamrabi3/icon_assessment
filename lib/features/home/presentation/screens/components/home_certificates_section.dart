import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';
import 'package:icon_assessment/features/home/presentation/cubit/home_cubit.dart';

class HomeCertificatesSection extends StatelessWidget {
  const HomeCertificatesSection({super.key, required this.cubit});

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
            imageUrl:
                cubit.certificationsResponse!.data.certifications[index].image,
          );
        },
        separatorBuilder: (context, index) =>
            const SizedBox(width: AppSizes.paddingL),
        itemCount: cubit.certificationsResponse!.data.certifications.length,
      ),
    );
  }
}
