import 'package:flutter/material.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';
import 'package:icon_assessment/features/home/domain/entities/products_entity.dart';

class ProductCard extends StatelessWidget {
  final ProductItem product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(product.image),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          // Gradient overlay for better text readability
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withAlpha(80),
                    Colors.transparent,
                  ],
                  begin: Alignment.topRight,
                  end: Alignment.center,
                ),
              ),
            ),
          ),
          Positioned(
            top: 20,
            right: 20,
            child: Text(
              product.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                fontFamily: 'Alexandria',
              ),
            ),
          ),
          Positioned(
            bottom: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back, // Flip for RTL (looks like arrow pointing to left)
                color: AppColors.blueGreen,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
