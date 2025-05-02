import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/repositories/fuel_payment_repository.dart';

typedef GetTransactionIdParams = ({int stationId, int columnId, num amount, num litre});

class GetTransactionIdUseCase extends UseCase<String, GetTransactionIdParams> {
  final FuelPaymentRepository repository;

  GetTransactionIdUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(params) async => repository.getTransactionId(params);
}