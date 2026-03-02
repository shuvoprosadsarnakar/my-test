import 'package:injectable/injectable.dart';
import 'package:tsl_flutter_template/data/data_source/transaction/transaction_remote_data_source.dart';
import 'package:tsl_flutter_template/data/remapper/transaction_response_to_entity.dart';
import 'package:tsl_flutter_template/domain/entity/base/base_entity.dart';
import 'package:tsl_flutter_template/domain/repository/transaction/transaction_repository.dart';

@Singleton(as: TransactionRepository)
class TransactionRepositoryImpl extends TransactionRepository {
  TransactionRepositoryImpl(this._remoteDataSource);

  final TransactionRemoteDataSource _remoteDataSource;

  @override
  Future<List<TransactionEntity>> getAll() async {
    final transactionList = await _remoteDataSource.getAll();
    return transactionList.toTransactionEntities();
  }
}
