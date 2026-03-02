import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';
import 'package:tsl_flutter_template/presentation/route/app_router.gr.dart';
import 'package:tsl_flutter_template/presentation/route/auth_guard.dart';

@injectable
@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  AppRouter(this._authGuard);

  final AuthGuard _authGuard;

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: TransactionRoute.page, guards: [_authGuard]),
    AutoRoute(page: TransactionDetailsRoute.page, guards: [_authGuard]),
  ];
}
