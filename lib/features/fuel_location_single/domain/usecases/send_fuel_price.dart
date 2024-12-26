import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/repositories/fuel_repository.dart';

class SendFuelPriceUseCase extends UseCase<void, SendFuelPriceParams> {
  final FuelLocationRepository repository;

  SendFuelPriceUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(SendFuelPriceParams params) async {
    return await repository.sendFuelPrice(id: params.id, fuels: params.fuels);
  }
}

class SendFuelPriceParams {
  final int id;
  final List<Map<String, dynamic>> fuels;
  const SendFuelPriceParams({
    required this.id,
    required this.fuels,
  });
}
