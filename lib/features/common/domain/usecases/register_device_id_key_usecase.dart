import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/notifications_repository.dart';

class RegisterDeviceIdAndKeyUseCase extends UseCase<void, RegisterDeviceIdAndKeyParamsEntity> {
  final NotificationRepository notificationRepository;

  RegisterDeviceIdAndKeyUseCase(this.notificationRepository);

  @override
  Future<Either<Failure, void>> call(RegisterDeviceIdAndKeyParamsEntity params) {
    return notificationRepository.registerDeviceIdAndKey(
        registrationId: params.registrationId, deviceId: params.deviceId, deviceType: params.deviceType);
  }
}

class RegisterDeviceIdAndKeyParamsEntity {
  final String registrationId;
  final String? deviceId;
  final String deviceType;

  const RegisterDeviceIdAndKeyParamsEntity({required this.registrationId, this.deviceId, required this.deviceType});
}
