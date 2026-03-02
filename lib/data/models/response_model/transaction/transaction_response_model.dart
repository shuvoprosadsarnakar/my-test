part of '../base/base_response.dart';

@freezed
sealed class TransactionResponseModel with _$TransactionResponseModel {
  const factory TransactionResponseModel({
    @JsonKey(name: "userId") required int userId,
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "title") required String title,
    @JsonKey(name: "body") required String body,
  }) = _TransactionResponseModel;

  factory TransactionResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionResponseModelFromJson(json);
}
