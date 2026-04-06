import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';
import 'package:icon_assessment/features/home/domain/entities/products_entity.dart';

class HomeProductCarousel extends StatelessWidget {
  const HomeProductCarousel({super.key, required this.productsResponse});

  final ProductsResponse productsResponse;

  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      itemBuilder: (context, index, realIndex) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingS),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSizes.radiusL),
              image: DecorationImage(
                image: CachedNetworkImageProvider(
                  productsResponse.data.products[index].image,
                ),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: AppSizes.radiusL,
                  right: AppSizes.radiusL,
                  child: Text(
                    productsResponse.data.products[index].name,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontSize: AppSizes.radiusL,
                    ),
                  ),
                ),
                Positioned(
                  bottom: AppSizes.radiusL,
                  right: AppSizes.radiusL,
                  child: Container(
                    padding: const EdgeInsets.all(AppSizes.paddingS),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.arrow_back, // Flip for RTL
                      color: Colors.teal,
                      size: AppSizes.iconS,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
      itemCount: productsResponse.data.products.length,
      options: CarouselOptions(
        height: AppSizes.homeProductCarouselHeight,
        aspectRatio: 16 / 9,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 3),
        autoPlayAnimationDuration: const Duration(milliseconds: 800),
        autoPlayCurve: Curves.easeInOut,
        viewportFraction: .85,
        enlargeCenterPage: false,
        enableInfiniteScroll: true,
      ),
    );
  }
}
