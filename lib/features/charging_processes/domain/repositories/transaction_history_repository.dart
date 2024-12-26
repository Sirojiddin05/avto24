import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/entities/transaction_entity.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/transaction_message.dart';

abstract class IWattTransactionHistoryRepository {
  Future<Either<Failure, GenericPagination<TransactionEntity>>> getTransactions({required String next});
  Future<Either<Failure, TransactionMessageEntity>> getSingleTransaction({required int transactionId});
}
