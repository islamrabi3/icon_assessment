import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:icon_assessment/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:icon_assessment/features/auth/presentation/widgets/login_background.dart';
import 'package:icon_assessment/features/auth/presentation/widgets/login_form.dart';
import 'package:icon_assessment/features/auth/presentation/widgets/login_logo_widget.dart';
import 'package:icon_assessment/routes/app_routes.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          context.pushReplacementNamed(RoutesNames.homeLayout);
        } else if (state is LoginError) {
          Fluttertoast.showToast(msg: state.message);
        } else if (state is VerifyKeySuccess) {
          context.pushNamed(
            RoutesNames.signUp,
            pathParameters: {'key': state.key},
          );
        } else if (state is VerifyKeyError) {
          Fluttertoast.showToast(msg: state.message);
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Stack(
            children: [
              const LoginBackground(),
              Positioned(
                top: size.height * 0.2,
                left: 0,
                right: 0,
                child: const LoginLogo(),
              ),
              const Align(
                alignment: Alignment.bottomCenter,
                child: LoginForm(),
              ),
            ],
          ),
        );
      },
    );
  }
}
