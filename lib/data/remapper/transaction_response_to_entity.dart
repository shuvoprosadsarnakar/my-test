import 'package:tsl_flutter_template/data/models/response_model/base/base_response.dart';
import 'package:tsl_flutter_template/domain/entity/base/base_entity.dart';

extension UserResponseMapper on List<TransactionResponseModel> {
  /// Maps a list of TransactionResponseModel to a list of TransactionEntity
  List<TransactionEntity> toTransactionEntities() {
    return map(
      (response) => TransactionEntity(
        userId: response.userId,
        id: response.id,
        title: response.title,
        body: response.body,
      ),
    ).toList();
  }
}
