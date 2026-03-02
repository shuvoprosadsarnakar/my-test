import 'package:injectable/injectable.dart';
import 'package:tsl_flutter_template/domain/entity/base/base_entity.dart';
import 'package:tsl_flutter_template/domain/repository/transaction/transaction_repository.dart';
import 'package:tsl_flutter_template/domain/use_cases/base/base_use_case.dart';

@singleton
class GetTransactionListUseCase with BaseUseCase<List<TransactionEntity>> {
  GetTransactionListUseCase(this._userRepository);

  final TransactionRepository _userRepository;

  @override
  Future<List<TransactionEntity>> execute() => _userRepository.getAll();
}
