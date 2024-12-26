import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/transaction_message.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/socket_repository.dart';

class TransactionChequeStreamUseCase implements StreamUseCase<TransactionMessageEntity, NoParams> {
  final SocketRepository repository;
  TransactionChequeStreamUseCase(this.repository);
  @override
  Stream<TransactionMessageEntity> call(NoParams params) async* {
    yield* repository.transactionChequeStream();
  }
}
