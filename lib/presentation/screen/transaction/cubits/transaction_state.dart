import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tsl_flutter_template/core/state_status/base_status.dart';
import 'package:tsl_flutter_template/domain/entity/base/base_entity.dart';

part 'transaction_state.freezed.dart';

@freezed
sealed class TransactionState with _$TransactionState {
  const factory TransactionState({
    @Default([]) List<TransactionEntity> transactions,
    @Default(BaseStatus<TransactionState>.initial())
    BaseStatus<TransactionState> status,
  }) = _TransactionState;
}
