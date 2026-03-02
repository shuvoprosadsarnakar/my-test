import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:tsl_flutter_template/presentation/screen/auth/listeners/login_listener.dart';
import 'package:tsl_flutter_template/presentation/screen/auth/login_portrait_view.dart';
import 'package:tsl_flutter_template/presentation/widgets/widgets.dart';

@RoutePage()
class LoginScreen extends Screen {
  const LoginScreen({super.key});

  @override
  Widget buildViewWrapper({required Widget child}) {
    return LoginListener(child: child);
  }

  @override
  Widget buildMobilePortraitView(BuildContext context) {
    return const LoginPortraitView();
  }
}
