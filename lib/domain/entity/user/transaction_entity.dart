part of '../base/base_entity.dart';

@freezed
abstract class TransactionEntity with _$TransactionEntity {
  const factory TransactionEntity({
    required int userId,
    required int id,
    required String title,
    required String body,
  }) = _TransactionEntity;
}
