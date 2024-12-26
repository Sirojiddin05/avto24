import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/notification_entity.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/notifications_repository.dart';

class GetNotificationDetailUseCase extends UseCase<NotificationEntity, int> {
  final NotificationRepository notificationRepository;

  GetNotificationDetailUseCase(this.notificationRepository);

  @override
  Future<Either<Failure, NotificationEntity>> call(int params) {
    return notificationRepository.getNotificationDetail(id: params);
  }
}
