import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:tsl_flutter_template/core/error/response_error.dart';
import 'package:tsl_flutter_template/core/state_status/base_status.dart';
import 'package:tsl_flutter_template/domain/use_cases/transaction/get_transaction_list_use_case.dart';
import 'package:tsl_flutter_template/presentation/screen/transaction/cubits/transaction_state.dart';

@injectable
class TransactionCubit extends Cubit<TransactionState> {
  TransactionCubit(this._getTransactionListUseCase)
    : super(const TransactionState());

  final GetTransactionListUseCase _getTransactionListUseCase;
  final logger = Logger();

  Future<void> getTransactionList() async {
    if (state.status.isLoading) return;

    emit(state.copyWith(status: const BaseStatus.loading()));

    try {
      final transactions = await _getTransactionListUseCase.execute();
      emit(
        state.copyWith(
          transactions: transactions,
          status: const BaseStatus.success(),
        ),
      );
    } catch (e, st) {
      logger.e(
        'TransactionCubit: getTransactionList error',
        error: e,
        stackTrace: st,
      );
      emit(state.copyWith(status: BaseStatus.failure(ResponseError.from(e))));
    }
  }
}
