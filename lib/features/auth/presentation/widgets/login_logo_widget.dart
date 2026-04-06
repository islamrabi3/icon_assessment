import 'package:flutter/material.dart';
import 'package:icon_assessment/core/constant/app_assets.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';

class LoginLogo extends StatelessWidget {
  const LoginLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        AppAssets.appLogo,
        height: AppSizes.authLogoHeight,
        width: AppSizes.authLogoWidth,
      ),
    );
  }
}
