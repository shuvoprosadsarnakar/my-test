import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:tsl_flutter_template/core/constants/app_constant.dart';
import 'package:tsl_flutter_template/core/error/response_error.dart';
import 'package:tsl_flutter_template/core/state_status/base_status.dart';
import 'package:tsl_flutter_template/presentation/screen/auth/cubits/auth_cubit.dart';
import 'package:tsl_flutter_template/presentation/screen/auth/cubits/auth_state.dart';

import 'auth_cubit_test.mocks.dart';

@GenerateMocks([FlutterSecureStorage])
void main() {
  late MockFlutterSecureStorage mockStorage;
  late AuthCubit cubit;

  setUp(() {
    mockStorage = MockFlutterSecureStorage();
    cubit = AuthCubit(mockStorage);
  });

  tearDown(() => cubit.close());

  // ── login ──────────────────────────────────────────────────────────────────

  group('login', () {
    blocTest<AuthCubit, AuthState>(
      'emits [loading, success] and writes token on valid credentials',
      build: () {
        when(
          mockStorage.write(
            key: AppConstant.kSessionTokenKey,
            value: anyNamed('value'),
          ),
        ).thenAnswer((_) async {});
        return cubit;
      },
      act: (c) => c.login(email: 'brain@station.com', pin: '1234'),
      expect: () => [
        isA<AuthState>().having(
          (s) => s.status,
          'status',
          isA<Loading<AuthState>>(),
        ),
        isA<AuthState>()
            .having((s) => s.status, 'status', isA<Success<AuthState>>())
            .having((s) => s.sessionToken, 'token', isNotNull),
      ],
      verify: (_) {
        verify(
          mockStorage.write(
            key: AppConstant.kSessionTokenKey,
            value: anyNamed('value'),
          ),
        ).called(1);
      },
    );

    blocTest<AuthCubit, AuthState>(
      'emits [loading, failure(unAuthorized)] on wrong credentials',
      build: () => cubit,
      act: (c) => c.login(email: 'wrong@email.com', pin: '0000'),
      expect: () => [
        isA<AuthState>().having(
          (s) => s.status,
          'status',
          isA<Loading<AuthState>>(),
        ),
        isA<AuthState>().having(
          (s) => s.status,
          'status',
          isA<Failure<AuthState>>().having(
            (f) => f.responseError,
            'responseError',
            isA<UnAuthorized>(),
          ),
        ),
      ],
      verify: (_) {
        verifyNever(
          mockStorage.write(
            key: anyNamed('key'),
            value: anyNamed('value'),
          ),
        );
      },
    );

    blocTest<AuthCubit, AuthState>(
      'does not emit when already loading',
      build: () => cubit,
      seed: () => const AuthState(status: BaseStatus.loading()),
      act: (c) => c.login(email: 'brain@station.com', pin: '1234'),
      expect: () => <AuthState>[],
    );

    blocTest<AuthCubit, AuthState>(
      'emits [loading, failure] when storage write throws',
      build: () {
        when(
          mockStorage.write(
            key: AppConstant.kSessionTokenKey,
            value: anyNamed('value'),
          ),
        ).thenThrow(Exception('storage failure'));
        return cubit;
      },
      act: (c) => c.login(email: 'brain@station.com', pin: '1234'),
      expect: () => [
        isA<AuthState>().having(
          (s) => s.status,
          'status',
          isA<Loading<AuthState>>(),
        ),
        isA<AuthState>().having(
          (s) => s.status,
          'status',
          isA<Failure<AuthState>>(),
        ),
      ],
    );
  });

  // ── tryRestoreSession ──────────────────────────────────────────────────────

  group('tryRestoreSession', () {
    blocTest<AuthCubit, AuthState>(
      'emits [loading, success] with token when token exists in storage',
      build: () {
        when(mockStorage.read(key: AppConstant.kSessionTokenKey))
            .thenAnswer((_) async => 'stored_token_abc123');
        return cubit;
      },
      act: (c) => c.tryRestoreSession(),
      expect: () => [
        isA<AuthState>().having(
          (s) => s.status,
          'status',
          isA<Loading<AuthState>>(),
        ),
        isA<AuthState>()
            .having((s) => s.status, 'status', isA<Success<AuthState>>())
            .having(
              (s) => s.sessionToken,
              'sessionToken',
              'stored_token_abc123',
            ),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'emits [loading, initial] when no token in storage',
      build: () {
        when(mockStorage.read(key: AppConstant.kSessionTokenKey))
            .thenAnswer((_) async => null);
        return cubit;
      },
      act: (c) => c.tryRestoreSession(),
      expect: () => [
        isA<AuthState>().having(
          (s) => s.status,
          'status',
          isA<Loading<AuthState>>(),
        ),
        isA<AuthState>().having(
          (s) => s.status,
          'status',
          isA<Initial<AuthState>>(),
        ),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'emits [loading, failure] when storage read throws',
      build: () {
        when(mockStorage.read(key: AppConstant.kSessionTokenKey))
            .thenThrow(Exception('keychain unavailable'));
        return cubit;
      },
      act: (c) => c.tryRestoreSession(),
      expect: () => [
        isA<AuthState>().having(
          (s) => s.status,
          'status',
          isA<Loading<AuthState>>(),
        ),
        isA<AuthState>().having(
          (s) => s.status,
          'status',
          isA<Failure<AuthState>>(),
        ),
      ],
    );
  });

  // ── logout ─────────────────────────────────────────────────────────────────

  group('logout', () {
    blocTest<AuthCubit, AuthState>(
      'emits [loading, initial] and deletes token on success',
      build: () {
        when(mockStorage.delete(key: AppConstant.kSessionTokenKey))
            .thenAnswer((_) async {});
        return cubit;
      },
      act: (c) => c.logout(),
      expect: () => [
        isA<AuthState>().having(
          (s) => s.status,
          'status',
          isA<Loading<AuthState>>(),
        ),
        isA<AuthState>()
            .having((s) => s.status, 'status', isA<Initial<AuthState>>())
            .having((s) => s.sessionToken, 'sessionToken', isNull),
      ],
      verify: (_) {
        verify(
          mockStorage.delete(key: AppConstant.kSessionTokenKey),
        ).called(1);
      },
    );

    blocTest<AuthCubit, AuthState>(
      'emits [loading, failure] when storage delete throws',
      build: () {
        when(mockStorage.delete(key: AppConstant.kSessionTokenKey))
            .thenThrow(Exception('delete failed'));
        return cubit;
      },
      act: (c) => c.logout(),
      expect: () => [
        isA<AuthState>().having(
          (s) => s.status,
          'status',
          isA<Loading<AuthState>>(),
        ),
        isA<AuthState>().having(
          (s) => s.status,
          'status',
          isA<Failure<AuthState>>(),
        ),
      ],
    );
  });
}
