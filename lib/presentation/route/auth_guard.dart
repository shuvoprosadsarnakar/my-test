import 'package:auto_route/auto_route.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:tsl_flutter_template/core/constants/app_constant.dart';
import 'package:tsl_flutter_template/presentation/route/app_router.gr.dart';

@injectable
class AuthGuard extends AutoRouteGuard {
  AuthGuard(this._secureStorage);

  final FlutterSecureStorage _secureStorage;

  @override
  Future<void> onNavigation(
    NavigationResolver resolver,
    StackRouter router,
  ) async {
    try {
      final token = await _secureStorage.read(
        key: AppConstant.kSessionTokenKey,
      );
      if (token != null && token.isNotEmpty) {
        resolver.next(true);
      } else {
        router.replaceAll([const LoginRoute()]);
      }
    } catch (_) {
      router.replaceAll([const LoginRoute()]);
    }
  }
}
