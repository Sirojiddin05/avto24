import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/meter_value_message.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/socket_repository.dart';

class MeterValueStreamUseCase implements StreamUseCase<MeterValueMessageEntity, NoParams> {
  final SocketRepository repository;
  const MeterValueStreamUseCase(this.repository);
  @override
  Stream<MeterValueMessageEntity> call(NoParams params) async* {
    yield* repository.meterValueStream();
  }
}
