import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/parking_data_message.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/socket_repository.dart';

class ParkingDataStreamUseCase implements StreamUseCase<ParkingDataMessageEntity, NoParams> {
  final SocketRepository repository;
  const ParkingDataStreamUseCase(this.repository);
  @override
  Stream<ParkingDataMessageEntity> call(NoParams params) async* {
    yield* repository.parkingDataStream();
  }
}
