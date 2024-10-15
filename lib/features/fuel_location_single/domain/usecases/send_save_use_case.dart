import 'package:i_watt_app/core/error/failure_handler.dart';
import 'package:i_watt_app/core/usecases/base_usecase.dart';
import 'package:i_watt_app/core/util/either.dart';
import 'package:i_watt_app/features/fuel_location_single/data/repository_impl/fuel_repository_impl.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/repositories/fuel_repository.dart';
import 'package:i_watt_app/service_locator.dart';

class SendSaveUseCase extends UseCase<void, SendSaveParams> {
  final FuelRepository repository = serviceLocator<FuelRepositoryImpl>();

  @override
  Future<Either<Failure, void>> call(SendSaveParams params) async {
    return await repository.sendSave(id: params.id, isSaved: params.isSaved);
  }
}

class SendSaveParams {
  final int id;
  final bool isSaved;

  const SendSaveParams({required this.id, required this.isSaved});
}
