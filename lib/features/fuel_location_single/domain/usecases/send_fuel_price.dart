import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/fuel_location_single/data/repository_impl/fuel_repository_impl.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/repositories/fuel_repository.dart';
import 'package:i_watt_app/service_locator.dart';

class SendFuelPriceUseCase extends UseCase<void, SendFuelPriceParams> {
  final FuelRepository repository = serviceLocator<FuelRepositoryImpl>();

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
