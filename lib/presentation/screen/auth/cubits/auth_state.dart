import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tsl_flutter_template/core/state_status/base_status.dart';

part 'auth_state.freezed.dart';

@freezed
sealed class AuthState with _$AuthState {
  const factory AuthState({
    @Default(BaseStatus<AuthState>.initial()) BaseStatus<AuthState> status,
    String? sessionToken,
  }) = _AuthState;
}
