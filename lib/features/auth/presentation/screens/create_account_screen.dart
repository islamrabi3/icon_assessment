import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:icon_assessment/core/constant/app_assets.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';
import 'package:icon_assessment/core/theme/app_text_style.dart';
import 'package:icon_assessment/core/widgets/app_text_field.dart';
import 'package:icon_assessment/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:icon_assessment/routes/app_routes.dart';

class CreateAccountScreen extends StatelessWidget {
  const CreateAccountScreen({super.key, required this.activationKey});

  final String activationKey;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);

    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is ActivateAccountSuccess) {
          context.pushReplacementNamed(RoutesNames.homeLayout);
        } else if (state is ActivateAccountError) {
          Fluttertoast.showToast(msg: state.message);
        }
      },
      builder: (context, state) {
        final cubit = context.read<AuthCubit>();
        return Scaffold(
          body: Stack(
            children: [
              // Background Image
              Positioned.fill(
                child: Image.asset(
                  AppAssets.loginBackground,
                  fit: BoxFit.cover,
                ),
              ),

              // Overlay Logo
              Positioned(
                top: size.height * 0.2,
                left: 0,
                right: 0,
                child: Center(
                  child: Image.asset(
                    AppAssets.appLogo,
                    height: AppSizes.authLogoHeight,
                    width: AppSizes.authLogoWidth,
                  ),
                ),
              ),

              // Bottom White Container
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.paddingXL,
                    vertical: AppSizes.paddingXXL,
                  ),
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadiusDirectional.only(
                      topStart: Radius.circular(AppSizes.authContainerRadius),
                      topEnd: Radius.circular(AppSizes.authContainerRadius),
                    ),
                  ),
                  child: Form(
                    key: cubit.activateFormKey,
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            AppStrings.activateAccount,
                            textAlign: TextAlign.start,
                            style: theme.textTheme.headlineMedium,
                          ),
                          const SizedBox(height: AppSizes.paddingS),
                          Text(
                            AppStrings.activationCodeLabel + activationKey,
                            style: AppTextStyle.bodyStyle.copyWith(
                              color: AppColors.blueGreen,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: AppSizes.paddingXL),

                          // Username Field
                          AppTextField(
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppStrings.pleaseEnterUsernameActivate;
                              }
                              return null;
                            },
                            controller: cubit.activateUsernameController,
                            hintText: AppStrings.enterUsernameActivate,
                            keyboardType: TextInputType.name,
                          ),
                          const SizedBox(height: AppSizes.paddingL),

                          // Password Field
                          AppTextField(
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppStrings.pleaseEnterPasswordActivate;
                              }
                              if (value.length < 6) {
                                return AppStrings.passwordTooShort;
                              }
                              return null;
                            },
                            obscureText: cubit.isPasswordHidden,
                            onTogglePassword: cubit.togglePasswordVisibility,
                            suffixIcon: IconButton(
                              icon: Icon(
                                cubit.isPasswordHidden == true
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              color: Colors.grey,
                              onPressed: cubit.togglePasswordVisibility,
                            ),
                            controller: cubit.activatePasswordController,
                            hintText: AppStrings.newPassword,
                            isPassword: true,
                          ),
                          const SizedBox(height: AppSizes.paddingL),

                          // confirm password field
                          AppTextField(
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppStrings.confirmPassword; // or specific validation
                              }
                              if (value !=
                                  cubit.activatePasswordController.text) {
                                return AppStrings.passwordsDoNotMatch;
                              }
                              return null;
                            },
                            obscureText: cubit.isPasswordHidden,
                            onTogglePassword: cubit.togglePasswordVisibility,
                            suffixIcon: IconButton(
                              icon: Icon(
                                cubit.isPasswordHidden == true
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              color: Colors.grey,
                              onPressed: cubit.togglePasswordVisibility,
                            ),
                            controller: cubit.activateConfirmPasswordController,
                            hintText: AppStrings.confirmPassword,
                            isPassword: true,
                          ),
                          const SizedBox(height: AppSizes.paddingXXL),

                          // Activate Button
                          ElevatedButton(
                            onPressed: () {
                              cubit.activateAccount(key: activationKey);
                            },
                            child: (state is ActivateAccountLoading)
                                ? const CupertinoActivityIndicator(
                                    color: AppColors.white,
                                  )
                                : Text(
                                    AppStrings.activateAccount,
                                    style: theme.textTheme.headlineMedium!
                                        .copyWith(color: AppColors.white),
                                  ),
                          ),
                          const SizedBox(height: AppSizes.paddingM),

                          TextButton(
                            onPressed: () => context.pop(),
                            child: const Text(AppStrings.backToLogin),
                          ),
                        ],
                      ),
                    ),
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
