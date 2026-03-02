import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:tsl_flutter_template/core/constants/app_constant.dart';
import 'package:tsl_flutter_template/core/error/response_error.dart';
import 'package:tsl_flutter_template/core/state_status/base_status.dart';
import 'package:tsl_flutter_template/presentation/screen/auth/cubits/auth_state.dart';

@injectable
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._secureStorage) : super(const AuthState());

  final logger = Logger();

  final FlutterSecureStorage _secureStorage;

  Future<void> tryRestoreSession() async {
    emit(state.copyWith(status: const BaseStatus.loading()));
    try {
      final token = await _secureStorage.read(
        key: AppConstant.kSessionTokenKey,
      );
      if (token != null && token.isNotEmpty) {
        logger.i('AuthCubit: restored existing session token.');
        emit(
          state.copyWith(
            status: const BaseStatus.success(),
            sessionToken: token,
          ),
        );
      } else {
        emit(state.copyWith(status: const BaseStatus.initial()));
      }
    } catch (e, st) {
      logger.e(
        'AuthCubit: failed to restore session',
        error: e,
        stackTrace: st,
      );
      emit(state.copyWith(status: BaseStatus.failure(ResponseError.from(e))));
    }
  }

  Future<void> login({required String email, required String pin}) async {
    if (state.status.isLoading) return;

    emit(state.copyWith(status: const BaseStatus.loading()));

    try {
      await Future.delayed(const Duration(seconds: 1));

      const mockEmail = 'brain@station.com';
      const mockPin = '1234';

      if (email.trim().toLowerCase() != mockEmail || pin != mockPin) {
        emit(
          state.copyWith(
            status: BaseStatus.failure(ResponseError.unAuthorized()),
          ),
        );
        return;
      }

      final token = _generateSessionToken();

      await _secureStorage.write(
        key: AppConstant.kSessionTokenKey,
        value: token,
      );
      logger.i('AuthCubit: token written to secure storage.');

      emit(
        state.copyWith(status: const BaseStatus.success(), sessionToken: token),
      );
    } catch (e, st) {
      logger.e('AuthCubit: login error', error: e, stackTrace: st);
      emit(state.copyWith(status: BaseStatus.failure(ResponseError.from(e))));
    }
  }

  Future<void> logout() async {
    emit(state.copyWith(status: const BaseStatus.loading()));
    try {
      await _secureStorage.delete(key: AppConstant.kSessionTokenKey);
      logger.i('AuthCubit: session token deleted.');
      emit(
        state.copyWith(status: const BaseStatus.initial(), sessionToken: null),
      );
    } catch (e, st) {
      logger.e('AuthCubit: failed to delete token', error: e, stackTrace: st);
      emit(state.copyWith(status: BaseStatus.failure(ResponseError.from(e))));
    }
  }

  String _generateSessionToken() {
    final rng = Random.secure();
    final bytes = List<int>.generate(32, (_) => rng.nextInt(256));
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }
}
