import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/notifications_repository.dart';

class ReadAllNotificationsUseCase extends UseCase<void, NoParams> {
  final NotificationRepository notificationRepository;

  ReadAllNotificationsUseCase(this.notificationRepository);

  @override
  Future<Either<Failure, void>> call(NoParams params) {
    return notificationRepository.readAllNotifications();
  }
}
