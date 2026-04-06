import 'package:flutter/material.dart';
import 'package:icon_assessment/core/constant/app_assets.dart';

class LoginBackground extends StatelessWidget {
  const LoginBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Image.asset(
        AppAssets.loginBackground,
        fit: BoxFit.cover,
      ),
    );
  }
}
