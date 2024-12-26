import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/entities/send_appeal_param_entity.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/repositories/appeal_repository.dart';

class SendAppealsUseCase implements UseCase<void, SendAppealParams> {
  final AppealRepository repo;

  const SendAppealsUseCase(this.repo);

  @override
  Future<Either<Failure, void>> call(SendAppealParams params) async {
    return await repo.sendAppeal(
      location: params.location,
      appealId: params.appealId,
      appeal: params.appeal,
      stationType: params.stationType,
    );
  }
}
