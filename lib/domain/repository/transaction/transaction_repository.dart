import 'package:tsl_flutter_template/domain/entity/base/base_entity.dart';

abstract class TransactionRepository {
  Future<List<TransactionEntity>> getAll();
}
