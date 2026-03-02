import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tsl_flutter_template/core/error/error_localization.dart';
import 'package:tsl_flutter_template/core/state_status/base_status.dart';
import 'package:tsl_flutter_template/presentation/route/app_router.gr.dart';
import 'package:tsl_flutter_template/presentation/screen/auth/cubits/auth_cubit.dart';
import 'package:tsl_flutter_template/presentation/screen/auth/cubits/auth_state.dart';
import 'package:tsl_flutter_template/presentation/widgets/snack_bars/_error_snack_bar.dart';

class LoginListener extends StatelessWidget {
  const LoginListener({super.key, required this.child});

  final Widget child;

  void _onAuthStateChange(BuildContext context, AuthState state) {
    if (state.status.isSuccess) {
      context.router.replaceAll([const TransactionRoute()]);
    } else if (state.status.isFailure) {
      final error = (state.status as Failure<AuthState>).responseError;
      ScaffoldMessenger.of(context).showSnackBar(
        ErrorSnackBar(
          context: context,
          message: context.errorLocalization.responseError(error),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: _onAuthStateChange,
      child: child,
    );
  }
}
