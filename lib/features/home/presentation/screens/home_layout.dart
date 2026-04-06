import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:icon_assessment/features/home/presentation/cubit/home_cubit.dart';
import 'package:icon_assessment/core/widgets/custom_bottom_nav.dart';

class HomeLayout extends StatelessWidget {
  const HomeLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state) {},
      builder: (context, state) {
        final cubit = context.watch<HomeCubit>();
        return Scaffold(
          extendBody: true,
          body: IndexedStack(
            index: cubit.currentIndex,
            children: cubit.screens,
          ),
          bottomNavigationBar: CustomBottomNavBar(
            currentIndex: cubit.currentIndex,
            onTap: cubit.changeIndex,
          ),
        );
      },
    );
  }
}
