import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/entities/transaction_entity.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/repositories/transaction_history_repository.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';

class GetTransactionHistoryUseCase implements UseCase<GenericPagination<TransactionEntity>, String> {
  final IWattTransactionHistoryRepository repo;
  const GetTransactionHistoryUseCase(this.repo);

  @override
  Future<Either<Failure, GenericPagination<TransactionEntity>>> call(String params) async {
    return await repo.getTransactions(next: params);
  }
}
