import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/repositories/transaction_history_repository.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/transaction_message.dart';

class GetSingleTransactionUseCase implements UseCase<TransactionMessageEntity, int> {
  final IWattTransactionHistoryRepository repo;
  const GetSingleTransactionUseCase(this.repo);

  @override
  Future<Either<Failure, TransactionMessageEntity>> call(int params) async {
    return await repo.getSingleTransaction(transactionId: params);
  }
}
