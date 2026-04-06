import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';
import 'package:icon_assessment/core/theme/app_text_style.dart';
import 'package:icon_assessment/core/widgets/app_text_field.dart';
import 'package:icon_assessment/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:icon_assessment/features/auth/presentation/widgets/activation_code_modal.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cubit = context.read<AuthCubit>();

    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        return Container(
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
            key: cubit.formKey,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    AppStrings.pleaseLogin,
                    textAlign: TextAlign.start,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: AppSizes.paddingXL),
                  AppTextField(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppStrings.pleaseEnterUsername;
                      }
                      return null;
                    },
                    controller: cubit.usernameController,
                    hintText: AppStrings.enterUsername,
                    keyboardType: TextInputType.name,
                  ),
                  const SizedBox(height: AppSizes.paddingL),
                  AppTextField(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppStrings.pleaseEnterPassword;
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
                    controller: cubit.passwordController,
                    hintText: AppStrings.enterPassword,
                    isPassword: true,
                  ),
                  const SizedBox(height: AppSizes.paddingXL),
                  ElevatedButton(
                    onPressed: cubit.login,
                    child: (state is LoginLoading)
                        ? const CupertinoActivityIndicator(
                            color: AppColors.white,
                          )
                        : Text(
                            AppStrings.login,
                            style: theme.textTheme.headlineMedium!
                                .copyWith(color: AppColors.white),
                          ),
                  ),
                  const SizedBox(height: AppSizes.paddingM),
                  OutlinedButton(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        builder: (sheetContext) => const ActivationCodeModal(),
                      );
                    },
                    child: (state is VerifyKeyLoading)
                        ? const SizedBox(
                            height: AppSizes.iconS,
                            width: AppSizes.iconS,
                            child: CupertinoActivityIndicator(),
                          )
                        : const Text(
                            AppStrings.createAccount,
                            style: AppTextStyle.headerStyle,
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
