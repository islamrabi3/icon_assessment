import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';
import 'package:icon_assessment/core/widgets/app_error_widget.dart';
import 'package:icon_assessment/features/home/presentation/cubit/home_cubit.dart';
import 'package:icon_assessment/features/home/presentation/screens/components/home_certificates_section.dart';
import 'package:icon_assessment/features/home/presentation/screens/components/home_customers_section.dart';
import 'package:icon_assessment/features/home/presentation/screens/components/home_news_section.dart';
import 'package:icon_assessment/features/home/presentation/screens/components/home_product_carousel.dart';
import 'package:icon_assessment/features/home/presentation/screens/components/home_sliver_app_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = context.watch<HomeCubit>();
        if (state is HomeLoadingState ||
            cubit.certificationsResponse == null ||
            cubit.homeEntity == null ||
            cubit.productsResponse == null ||
            cubit.customersResponse == null) {
          return const Center(child: CupertinoActivityIndicator());
        }
        if (state is HomeErrorState) {
          return AppErrorWidget(
            errorMessage: state.error,
            onRetry: () => context.read<HomeCubit>().getHomeData(),
          );
        }
        return Scaffold(
          backgroundColor: const Color(0xFFF8F9FA),
          body: CustomScrollView(
            slivers: [
              HomeSliverAppBar(homeEntity: cubit.homeEntity!),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppSizes.paddingXL,
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: AppSizes.paddingS),
                      HomeProductCarousel(
                        productsResponse: cubit.productsResponse!,
                      ),
                      const SizedBox(height: AppSizes.paddingXXL),
                      HomeCertificatesSection(cubit: cubit),
                      const SizedBox(height: AppSizes.paddingXXL),
                      HomeNewsSection(cubit: cubit),
                      const SizedBox(height: AppSizes.paddingXXL),
                      HomeCustomersSection(cubit: cubit),
                      const SizedBox(height: AppSizes.homePageBottomPadding),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
