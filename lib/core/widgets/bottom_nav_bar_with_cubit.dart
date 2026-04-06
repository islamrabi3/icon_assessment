import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:icon_assessment/core/widgets/custom_bottom_nav.dart';
import 'package:icon_assessment/features/home/presentation/cubit/home_cubit.dart';
import 'package:icon_assessment/routes/app_routes.dart';

class BottomNavBarWrapedWithCubit extends StatelessWidget {
  const BottomNavBarWrapedWithCubit({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final homeCubit = context.read<HomeCubit>();
        return CustomBottomNavBar(
          currentIndex: homeCubit.currentIndex,
          onTap: (index) {
            homeCubit.changeIndex(index);
            context.goNamed(RoutesNames.homeLayout);
          },
        );
      },
    );
  }
}
