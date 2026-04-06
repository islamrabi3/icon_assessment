import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';
import 'package:icon_assessment/features/home/presentation/cubit/home_cubit.dart';

class HomeNewsSection extends StatelessWidget {
  const HomeNewsSection({super.key, required this.cubit});

  final HomeCubit cubit;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.homeNewsCardHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: cubit.homeEntity!.data.news.length,
        itemBuilder: (context, index) {
          final item = cubit.homeEntity!.data.news[index];
          return Container(
            margin: const EdgeInsets.symmetric(
              horizontal: AppSizes.paddingL,
              vertical: AppSizes.paddingS,
            ),
            width: AppSizes.homeNewsCardWidth,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSizes.radiusL),
              image: DecorationImage(
                image: CachedNetworkImageProvider(item.image),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: AppSizes.bodyFontSize,
                    fontFamily: 'Alexandria',
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
